-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cme Globex Streamlined Sbe 5.9 Protocol
local omi_cme_globex_streamlined_sbe_v5_9 = Proto("Omi.Cme.Globex.Streamlined.Sbe.v5.9", "Cme Globex Streamlined Sbe 5.9")

-- Protocol table
local cme_globex_streamlined_sbe_v5_9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cme Globex Streamlined Sbe 5.9 Fields
omi_cme_globex_streamlined_sbe_v5_9.fields.accrual_days = ProtoField.new("Accrual Days", "cme.globex.streamlined.sbe.v5.9.accrualdays", ftypes.UINT32, nil, nil, nil, "How many days have passed since settlement price was last calculated")
omi_cme_globex_streamlined_sbe_v5_9.fields.accrued_coupons = ProtoField.new("Accrued Coupons", "cme.globex.streamlined.sbe.v5.9.accruedcoupons", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.actual = ProtoField.new("Actual", "cme.globex.streamlined.sbe.v5.9.actual", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cme_globex_streamlined_sbe_v5_9.fields.aggressor_side = ProtoField.new("Aggressor Side", "cme.globex.streamlined.sbe.v5.9.aggressorside", ftypes.UINT8, nil, nil, nil, "Indicates which side is aggressor of the trade. If there is no value present, then there is no aggressor.")
omi_cme_globex_streamlined_sbe_v5_9.fields.appl_id = ProtoField.new("Appl Id", "cme.globex.streamlined.sbe.v5.9.applid", ftypes.UINT16, nil, nil, nil, "This value indicates the channel ID as defined in the XML configuration file.")
omi_cme_globex_streamlined_sbe_v5_9.fields.batch_total_messages = ProtoField.new("Batch Total Messages", "cme.globex.streamlined.sbe.v5.9.batchtotalmessages", ftypes.UINT16, nil, nil, nil, "Total number of messages contained within batch which is defined by match event indicator (5799)")
omi_cme_globex_streamlined_sbe_v5_9.fields.batch_total_messages_optional = ProtoField.new("Batch Total Messages Optional", "cme.globex.streamlined.sbe.v5.9.batchtotalmessagesoptional", ftypes.UINT16, nil, nil, nil, "Total number of messages contained within batch which is defined by match event indicator (5799)")
omi_cme_globex_streamlined_sbe_v5_9.fields.block_length = ProtoField.new("Block Length", "cme.globex.streamlined.sbe.v5.9.blocklength", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.cal_fut_px = ProtoField.new("Cal Fut Px", "cme.globex.streamlined.sbe.v5.9.calfutpx", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.cal_fut_px_optional = ProtoField.new("Cal Fut Px Optional", "cme.globex.streamlined.sbe.v5.9.calfutpxoptional", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.coupon_rate = ProtoField.new("Coupon Rate", "cme.globex.streamlined.sbe.v5.9.couponrate", ftypes.DOUBLE, nil, nil, nil, "Coupon Rate of the Swap.")
omi_cme_globex_streamlined_sbe_v5_9.fields.coupon_rate_optional = ProtoField.new("Coupon Rate Optional", "cme.globex.streamlined.sbe.v5.9.couponrateoptional", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.currency = ProtoField.new("Currency", "cme.globex.streamlined.sbe.v5.9.currency", ftypes.STRING, nil, nil, nil, "Identifies the currency for the instrument traded.")
omi_cme_globex_streamlined_sbe_v5_9.fields.d_v_01 = ProtoField.new("D V 01", "cme.globex.streamlined.sbe.v5.9.dv01", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.daily_incremental_eris_pai = ProtoField.new("Daily Incremental Eris Pai", "cme.globex.streamlined.sbe.v5.9.dailyincrementalerispai", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.day = ProtoField.new("Day", "cme.globex.streamlined.sbe.v5.9.day", ftypes.UINT8, nil, nil, nil, "DD")
omi_cme_globex_streamlined_sbe_v5_9.fields.encoding_type = ProtoField.new("Encoding Type", "cme.globex.streamlined.sbe.v5.9.encodingtype", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.end_of_event = ProtoField.new("End Of Event", "cme.globex.streamlined.sbe.v5.9.endofevent", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "EndOfEvent")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_feed_types_group = ProtoField.new("Eris Feed Types Group", "cme.globex.streamlined.sbe.v5.9.erisfeedtypesgroup", ftypes.STRING, nil, nil, nil, "Number of feed type repeating group entries.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_feed_types_groups = ProtoField.new("Eris Feed Types Groups", "cme.globex.streamlined.sbe.v5.9.erisfeedtypesgroups", ftypes.STRING, nil, nil, nil, "NoMDFeedTypes Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_group = ProtoField.new("Eris Group", "cme.globex.streamlined.sbe.v5.9.erisgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_groups = ProtoField.new("Eris Groups", "cme.globex.streamlined.sbe.v5.9.erisgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_ratio_qty = ProtoField.new("Eris Leg Ratio Qty", "cme.globex.streamlined.sbe.v5.9.erislegratioqty", ftypes.INT32, nil, nil, nil, "The ratio of quantity for this individual leg relative to the entire multi-leg instrument.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_security_alt_id_group = ProtoField.new("Eris Leg Security Alt Id Group", "cme.globex.streamlined.sbe.v5.9.erislegsecurityaltidgroup", ftypes.STRING, nil, nil, nil, "Multileg instrument's individual security's NoSecurityAltID.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_security_alt_id_groups = ProtoField.new("Eris Leg Security Alt Id Groups", "cme.globex.streamlined.sbe.v5.9.erislegsecurityaltidgroups", ftypes.STRING, nil, nil, nil, "NoLegSecurityAltID Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_legs_group = ProtoField.new("Eris Legs Group", "cme.globex.streamlined.sbe.v5.9.erislegsgroup", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_legs_groups = ProtoField.new("Eris Legs Groups", "cme.globex.streamlined.sbe.v5.9.erislegsgroups", ftypes.STRING, nil, nil, nil, "NoLegs Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_original_group = ProtoField.new("Eris Original Group", "cme.globex.streamlined.sbe.v5.9.erisoriginalgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_original_groups = ProtoField.new("Eris Original Groups", "cme.globex.streamlined.sbe.v5.9.erisoriginalgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_pai = ProtoField.new("Eris Pai", "cme.globex.streamlined.sbe.v5.9.erispai", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_group = ProtoField.new("Eris Reference Data Group", "cme.globex.streamlined.sbe.v5.9.erisreferencedatagroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_groups = ProtoField.new("Eris Reference Data Groups", "cme.globex.streamlined.sbe.v5.9.erisreferencedatagroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_security_alt_id_group = ProtoField.new("Eris Reference Data Security Alt Id Group", "cme.globex.streamlined.sbe.v5.9.erisreferencedatasecurityaltidgroup", ftypes.STRING, nil, nil, nil, "Number of entries in AltID group.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_security_alt_id_groups = ProtoField.new("Eris Reference Data Security Alt Id Groups", "cme.globex.streamlined.sbe.v5.9.erisreferencedatasecurityaltidgroups", ftypes.STRING, nil, nil, nil, "NoSecurityAltID Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_security_alt_id_group = ProtoField.new("Eris Security Alt Id Group", "cme.globex.streamlined.sbe.v5.9.erissecurityaltidgroup", ftypes.STRING, nil, nil, nil, "Number of entries in AltID group.")
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_security_alt_id_groups = ProtoField.new("Eris Security Alt Id Groups", "cme.globex.streamlined.sbe.v5.9.erissecurityaltidgroups", ftypes.STRING, nil, nil, nil, "NoSecurityAltID Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.event_time = ProtoField.new("Event Time", "cme.globex.streamlined.sbe.v5.9.eventtime", ftypes.UINT64, nil, nil, nil, "Time of event. This is number of days since unix epoch")
omi_cme_globex_streamlined_sbe_v5_9.fields.event_time_optional = ProtoField.new("Event Time Optional", "cme.globex.streamlined.sbe.v5.9.eventtimeoptional", ftypes.UINT64, nil, nil, nil, "Time of event. This is number of days since unix epoch")
omi_cme_globex_streamlined_sbe_v5_9.fields.event_type = ProtoField.new("Event Type", "cme.globex.streamlined.sbe.v5.9.eventtype", ftypes.UINT8, nil, nil, nil, "Code to represent the type of event.")
omi_cme_globex_streamlined_sbe_v5_9.fields.event_type_indices = ProtoField.new("Event Type Indices", "cme.globex.streamlined.sbe.v5.9.eventtypeindices", ftypes.UINT8, nil, nil, nil, "Code to represent the type of event.")
omi_cme_globex_streamlined_sbe_v5_9.fields.event_type_optional = ProtoField.new("Event Type Optional", "cme.globex.streamlined.sbe.v5.9.eventtypeoptional", ftypes.UINT8, nil, nil, nil, "Code to represent the type of event")
omi_cme_globex_streamlined_sbe_v5_9.fields.events_group = ProtoField.new("Events Group", "cme.globex.streamlined.sbe.v5.9.eventsgroup", ftypes.STRING, nil, nil, nil, "Number of repeating EventType entries.")
omi_cme_globex_streamlined_sbe_v5_9.fields.events_groups = ProtoField.new("Events Groups", "cme.globex.streamlined.sbe.v5.9.eventsgroups", ftypes.STRING, nil, nil, nil, "NoEvents Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.exponent = ProtoField.new("Exponent", "cme.globex.streamlined.sbe.v5.9.exponent", ftypes.INT8)
omi_cme_globex_streamlined_sbe_v5_9.fields.exponent_optional = ProtoField.new("Exponent Optional", "cme.globex.streamlined.sbe.v5.9.exponentoptional", ftypes.INT8, nil, nil, nil, "exponent")
omi_cme_globex_streamlined_sbe_v5_9.fields.fair_coupon_pct = ProtoField.new("Fair Coupon Pct", "cme.globex.streamlined.sbe.v5.9.faircouponpct", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.fed_funds_date = ProtoField.new("Fed Funds Date", "cme.globex.streamlined.sbe.v5.9.fedfundsdate", ftypes.UINT16, nil, nil, nil, "The date that the for which the fed funds date was published")
omi_cme_globex_streamlined_sbe_v5_9.fields.fed_funds_rate = ProtoField.new("Fed Funds Rate", "cme.globex.streamlined.sbe.v5.9.fedfundsrate", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.final_daily = ProtoField.new("Final Daily", "cme.globex.streamlined.sbe.v5.9.finaldaily", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "FinalDaily")
omi_cme_globex_streamlined_sbe_v5_9.fields.final_settlement_futures_price = ProtoField.new("Final Settlement Futures Price", "cme.globex.streamlined.sbe.v5.9.finalsettlementfuturesprice", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.fixed_npv = ProtoField.new("Fixed Npv", "cme.globex.streamlined.sbe.v5.9.fixednpv", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.fixed_payment = ProtoField.new("Fixed Payment", "cme.globex.streamlined.sbe.v5.9.fixedpayment", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.float_npv = ProtoField.new("Float Npv", "cme.globex.streamlined.sbe.v5.9.floatnpv", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.floating_payment = ProtoField.new("Floating Payment", "cme.globex.streamlined.sbe.v5.9.floatingpayment", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.group_size = ProtoField.new("Group Size", "cme.globex.streamlined.sbe.v5.9.groupsize", ftypes.STRING, nil, nil, nil, "Repeating group dimensions")
omi_cme_globex_streamlined_sbe_v5_9.fields.group_size_encoding = ProtoField.new("Group Size Encoding", "cme.globex.streamlined.sbe.v5.9.groupsizeencoding", ftypes.STRING, nil, nil, nil, "Repeating group dimensions")
omi_cme_globex_streamlined_sbe_v5_9.fields.headline = ProtoField.new("Headline", "cme.globex.streamlined.sbe.v5.9.headline", ftypes.STRING, nil, nil, nil, "The headline of a News message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "cme.globex.streamlined.sbe.v5.9.heartbtint", ftypes.INT8, nil, nil, nil, "Heartbeat interval (seconds)")
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_events_group = ProtoField.new("Incremental Refresh Eris Events Group", "cme.globex.streamlined.sbe.v5.9.incrementalrefresheriseventsgroup", ftypes.STRING, nil, nil, nil, "Number of repeating EventType entries.")
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_events_groups = ProtoField.new("Incremental Refresh Eris Events Groups", "cme.globex.streamlined.sbe.v5.9.incrementalrefresheriseventsgroups", ftypes.STRING, nil, nil, nil, "NoEvents Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_related_instruments_group = ProtoField.new("Incremental Refresh Eris Related Instruments Group", "cme.globex.streamlined.sbe.v5.9.incrementalrefresherisrelatedinstrumentsgroup", ftypes.STRING, nil, nil, nil, "Number of related instruments group")
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_related_instruments_groups = ProtoField.new("Incremental Refresh Eris Related Instruments Groups", "cme.globex.streamlined.sbe.v5.9.incrementalrefresherisrelatedinstrumentsgroups", ftypes.STRING, nil, nil, nil, "NoRelatedInstruments Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_indices_group = ProtoField.new("Incremental Refresh Indices Group", "cme.globex.streamlined.sbe.v5.9.incrementalrefreshindicesgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_indices_groups = ProtoField.new("Incremental Refresh Indices Groups", "cme.globex.streamlined.sbe.v5.9.incrementalrefreshindicesgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.indices_events_group = ProtoField.new("Indices Events Group", "cme.globex.streamlined.sbe.v5.9.indiceseventsgroup", ftypes.STRING, nil, nil, nil, "Number of repeating EventType entries.")
omi_cme_globex_streamlined_sbe_v5_9.fields.indices_events_groups = ProtoField.new("Indices Events Groups", "cme.globex.streamlined.sbe.v5.9.indiceseventsgroups", ftypes.STRING, nil, nil, nil, "NoEvents Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.indices_open_close_settl_flag = ProtoField.new("Indices Open Close Settl Flag", "cme.globex.streamlined.sbe.v5.9.indicesopenclosesettlflag", ftypes.INT8, nil, nil, nil, "Indicates whether the price is preliminary or previous day")
omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_group = ProtoField.new("Inst Attrib Group", "cme.globex.streamlined.sbe.v5.9.instattribgroup", ftypes.STRING, nil, nil, nil, "Number of repeating InstrAttribType entries.")
omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_groups = ProtoField.new("Inst Attrib Groups", "cme.globex.streamlined.sbe.v5.9.instattribgroups", ftypes.STRING, nil, nil, nil, "NoInstAttrib Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_type = ProtoField.new("Inst Attrib Type", "cme.globex.streamlined.sbe.v5.9.instattribtype", ftypes.UINT8, nil, nil, nil, "Code to represent the type of instrument attribute.")
omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_value = ProtoField.new("Inst Attrib Value", "cme.globex.streamlined.sbe.v5.9.instattribvalue", ftypes.STRING, nil, nil, nil, "Attribute value appropriate to the InstrAttribType (871) field.")
omi_cme_globex_streamlined_sbe_v5_9.fields.interpolation_factor = ProtoField.new("Interpolation Factor", "cme.globex.streamlined.sbe.v5.9.interpolationfactor", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.last_implied_msg = ProtoField.new("Last Implied Msg", "cme.globex.streamlined.sbe.v5.9.lastimpliedmsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "LastImpliedMsg")
omi_cme_globex_streamlined_sbe_v5_9.fields.last_quote_msg = ProtoField.new("Last Quote Msg", "cme.globex.streamlined.sbe.v5.9.lastquotemsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "LastQuoteMsg")
omi_cme_globex_streamlined_sbe_v5_9.fields.last_stats_msg = ProtoField.new("Last Stats Msg", "cme.globex.streamlined.sbe.v5.9.laststatsmsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "LastStatsMsg")
omi_cme_globex_streamlined_sbe_v5_9.fields.last_trade_msg = ProtoField.new("Last Trade Msg", "cme.globex.streamlined.sbe.v5.9.lasttrademsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "LastTradeMsg")
omi_cme_globex_streamlined_sbe_v5_9.fields.last_volume_msg = ProtoField.new("Last Volume Msg", "cme.globex.streamlined.sbe.v5.9.lastvolumemsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "LastVolumeMsg")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_benchmark_curve_name = ProtoField.new("Leg Benchmark Curve Name", "cme.globex.streamlined.sbe.v5.9.legbenchmarkcurvename", ftypes.STRING, nil, nil, nil, "Required for Floating Rate Leg. Floating rate reference.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_contract_multiplier = ProtoField.new("Leg Contract Multiplier", "cme.globex.streamlined.sbe.v5.9.legcontractmultiplier", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_credit_rating = ProtoField.new("Leg Credit Rating", "cme.globex.streamlined.sbe.v5.9.legcreditrating", ftypes.STRING, nil, nil, nil, "Description of Float Rate.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_currency = ProtoField.new("Leg Currency", "cme.globex.streamlined.sbe.v5.9.legcurrency", ftypes.STRING, nil, nil, nil, "Currency associated with a particular Leg's quantity")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_date_offset = ProtoField.new("Leg Date Offset", "cme.globex.streamlined.sbe.v5.9.legdateoffset", ftypes.INT8, nil, nil, nil, "Float reset date offset, specified when LegType = FLOAT.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_id = ProtoField.new("Leg Id", "cme.globex.streamlined.sbe.v5.9.legid", ftypes.STRING, nil, nil, nil, "Used to correlate leg instrument definitions with their executions.Cross referenced in Tag 654")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_maturity_date = ProtoField.new("Leg Maturity Date", "cme.globex.streamlined.sbe.v5.9.legmaturitydate", ftypes.UINT16, nil, nil, nil, "Multileg instrument's individual security's leg MaturityDate")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_maturity_month_year = ProtoField.new("Leg Maturity Month Year", "cme.globex.streamlined.sbe.v5.9.legmaturitymonthyear", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_pay_frequencey = ProtoField.new("Leg Pay Frequencey", "cme.globex.streamlined.sbe.v5.9.legpayfrequencey", ftypes.STRING, nil, nil, nil, "Payment frequency of fixed and floating rates expresses as a period.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_purchase_rate = ProtoField.new("Leg Purchase Rate", "cme.globex.streamlined.sbe.v5.9.legpurchaserate", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_put_or_call = ProtoField.new("Leg Put Or Call", "cme.globex.streamlined.sbe.v5.9.legputorcall", ftypes.UINT8, nil, nil, nil, "Multileg instrument's individual security's leg option put or call")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "cme.globex.streamlined.sbe.v5.9.legratioqty", ftypes.UINT16, nil, nil, nil, "The ratio of quantity for this individual leg relative to the entire multileg security")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_ref_id = ProtoField.new("Leg Ref Id", "cme.globex.streamlined.sbe.v5.9.legrefid", ftypes.STRING, nil, nil, nil, "Used to correlate leg instrument definitions with their executions. Cross referenced to Tag 1788")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_alt_id = ProtoField.new("Leg Security Alt Id", "cme.globex.streamlined.sbe.v5.9.legsecurityaltid", ftypes.STRING, nil, nil, nil, "Multileg instrument's individual security's SecurityAltID.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_alt_id_source = ProtoField.new("Leg Security Alt Id Source", "cme.globex.streamlined.sbe.v5.9.legsecurityaltidsource", ftypes.UINT8, nil, nil, nil, "Multileg instrument's individual security's SecurityAltIDSource.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_exchange = ProtoField.new("Leg Security Exchange", "cme.globex.streamlined.sbe.v5.9.legsecurityexchange", ftypes.STRING, nil, nil, nil, "Multileg instrument's individual security's leg SecurityExchange")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_group = ProtoField.new("Leg Security Group", "cme.globex.streamlined.sbe.v5.9.legsecuritygroup", ftypes.STRING, nil, nil, nil, "Leg equivalent of body tag 1151-SecurityGroup (i.e. leg 'product code')")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_id = ProtoField.new("Leg Security Id", "cme.globex.streamlined.sbe.v5.9.legsecurityid", ftypes.UINT64, nil, nil, nil, "Multileg instrument's individual security's SecurityID.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_type = ProtoField.new("Leg Security Type", "cme.globex.streamlined.sbe.v5.9.legsecuritytype", ftypes.STRING, nil, nil, nil, "Identifies the type of leg instrument")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_type_4 = ProtoField.new("leg Security Type 4", "cme.globex.streamlined.sbe.v5.9.legsecuritytype4", ftypes.STRING, nil, nil, nil, "Identifies the type of instrument.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_side = ProtoField.new("Leg Side", "cme.globex.streamlined.sbe.v5.9.legside", ftypes.UINT8, nil, nil, nil, "The side of this individual leg (multileg security)")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_strike_price = ProtoField.new("Leg Strike Price", "cme.globex.streamlined.sbe.v5.9.legstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Multileg instrument's individual security's StrikePrice")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_strike_price_decimal_64_null = ProtoField.new("Leg Strike Price Decimal 64 Null", "cme.globex.streamlined.sbe.v5.9.legstrikepricedecimal64null", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_symbol = ProtoField.new("Leg Symbol", "cme.globex.streamlined.sbe.v5.9.legsymbol", ftypes.STRING, nil, nil, nil, "This tag contains the instrument group of the requested security definition. Must be present when tag 555-NoLegs is present. Also must be first tag in repeating group. Multileg instrument's individual security's Symbol.")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure = ProtoField.new("Leg Unit Of Measure", "cme.globex.streamlined.sbe.v5.9.legunitofmeasure", ftypes.STRING, nil, nil, nil, "Multileg instrument's individual security's leg UnitOfMeasure")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure_currency = ProtoField.new("Leg Unit Of Measure Currency", "cme.globex.streamlined.sbe.v5.9.legunitofmeasurecurrency", ftypes.STRING, nil, nil, nil, "Indicates the currency of the unit of measure. Conditionally required when LegUnitOfMeasure(999) = Ccy")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure_qty = ProtoField.new("Leg Unit Of Measure Qty", "cme.globex.streamlined.sbe.v5.9.legunitofmeasureqty", ftypes.DOUBLE, nil, nil, nil, "Multileg instrument's individual security's leg UnitOfMeasureQty")
omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure_qty_decimal_64_null = ProtoField.new("Leg Unit Of Measure Qty Decimal 64 Null", "cme.globex.streamlined.sbe.v5.9.legunitofmeasureqtydecimal64null", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.lines_of_text_group = ProtoField.new("Lines Of Text Group", "cme.globex.streamlined.sbe.v5.9.linesoftextgroup", ftypes.STRING, nil, nil, nil, "Identifies number of lines of text body.")
omi_cme_globex_streamlined_sbe_v5_9.fields.lines_of_text_groups = ProtoField.new("Lines Of Text Groups", "cme.globex.streamlined.sbe.v5.9.linesoftextgroups", ftypes.STRING, nil, nil, nil, "NoLinesOfText Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.mantissa = ProtoField.new("Mantissa", "cme.globex.streamlined.sbe.v5.9.mantissa", ftypes.INT64)
omi_cme_globex_streamlined_sbe_v5_9.fields.mantissa_32 = ProtoField.new("Mantissa 32", "cme.globex.streamlined.sbe.v5.9.mantissa32", ftypes.INT32, nil, nil, nil, "mantissa")
omi_cme_globex_streamlined_sbe_v5_9.fields.market_depth = ProtoField.new("Market Depth", "cme.globex.streamlined.sbe.v5.9.marketdepth", ftypes.UINT8, nil, nil, nil, "Indicated the level on the book traded.")
omi_cme_globex_streamlined_sbe_v5_9.fields.market_sector = ProtoField.new("Market Sector", "cme.globex.streamlined.sbe.v5.9.marketsector", ftypes.STRING, nil, nil, nil, "Identifies the market in which a product trades. For e.g. CDS, Dairy")
omi_cme_globex_streamlined_sbe_v5_9.fields.match_event_indicator = ProtoField.new("Match Event Indicator", "cme.globex.streamlined.sbe.v5.9.matcheventindicator", ftypes.STRING, nil, nil, nil, "MatchEventIndicator bit set")
omi_cme_globex_streamlined_sbe_v5_9.fields.maturity_date = ProtoField.new("Maturity Date", "cme.globex.streamlined.sbe.v5.9.maturitydate", ftypes.UINT16, nil, nil, nil, "Maturity date of instrument")
omi_cme_globex_streamlined_sbe_v5_9.fields.maturity_month_year = ProtoField.new("Maturity Month Year", "cme.globex.streamlined.sbe.v5.9.maturitymonthyear", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_code = ProtoField.new("Md Entry Code", "cme.globex.streamlined.sbe.v5.9.mdentrycode", ftypes.UINT8, nil, nil, nil, "List of conditions describing a index value")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_date = ProtoField.new("Md Entry Date", "cme.globex.streamlined.sbe.v5.9.mdentrydate", ftypes.INT32, nil, nil, nil, "Indicates Market Data Entry Date")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_id = ProtoField.new("Md Entry Id", "cme.globex.streamlined.sbe.v5.9.mdentryid", ftypes.STRING, nil, nil, nil, "Market data entry identifier to map multiple prices of a single trade")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_position_no = ProtoField.new("Md Entry Position No", "cme.globex.streamlined.sbe.v5.9.mdentrypositionno", ftypes.INT32, nil, nil, nil, "Position in the book.")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px = ProtoField.new("Md Entry Px", "cme.globex.streamlined.sbe.v5.9.mdentrypx", ftypes.DOUBLE, nil, nil, nil, "Price of the Market Data Entry")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px_decimal = ProtoField.new("Md Entry Px Decimal", "cme.globex.streamlined.sbe.v5.9.mdentrypxdecimal", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px_decimal_optional = ProtoField.new("Md Entry Px Decimal Optional", "cme.globex.streamlined.sbe.v5.9.mdentrypxdecimaloptional", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px_optional = ProtoField.new("Md Entry Px Optional", "cme.globex.streamlined.sbe.v5.9.mdentrypxoptional", ftypes.DOUBLE, nil, nil, nil, "Price of the Market Data Entry")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_size = ProtoField.new("Md Entry Size", "cme.globex.streamlined.sbe.v5.9.mdentrysize", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_size_optional = ProtoField.new("Md Entry Size Optional", "cme.globex.streamlined.sbe.v5.9.mdentrysizeoptional", ftypes.UINT64, nil, nil, nil, "Quantity or volume represented by the Market Data Entry")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_time = ProtoField.new("Md Entry Time", "cme.globex.streamlined.sbe.v5.9.mdentrytime", ftypes.INT32, nil, nil, nil, "Indicates Market Data Entry Timestamp")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_type = ProtoField.new("Md Entry Type", "cme.globex.streamlined.sbe.v5.9.mdentrytype", ftypes.STRING, nil, nil, nil, "Indicates the type of Market Data entry")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_type_indices = ProtoField.new("Md Entry Type Indices", "cme.globex.streamlined.sbe.v5.9.mdentrytypeindices", ftypes.STRING, nil, nil, nil, "Indicates Market Data Entry Type")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_feed_type = ProtoField.new("Md Feed Type", "cme.globex.streamlined.sbe.v5.9.mdfeedtype", ftypes.STRING, nil, nil, nil, "Describes a class of service for a given data feed.")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_feed_type_3 = ProtoField.new("Md Feed Type 3", "cme.globex.streamlined.sbe.v5.9.mdfeedtype3", ftypes.STRING, nil, nil, nil, "Describes a class of service for a given data feed. This value will always be EBX for Eris")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_quote_type = ProtoField.new("Md Quote Type", "cme.globex.streamlined.sbe.v5.9.mdquotetype", ftypes.UINT8, nil, nil, nil, "Identifies the type of quote. 0=Indicative, 1=Tradeable")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_update_action = ProtoField.new("Md Update Action", "cme.globex.streamlined.sbe.v5.9.mdupdateaction", ftypes.UINT8, nil, nil, nil, "Market Data update Action")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_update_action_char = ProtoField.new("Md Update Action Char", "cme.globex.streamlined.sbe.v5.9.mdupdateactionchar", ftypes.STRING, nil, nil, nil, "Indicates the type of Market Data update action")
omi_cme_globex_streamlined_sbe_v5_9.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cme.globex.streamlined.sbe.v5.9.messagesequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_cme_globex_streamlined_sbe_v5_9.fields.message_size = ProtoField.new("Message Size", "cme.globex.streamlined.sbe.v5.9.messagesize", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.min_price_increment = ProtoField.new("Min Price Increment", "cme.globex.streamlined.sbe.v5.9.minpriceincrement", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionEris")
omi_cme_globex_streamlined_sbe_v5_9.fields.min_price_increment_optional = ProtoField.new("Min Price Increment Optional", "cme.globex.streamlined.sbe.v5.9.minpriceincrementoptional", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.month = ProtoField.new("Month", "cme.globex.streamlined.sbe.v5.9.month", ftypes.UINT8, nil, nil, nil, "MM")
omi_cme_globex_streamlined_sbe_v5_9.fields.net_chg_prev_day = ProtoField.new("Net Chg Prev Day", "cme.globex.streamlined.sbe.v5.9.netchgprevday", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_streamlined_sbe_v5_9.fields.net_pct_chg = ProtoField.new("Net Pct Chg", "cme.globex.streamlined.sbe.v5.9.netpctchg", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_streamlined_sbe_v5_9.fields.news_indices_related_sym_group = ProtoField.new("News Indices Related Sym Group", "cme.globex.streamlined.sbe.v5.9.newsindicesrelatedsymgroup", ftypes.STRING, nil, nil, nil, "Specifies the number of repeating symbols specified.")
omi_cme_globex_streamlined_sbe_v5_9.fields.news_indices_related_sym_groups = ProtoField.new("News Indices Related Sym Groups", "cme.globex.streamlined.sbe.v5.9.newsindicesrelatedsymgroups", ftypes.STRING, nil, nil, nil, "NoRelatedSym Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.next_fixed_payment_amount = ProtoField.new("Next Fixed Payment Amount", "cme.globex.streamlined.sbe.v5.9.nextfixedpaymentamount", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.next_fixed_payment_date = ProtoField.new("Next Fixed Payment Date", "cme.globex.streamlined.sbe.v5.9.nextfixedpaymentdate", ftypes.UINT16, nil, nil, nil, "The date the next fixed payment will be made")
omi_cme_globex_streamlined_sbe_v5_9.fields.next_floating_payment_amount = ProtoField.new("Next Floating Payment Amount", "cme.globex.streamlined.sbe.v5.9.nextfloatingpaymentamount", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.next_floating_payment_date = ProtoField.new("Next Floating Payment Date", "cme.globex.streamlined.sbe.v5.9.nextfloatingpaymentdate", ftypes.UINT16, nil, nil, nil, "The date the next floating payment will be made")
omi_cme_globex_streamlined_sbe_v5_9.fields.nominal = ProtoField.new("Nominal", "cme.globex.streamlined.sbe.v5.9.nominal", ftypes.UINT64, nil, nil, nil, "This is the notional value used to calculate NPV and Fixed and Floating Payment amounts")
omi_cme_globex_streamlined_sbe_v5_9.fields.notional_percentage_outstanding = ProtoField.new("Notional Percentage Outstanding", "cme.globex.streamlined.sbe.v5.9.notionalpercentageoutstanding", ftypes.DOUBLE, nil, nil, nil, "Indicates the notional percentage of the deal that is still outstanding based on the remaining components of the index")
omi_cme_globex_streamlined_sbe_v5_9.fields.npv = ProtoField.new("Npv", "cme.globex.streamlined.sbe.v5.9.npv", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.null_value = ProtoField.new("Null Value", "cme.globex.streamlined.sbe.v5.9.nullvalue", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "NullValue")
omi_cme_globex_streamlined_sbe_v5_9.fields.num_in_group = ProtoField.new("Num In Group", "cme.globex.streamlined.sbe.v5.9.numingroup", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.num_in_group_8 = ProtoField.new("Num In Group 8", "cme.globex.streamlined.sbe.v5.9.numingroup8", ftypes.UINT8)
omi_cme_globex_streamlined_sbe_v5_9.fields.number_of_orders = ProtoField.new("Number Of Orders", "cme.globex.streamlined.sbe.v5.9.numberoforders", ftypes.INT32, nil, nil, nil, "The total number of real orders per instrument that participated in a match step within a match event")
omi_cme_globex_streamlined_sbe_v5_9.fields.open_close_settl_flag = ProtoField.new("Open Close Settl Flag", "cme.globex.streamlined.sbe.v5.9.openclosesettlflag", ftypes.UINT8, nil, nil, nil, "Flag that identifies a market data entry")
omi_cme_globex_streamlined_sbe_v5_9.fields.order_qty = ProtoField.new("Order Qty", "cme.globex.streamlined.sbe.v5.9.orderqty", ftypes.UINT64, nil, nil, nil, "Quantity Requested")
omi_cme_globex_streamlined_sbe_v5_9.fields.orig_time_utc = ProtoField.new("Orig Time", "cme.globex.streamlined.sbe.v5.9.origtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of message origination expressed as number of nanoseconds since unix epoch")
omi_cme_globex_streamlined_sbe_v5_9.fields.orig_time = ProtoField.new("Orig Time", "cme.globex.streamlined.sbe.v5.9.origtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of message origination expressed as number of nanoseconds since unix epoch")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_group = ProtoField.new("Otc Group", "cme.globex.streamlined.sbe.v5.9.otcgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_groups = ProtoField.new("Otc Groups", "cme.globex.streamlined.sbe.v5.9.otcgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_original_group = ProtoField.new("Otc Original Group", "cme.globex.streamlined.sbe.v5.9.otcoriginalgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_original_groups = ProtoField.new("Otc Original Groups", "cme.globex.streamlined.sbe.v5.9.otcoriginalgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_security_alt_id_group = ProtoField.new("Otc Security Alt Id Group", "cme.globex.streamlined.sbe.v5.9.otcsecurityaltidgroup", ftypes.STRING, nil, nil, nil, "Number of entries in AltID group.")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_security_alt_id_groups = ProtoField.new("Otc Security Alt Id Groups", "cme.globex.streamlined.sbe.v5.9.otcsecurityaltidgroups", ftypes.STRING, nil, nil, nil, "NoSecurityAltID Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_underlyings_group = ProtoField.new("Otc Underlyings Group", "cme.globex.streamlined.sbe.v5.9.otcunderlyingsgroup", ftypes.STRING, nil, nil, nil, "Number of underlying legs that make up the security")
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_underlyings_groups = ProtoField.new("Otc Underlyings Groups", "cme.globex.streamlined.sbe.v5.9.otcunderlyingsgroups", ftypes.STRING, nil, nil, nil, "NoUnderlyings Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.p_v_01 = ProtoField.new("P V 01", "cme.globex.streamlined.sbe.v5.9.pv01", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "cme.globex.streamlined.sbe.v5.9.packetsequencenumber", ftypes.UINT32)
omi_cme_globex_streamlined_sbe_v5_9.fields.party_id = ProtoField.new("Party Id", "cme.globex.streamlined.sbe.v5.9.partyid", ftypes.STRING, nil, nil, nil, "Party identifier/code")
omi_cme_globex_streamlined_sbe_v5_9.fields.party_role = ProtoField.new("Party Role", "cme.globex.streamlined.sbe.v5.9.partyrole", ftypes.STRING, nil, nil, nil, "Identifies the type or role of the PartyID specified")
omi_cme_globex_streamlined_sbe_v5_9.fields.percent_trading = ProtoField.new("Percent Trading", "cme.globex.streamlined.sbe.v5.9.percenttrading", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_streamlined_sbe_v5_9.fields.previous_eris_pai = ProtoField.new("Previous Eris Pai", "cme.globex.streamlined.sbe.v5.9.previouserispai", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.previous_fixing_date = ProtoField.new("Previous Fixing Date", "cme.globex.streamlined.sbe.v5.9.previousfixingdate", ftypes.UINT16, nil, nil, nil, "Issue date for one leg of a multi-issue trade. It is the previous fixing date on the float leg.")
omi_cme_globex_streamlined_sbe_v5_9.fields.previous_fixing_rate = ProtoField.new("Previous Fixing Rate", "cme.globex.streamlined.sbe.v5.9.previousfixingrate", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.price_type = ProtoField.new("Price Type", "cme.globex.streamlined.sbe.v5.9.pricetype", ftypes.UINT16, nil, nil, nil, "Valid price types for intraday trade")
omi_cme_globex_streamlined_sbe_v5_9.fields.product = ProtoField.new("Product", "cme.globex.streamlined.sbe.v5.9.product", ftypes.INT8, nil, nil, nil, "Indicates the type of product the instrument is associated with in the message")
omi_cme_globex_streamlined_sbe_v5_9.fields.product_complex = ProtoField.new("Product Complex", "cme.globex.streamlined.sbe.v5.9.productcomplex", ftypes.STRING, nil, nil, nil, "Identifies an entire suite of products for a given market.")
omi_cme_globex_streamlined_sbe_v5_9.fields.product_optional = ProtoField.new("Product Optional", "cme.globex.streamlined.sbe.v5.9.productoptional", ftypes.UINT8, nil, nil, nil, "Identifies the type of product.")
omi_cme_globex_streamlined_sbe_v5_9.fields.put_or_call = ProtoField.new("Put Or Call", "cme.globex.streamlined.sbe.v5.9.putorcall", ftypes.UINT8, nil, nil, nil, "Indicates whether an option instrument is a put or call")
omi_cme_globex_streamlined_sbe_v5_9.fields.quote_condition = ProtoField.new("Quote Condition", "cme.globex.streamlined.sbe.v5.9.quotecondition", ftypes.STRING, nil, nil, nil, "Condition describing a quote")
omi_cme_globex_streamlined_sbe_v5_9.fields.quote_req_id = ProtoField.new("Quote Req Id", "cme.globex.streamlined.sbe.v5.9.quotereqid", ftypes.STRING, nil, nil, nil, "Quote request ID defined by the exchange.")
omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request_related_sym_group = ProtoField.new("Quote Request Related Sym Group", "cme.globex.streamlined.sbe.v5.9.quoterequestrelatedsymgroup", ftypes.STRING, nil, nil, nil, "Specifies the number of repeating symbols specified.")
omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request_related_sym_groups = ProtoField.new("Quote Request Related Sym Groups", "cme.globex.streamlined.sbe.v5.9.quoterequestrelatedsymgroups", ftypes.STRING, nil, nil, nil, "NoRelatedSym Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.quote_type = ProtoField.new("Quote Type", "cme.globex.streamlined.sbe.v5.9.quotetype", ftypes.UINT8, nil, nil, nil, "Type of quote requested. A tradable quote can trade against other orders and quotes upon acceptance.")
omi_cme_globex_streamlined_sbe_v5_9.fields.rate_descriptor = ProtoField.new("Rate Descriptor", "cme.globex.streamlined.sbe.v5.9.ratedescriptor", ftypes.STRING, nil, nil, nil, "Rate Descriptor.")
omi_cme_globex_streamlined_sbe_v5_9.fields.rate_type = ProtoField.new("Rate Type", "cme.globex.streamlined.sbe.v5.9.ratetype", ftypes.STRING, nil, nil, nil, "Rate type for the swap and spread.")
omi_cme_globex_streamlined_sbe_v5_9.fields.recovery_msg = ProtoField.new("Recovery Msg", "cme.globex.streamlined.sbe.v5.9.recoverymsg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "RecoveryMsg")
omi_cme_globex_streamlined_sbe_v5_9.fields.reference_id_100 = ProtoField.new("Reference Id 100", "cme.globex.streamlined.sbe.v5.9.referenceid100", ftypes.STRING, nil, nil, nil, "For future use")
omi_cme_globex_streamlined_sbe_v5_9.fields.reference_id_50 = ProtoField.new("Reference Id 50", "cme.globex.streamlined.sbe.v5.9.referenceid50", ftypes.STRING, nil, nil, nil, "For future use")
omi_cme_globex_streamlined_sbe_v5_9.fields.related_instrument_type = ProtoField.new("Related Instrument Type", "cme.globex.streamlined.sbe.v5.9.relatedinstrumenttype", ftypes.UINT8, nil, nil, nil, "The type of instrument relationship")
omi_cme_globex_streamlined_sbe_v5_9.fields.related_security_group = ProtoField.new("Related Security Group", "cme.globex.streamlined.sbe.v5.9.relatedsecuritygroup", ftypes.STRING, nil, nil, nil, "Instrument Symbol Suffix for T+1 (Next Trading day)")
omi_cme_globex_streamlined_sbe_v5_9.fields.related_symbol = ProtoField.new("Related Symbol", "cme.globex.streamlined.sbe.v5.9.relatedsymbol", ftypes.STRING, nil, nil, nil, "Related instrument Symbol")
omi_cme_globex_streamlined_sbe_v5_9.fields.reserved_4_to_7 = ProtoField.new("Reserved 4 To 7", "cme.globex.streamlined.sbe.v5.9.reserved4to7", ftypes.UINT8, nil, base.DEC, 0x78, "4 reserved bits")
omi_cme_globex_streamlined_sbe_v5_9.fields.reserved_7 = ProtoField.new("Reserved 7", "cme.globex.streamlined.sbe.v5.9.reserved7", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "1 reserved bit")
omi_cme_globex_streamlined_sbe_v5_9.fields.restructuring_type = ProtoField.new("Restructuring Type", "cme.globex.streamlined.sbe.v5.9.restructuringtype", ftypes.STRING, nil, nil, nil, "A category of CDS credit event in which the underlying bond experiences a restructuring")
omi_cme_globex_streamlined_sbe_v5_9.fields.rounded = ProtoField.new("Rounded", "cme.globex.streamlined.sbe.v5.9.rounded", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cme_globex_streamlined_sbe_v5_9.fields.rpt_seq = ProtoField.new("Rpt Seq", "cme.globex.streamlined.sbe.v5.9.rptseq", ftypes.UINT32, nil, nil, nil, "Sequence number per Index update")
omi_cme_globex_streamlined_sbe_v5_9.fields.schema_id = ProtoField.new("Schema Id", "cme.globex.streamlined.sbe.v5.9.schemaid", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.sector_group = ProtoField.new("Sector Group", "cme.globex.streamlined.sbe.v5.9.sectorgroup", ftypes.STRING, nil, nil, nil, "Group of related products. For e.g. High Yield, Cheese")
omi_cme_globex_streamlined_sbe_v5_9.fields.sector_sub_group = ProtoField.new("Sector Sub Group", "cme.globex.streamlined.sbe.v5.9.sectorsubgroup", ftypes.STRING, nil, nil, nil, "A further qualification of Sector Group For e.g. North American")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id = ProtoField.new("Security Alt Id", "cme.globex.streamlined.sbe.v5.9.securityaltid", ftypes.STRING, nil, nil, nil, "Expanded instrument description.")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id_50 = ProtoField.new("Security Alt Id 50", "cme.globex.streamlined.sbe.v5.9.securityaltid50", ftypes.STRING, nil, nil, nil, "Expanded instrument description.")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id_source = ProtoField.new("Security Alt Id Source", "cme.globex.streamlined.sbe.v5.9.securityaltidsource", ftypes.STRING, nil, nil, nil, "Identifies class or source of the SecurityAltID (455) value.")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id_source_optional = ProtoField.new("Security Alt Id Source Optional", "cme.globex.streamlined.sbe.v5.9.securityaltidsourceoptional", ftypes.STRING, nil, nil, nil, "Identifies class or source of the SecurityAltID (455) value.")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_description = ProtoField.new("Security Description", "cme.globex.streamlined.sbe.v5.9.securitydescription", ftypes.STRING, nil, nil, nil, "Ticker symbol. Common, &amp;quot;human understood&amp;quot; representation of the security.")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_exchange = ProtoField.new("Security Exchange", "cme.globex.streamlined.sbe.v5.9.securityexchange", ftypes.STRING, nil, nil, nil, "Market used to help identify an instrument")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_exchange_4 = ProtoField.new("Security Exchange 4", "cme.globex.streamlined.sbe.v5.9.securityexchange4", ftypes.STRING, nil, nil, nil, "Market used to help identify an instrument")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_group_12 = ProtoField.new("Security Group 12", "cme.globex.streamlined.sbe.v5.9.securitygroup12", ftypes.STRING, nil, nil, nil, "Product code.")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_group_26 = ProtoField.new("Security Group 26", "cme.globex.streamlined.sbe.v5.9.securitygroup26", ftypes.STRING, nil, nil, nil, "Indicates the product code for the instrument")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_id = ProtoField.new("Security Id", "cme.globex.streamlined.sbe.v5.9.securityid", ftypes.UINT64, nil, nil, nil, "Unique security ID")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_sub_type = ProtoField.new("Security Sub Type", "cme.globex.streamlined.sbe.v5.9.securitysubtype", ftypes.STRING, nil, nil, nil, "SecuritySubType for CDS only")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_type = ProtoField.new("Security Type", "cme.globex.streamlined.sbe.v5.9.securitytype", ftypes.STRING, nil, nil, nil, "Indicates type of security")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_type_4 = ProtoField.new("Security Type 4", "cme.globex.streamlined.sbe.v5.9.securitytype4", ftypes.STRING, nil, nil, nil, "Identifies the type of instrument.")
omi_cme_globex_streamlined_sbe_v5_9.fields.security_update_action = ProtoField.new("Security Update Action", "cme.globex.streamlined.sbe.v5.9.securityupdateaction", ftypes.STRING, nil, nil, nil, "Included on the message when a modification or deletion occurs.")
omi_cme_globex_streamlined_sbe_v5_9.fields.sending_time_utc = ProtoField.new("Sending Time", "cme.globex.streamlined.sbe.v5.9.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Packet Sending Time")
omi_cme_globex_streamlined_sbe_v5_9.fields.sending_time = ProtoField.new("Sending Time", "cme.globex.streamlined.sbe.v5.9.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Packet Sending Time")
omi_cme_globex_streamlined_sbe_v5_9.fields.seniority = ProtoField.new("Seniority", "cme.globex.streamlined.sbe.v5.9.seniority", ftypes.STRING, nil, nil, nil, "Specifies which issue (underlying bond) will receive payment priority in the event of a default")
omi_cme_globex_streamlined_sbe_v5_9.fields.settl_date = ProtoField.new("Settl Date", "cme.globex.streamlined.sbe.v5.9.settldate", ftypes.UINT16, nil, nil, nil, "Indicates date of settlement")
omi_cme_globex_streamlined_sbe_v5_9.fields.settl_price_type = ProtoField.new("Settl Price Type", "cme.globex.streamlined.sbe.v5.9.settlpricetype", ftypes.STRING, nil, nil, nil, "SettlPriceType bit set")
omi_cme_globex_streamlined_sbe_v5_9.fields.settlement_npv = ProtoField.new("Settlement Npv", "cme.globex.streamlined.sbe.v5.9.settlementnpv", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.simple_binary_header = ProtoField.new("Simple Binary Header", "cme.globex.streamlined.sbe.v5.9.simplebinaryheader", ftypes.STRING, nil, nil, nil, "Template ID and length of message root")
omi_cme_globex_streamlined_sbe_v5_9.fields.strategy_link_id = ProtoField.new("Strategy Link Id", "cme.globex.streamlined.sbe.v5.9.strategylinkid", ftypes.STRING, nil, nil, nil, "Identifies the multileg strategy (e.g. spread) to which the trade belongs. This links together trade legs executed as part of a strategy during a single match event.")
omi_cme_globex_streamlined_sbe_v5_9.fields.strike_price = ProtoField.new("Strike Price", "cme.globex.streamlined.sbe.v5.9.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike Price for an option instrument")
omi_cme_globex_streamlined_sbe_v5_9.fields.strike_price_decimal = ProtoField.new("Strike Price Decimal", "cme.globex.streamlined.sbe.v5.9.strikepricedecimal", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.strike_price_decimal_optional = ProtoField.new("Strike Price Decimal Optional", "cme.globex.streamlined.sbe.v5.9.strikepricedecimaloptional", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.symbol = ProtoField.new("Symbol", "cme.globex.streamlined.sbe.v5.9.symbol", ftypes.STRING, nil, nil, nil, "Instrument Name or Symbol.")
omi_cme_globex_streamlined_sbe_v5_9.fields.tcp_sending_time = ProtoField.new("Tcp Sending Time", "cme.globex.streamlined.sbe.v5.9.tcpsendingtime", ftypes.UINT64, nil, nil, nil, "Packet Sending Time")
omi_cme_globex_streamlined_sbe_v5_9.fields.template_id = ProtoField.new("Template Id", "cme.globex.streamlined.sbe.v5.9.templateid", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.text = ProtoField.new("Text", "cme.globex.streamlined.sbe.v5.9.text", ftypes.STRING, nil, nil, nil, "Free format text string. May include logout confirmation or reason for logout")
omi_cme_globex_streamlined_sbe_v5_9.fields.text_500 = ProtoField.new("Text 500", "cme.globex.streamlined.sbe.v5.9.text500", ftypes.STRING, nil, nil, nil, "This general purpose text field could contain any post-trade instructions used by customers based on mutual understanding with their clearing firm. If incoming value is greater than max length then take the right most fifty bytes. No validation is done for valid values and this is a pass through to clearing. After any right justification if applicable the incoming value is flipped back in the execution report and also becomes an attribute of the order.")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_group = ProtoField.new("Trade Blocks Group", "cme.globex.streamlined.sbe.v5.9.tradeblocksgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_groups = ProtoField.new("Trade Blocks Groups", "cme.globex.streamlined.sbe.v5.9.tradeblocksgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legacy_group = ProtoField.new("Trade Blocks Legacy Group", "cme.globex.streamlined.sbe.v5.9.tradeblockslegacygroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legacy_groups = ProtoField.new("Trade Blocks Legacy Groups", "cme.globex.streamlined.sbe.v5.9.tradeblockslegacygroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legs_group = ProtoField.new("Trade Blocks Legs Group", "cme.globex.streamlined.sbe.v5.9.tradeblockslegsgroup", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legs_groups = ProtoField.new("Trade Blocks Legs Groups", "cme.globex.streamlined.sbe.v5.9.tradeblockslegsgroups", ftypes.STRING, nil, nil, nil, "NoLegs Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_group = ProtoField.new("Trade Blocks Original Group", "cme.globex.streamlined.sbe.v5.9.tradeblocksoriginalgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_groups = ProtoField.new("Trade Blocks Original Groups", "cme.globex.streamlined.sbe.v5.9.tradeblocksoriginalgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_legs_group = ProtoField.new("Trade Blocks Original Legs Group", "cme.globex.streamlined.sbe.v5.9.tradeblocksoriginallegsgroup", ftypes.STRING, nil, nil, nil, "Number of legs (repeating groups)")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_legs_groups = ProtoField.new("Trade Blocks Original Legs Groups", "cme.globex.streamlined.sbe.v5.9.tradeblocksoriginallegsgroups", ftypes.STRING, nil, nil, nil, "NoLegs Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_party_ids_group = ProtoField.new("Trade Blocks Party Ids Group", "cme.globex.streamlined.sbe.v5.9.tradeblockspartyidsgroup", ftypes.STRING, nil, nil, nil, "Number of party roles")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_party_ids_groups = ProtoField.new("Trade Blocks Party Ids Groups", "cme.globex.streamlined.sbe.v5.9.tradeblockspartyidsgroups", ftypes.STRING, nil, nil, nil, "NoPartyIDs Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_underlyings_group = ProtoField.new("Trade Blocks Underlyings Group", "cme.globex.streamlined.sbe.v5.9.tradeblocksunderlyingsgroup", ftypes.STRING, nil, nil, nil, "Number of underlying legs that make up the security")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_underlyings_groups = ProtoField.new("Trade Blocks Underlyings Groups", "cme.globex.streamlined.sbe.v5.9.tradeblocksunderlyingsgroups", ftypes.STRING, nil, nil, nil, "NoUnderlyings Block")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_date = ProtoField.new("Trade Date", "cme.globex.streamlined.sbe.v5.9.tradedate", ftypes.UINT16, nil, nil, nil, "Indicates date of trade referenced in this message in YYYYMMDD format (expressed in local time at place of trade). Returned only in trade and trade cancel execution reports.")
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_id = ProtoField.new("Trade Id", "cme.globex.streamlined.sbe.v5.9.tradeid", ftypes.INT32, nil, nil, nil, "Unique Trade Entry ID per Instrument and Trading Date")
omi_cme_globex_streamlined_sbe_v5_9.fields.trading_reference_date = ProtoField.new("Trading Reference Date", "cme.globex.streamlined.sbe.v5.9.tradingreferencedate", ftypes.UINT16, nil, nil, nil, "Indicates the business date for previous settlement price")
omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time_utc = ProtoField.new("Transact Time", "cme.globex.streamlined.sbe.v5.9.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of event processing time in number of nanoseconds since Unix epoch")
omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time = ProtoField.new("Transact Time", "cme.globex.streamlined.sbe.v5.9.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of event processing time in number of nanoseconds since Unix epoch")
omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time_optional_utc = ProtoField.new("Transact Time Optional", "cme.globex.streamlined.sbe.v5.9.transacttimeoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of event processing time in number of nanoseconds since Unix epoch. Not present for EFP (828=2) and EFR (828=11) transactions")
omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time_optional = ProtoField.new("Transact Time Optional", "cme.globex.streamlined.sbe.v5.9.transacttimeoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of event processing time in number of nanoseconds since Unix epoch. Not present for EFP (828=2) and EFR (828=11) transactions")
omi_cme_globex_streamlined_sbe_v5_9.fields.trd_type = ProtoField.new("Trd Type", "cme.globex.streamlined.sbe.v5.9.trdtype", ftypes.UINT8, nil, nil, nil, "Valid trade types for intraday trade")
omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_maturity_month_year = ProtoField.new("Underlying Maturity Month Year", "cme.globex.streamlined.sbe.v5.9.underlyingmaturitymonthyear", ftypes.STRING, nil, nil, nil, "Number of underlying legs that make up the security")
omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_security_exchange = ProtoField.new("Underlying Security Exchange", "cme.globex.streamlined.sbe.v5.9.underlyingsecurityexchange", ftypes.STRING, nil, nil, nil, "Underlying Security's SecurityExchange")
omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_security_type = ProtoField.new("Underlying Security Type", "cme.globex.streamlined.sbe.v5.9.underlyingsecuritytype", ftypes.STRING, nil, nil, nil, "Underlying Security's SecurityType")
omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "cme.globex.streamlined.sbe.v5.9.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying Security's symbol")
omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure = ProtoField.new("Unit Of Measure", "cme.globex.streamlined.sbe.v5.9.unitofmeasure", ftypes.STRING, nil, nil, nil, "Unit of measure for the products' original contract size")
omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_currency = ProtoField.new("Unit Of Measure Currency", "cme.globex.streamlined.sbe.v5.9.unitofmeasurecurrency", ftypes.STRING, nil, nil, nil, "Indicates the ISO Currency code if it is a currency product")
omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_currency_3 = ProtoField.new("Unit Of Measure Currency 3", "cme.globex.streamlined.sbe.v5.9.unitofmeasurecurrency3", ftypes.STRING, nil, nil, nil, "Indicates the ISO Currency code if it is a currency product")
omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_qty_decimal = ProtoField.new("Unit Of Measure Qty Decimal", "cme.globex.streamlined.sbe.v5.9.unitofmeasureqtydecimal", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_qty_decimal_optional = ProtoField.new("Unit Of Measure Qty Decimal Optional", "cme.globex.streamlined.sbe.v5.9.unitofmeasureqtydecimaloptional", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message.")
omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_qty_optional = ProtoField.new("Unit Of Measure Qty Optional", "cme.globex.streamlined.sbe.v5.9.unitofmeasureqtyoptional", ftypes.DOUBLE, nil, nil, nil, "This field contains the notional value for each instrument. The notional value is equivalent to the corresponding premium-quoted contract")
omi_cme_globex_streamlined_sbe_v5_9.fields.user_defined_instrument = ProtoField.new("User Defined Instrument", "cme.globex.streamlined.sbe.v5.9.userdefinedinstrument", ftypes.STRING, nil, nil, nil, "Identifies user-defined instruments. If the tag is not present, the instrument is not user-defined.")
omi_cme_globex_streamlined_sbe_v5_9.fields.version = ProtoField.new("Version", "cme.globex.streamlined.sbe.v5.9.version", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.vol_type = ProtoField.new("Vol Type", "cme.globex.streamlined.sbe.v5.9.voltype", ftypes.UINT16, nil, nil, nil, "Volume types for end of day volume")
omi_cme_globex_streamlined_sbe_v5_9.fields.week = ProtoField.new("Week", "cme.globex.streamlined.sbe.v5.9.week", ftypes.UINT8, nil, nil, nil, "WW")
omi_cme_globex_streamlined_sbe_v5_9.fields.year = ProtoField.new("Year", "cme.globex.streamlined.sbe.v5.9.year", ftypes.UINT16, nil, nil, nil, "YYYY")
omi_cme_globex_streamlined_sbe_v5_9.fields.yield = ProtoField.new("Yield", "cme.globex.streamlined.sbe.v5.9.yield", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_streamlined_sbe_v5_9.fields.yield_type = ProtoField.new("Yield Type", "cme.globex.streamlined.sbe.v5.9.yieldtype", ftypes.STRING, nil, nil, nil, "Type of yield")

-- Cme Globex Streamlined Sbe 5.9 Framing
omi_cme_globex_streamlined_sbe_v5_9.fields.binary_packet_header = ProtoField.new("Binary Packet Header", "cme.globex.streamlined.sbe.v5.9.binarypacketheader", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet Header")
omi_cme_globex_streamlined_sbe_v5_9.fields.mdp3_message = ProtoField.new("Mdp3 Message", "cme.globex.streamlined.sbe.v5.9.mdp3message", ftypes.STRING, nil, nil, nil, "Cme Market Data Message")
omi_cme_globex_streamlined_sbe_v5_9.fields.message_header = ProtoField.new("Message Header", "cme.globex.streamlined.sbe.v5.9.messageheader", ftypes.STRING, nil, nil, nil, "Message Size followed by the Simple Binary Header")
omi_cme_globex_streamlined_sbe_v5_9.fields.tcp_frame = ProtoField.new("Tcp Frame", "cme.globex.streamlined.sbe.v5.9.tcpframe", ftypes.STRING, nil, nil, nil, "One technical header framed Cme Sbe message")
omi_cme_globex_streamlined_sbe_v5_9.fields.tcp_message = ProtoField.new("Tcp Message", "cme.globex.streamlined.sbe.v5.9.tcpmessage", ftypes.STRING, nil, nil, nil, "Cme Market Data Message")
omi_cme_globex_streamlined_sbe_v5_9.fields.tcp_packet = ProtoField.new("Tcp Packet", "cme.globex.streamlined.sbe.v5.9.tcppacket", ftypes.STRING, nil, nil, nil, "Cme Sbe Tcp Packet")
omi_cme_globex_streamlined_sbe_v5_9.fields.technical_header = ProtoField.new("Technical Header", "cme.globex.streamlined.sbe.v5.9.technicalheader", ftypes.STRING, nil, nil, nil, "Cme Technical Header")
omi_cme_globex_streamlined_sbe_v5_9.fields.udp_packet = ProtoField.new("Udp Packet", "cme.globex.streamlined.sbe.v5.9.udppacket", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet")

-- Cme Globex Streamlined 5.9 Session Messages
omi_cme_globex_streamlined_sbe_v5_9.fields.admin_heartbeat = ProtoField.new("Admin Heartbeat", "cme.globex.streamlined.sbe.v5.9.adminheartbeat", ftypes.BYTES, nil, nil, nil, "AdminHeartbeat")

-- Cme Globex Streamlined 5.9 Application Messages
omi_cme_globex_streamlined_sbe_v5_9.fields.admin_login = ProtoField.new("Admin Login", "cme.globex.streamlined.sbe.v5.9.adminlogin", ftypes.STRING, nil, nil, nil, "AdminLogin")
omi_cme_globex_streamlined_sbe_v5_9.fields.admin_logout = ProtoField.new("Admin Logout", "cme.globex.streamlined.sbe.v5.9.adminlogout", ftypes.STRING, nil, nil, nil, "AdminLogout")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_eris_351 = ProtoField.new("Md Incremental Refresh Eris 351", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefresheris351", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshEris")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_eris_353 = ProtoField.new("Md Incremental Refresh Eris 353", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefresheris353", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshEris")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_eris_reference_data_and_daily_statistics = ProtoField.new("Md Incremental Refresh Eris Reference Data And Daily Statistics", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefresherisreferencedataanddailystatistics", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshErisReferenceDataAndDailyStatistics")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_indices = ProtoField.new("Md Incremental Refresh Indices", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefreshindices", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshIndices")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_ot_c_356 = ProtoField.new("Md Incremental Refresh Ot C 356", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefreshotc356", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshOTC")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_ot_c_366 = ProtoField.new("Md Incremental Refresh Ot C 366", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefreshotc366", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshOTC")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_trade_blocks_340 = ProtoField.new("Md Incremental Refresh Trade Blocks 340", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefreshtradeblocks340", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshTradeBlocks")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_trade_blocks_349 = ProtoField.new("Md Incremental Refresh Trade Blocks 349", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefreshtradeblocks349", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshTradeBlocks")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_trade_blocks_365 = ProtoField.new("Md Incremental Refresh Trade Blocks 365", "cme.globex.streamlined.sbe.v5.9.mdincrementalrefreshtradeblocks365", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshTradeBlocks")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_instrument_definition_eris = ProtoField.new("Md Instrument Definition Eris", "cme.globex.streamlined.sbe.v5.9.mdinstrumentdefinitioneris", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionEris")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_instrument_definition_indices = ProtoField.new("Md Instrument Definition Indices", "cme.globex.streamlined.sbe.v5.9.mdinstrumentdefinitionindices", ftypes.STRING, nil, nil, nil, "MDInstrumentDefinitionIndices")
omi_cme_globex_streamlined_sbe_v5_9.fields.md_news_indices = ProtoField.new("Md News Indices", "cme.globex.streamlined.sbe.v5.9.mdnewsindices", ftypes.STRING, nil, nil, nil, "MDNewsIndices")
omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request = ProtoField.new("Quote Request", "cme.globex.streamlined.sbe.v5.9.quoterequest", ftypes.STRING, nil, nil, nil, "QuoteRequest")

-- Cme Globex Streamlined Sbe 5.9 Generated Fields
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_feed_types_group_index = ProtoField.new("Eris Feed Types Group Index", "cme.globex.streamlined.sbe.v5.9.erisfeedtypesgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_group_index = ProtoField.new("Eris Group Index", "cme.globex.streamlined.sbe.v5.9.erisgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_security_alt_id_group_index = ProtoField.new("Eris Leg Security Alt Id Group Index", "cme.globex.streamlined.sbe.v5.9.erislegsecurityaltidgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_legs_group_index = ProtoField.new("Eris Legs Group Index", "cme.globex.streamlined.sbe.v5.9.erislegsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_original_group_index = ProtoField.new("Eris Original Group Index", "cme.globex.streamlined.sbe.v5.9.erisoriginalgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_group_index = ProtoField.new("Eris Reference Data Group Index", "cme.globex.streamlined.sbe.v5.9.erisreferencedatagroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_security_alt_id_group_index = ProtoField.new("Eris Reference Data Security Alt Id Group Index", "cme.globex.streamlined.sbe.v5.9.erisreferencedatasecurityaltidgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.eris_security_alt_id_group_index = ProtoField.new("Eris Security Alt Id Group Index", "cme.globex.streamlined.sbe.v5.9.erissecurityaltidgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.events_group_index = ProtoField.new("Events Group Index", "cme.globex.streamlined.sbe.v5.9.eventsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_events_group_index = ProtoField.new("Incremental Refresh Eris Events Group Index", "cme.globex.streamlined.sbe.v5.9.incrementalrefresheriseventsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_related_instruments_group_index = ProtoField.new("Incremental Refresh Eris Related Instruments Group Index", "cme.globex.streamlined.sbe.v5.9.incrementalrefresherisrelatedinstrumentsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_indices_group_index = ProtoField.new("Incremental Refresh Indices Group Index", "cme.globex.streamlined.sbe.v5.9.incrementalrefreshindicesgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.indices_events_group_index = ProtoField.new("Indices Events Group Index", "cme.globex.streamlined.sbe.v5.9.indiceseventsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_group_index = ProtoField.new("Inst Attrib Group Index", "cme.globex.streamlined.sbe.v5.9.instattribgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.lines_of_text_group_index = ProtoField.new("Lines Of Text Group Index", "cme.globex.streamlined.sbe.v5.9.linesoftextgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.news_indices_related_sym_group_index = ProtoField.new("News Indices Related Sym Group Index", "cme.globex.streamlined.sbe.v5.9.newsindicesrelatedsymgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_group_index = ProtoField.new("Otc Group Index", "cme.globex.streamlined.sbe.v5.9.otcgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_original_group_index = ProtoField.new("Otc Original Group Index", "cme.globex.streamlined.sbe.v5.9.otcoriginalgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_security_alt_id_group_index = ProtoField.new("Otc Security Alt Id Group Index", "cme.globex.streamlined.sbe.v5.9.otcsecurityaltidgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.otc_underlyings_group_index = ProtoField.new("Otc Underlyings Group Index", "cme.globex.streamlined.sbe.v5.9.otcunderlyingsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request_related_sym_group_index = ProtoField.new("Quote Request Related Sym Group Index", "cme.globex.streamlined.sbe.v5.9.quoterequestrelatedsymgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_group_index = ProtoField.new("Trade Blocks Group Index", "cme.globex.streamlined.sbe.v5.9.tradeblocksgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legacy_group_index = ProtoField.new("Trade Blocks Legacy Group Index", "cme.globex.streamlined.sbe.v5.9.tradeblockslegacygroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legs_group_index = ProtoField.new("Trade Blocks Legs Group Index", "cme.globex.streamlined.sbe.v5.9.tradeblockslegsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_group_index = ProtoField.new("Trade Blocks Original Group Index", "cme.globex.streamlined.sbe.v5.9.tradeblocksoriginalgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_legs_group_index = ProtoField.new("Trade Blocks Original Legs Group Index", "cme.globex.streamlined.sbe.v5.9.tradeblocksoriginallegsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_party_ids_group_index = ProtoField.new("Trade Blocks Party Ids Group Index", "cme.globex.streamlined.sbe.v5.9.tradeblockspartyidsgroupindex", ftypes.UINT16)
omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_underlyings_group_index = ProtoField.new("Trade Blocks Underlyings Group Index", "cme.globex.streamlined.sbe.v5.9.tradeblocksunderlyingsgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cme_globex_streamlined_sbe_v5_9.experts.undecoded = ProtoExpert.new("cme.globex.streamlined.sbe.v5.9.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cme_globex_streamlined_sbe_v5_9.experts.trailing_bytes = ProtoExpert.new("cme.globex.streamlined.sbe.v5.9.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_cme_globex_streamlined_sbe_v5_9.experts.message_size_too_small = ProtoExpert.new("cme.globex.streamlined.sbe.v5.9.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cme Globex Streamlined Sbe 5.9 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cme_globex_streamlined_sbe_v5_9.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cme Globex Streamlined Sbe 5.9 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.repeating_groups = true
show.indexes = true

-- Register Cme Globex Streamlined Sbe 5.9 Show Options
omi_cme_globex_streamlined_sbe_v5_9.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cme_globex_streamlined_sbe_v5_9.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cme_globex_streamlined_sbe_v5_9.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cme_globex_streamlined_sbe_v5_9.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cme_globex_streamlined_sbe_v5_9.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cme_globex_streamlined_sbe_v5_9.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cme_globex_streamlined_sbe_v5_9.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cme_globex_streamlined_sbe_v5_9.prefs.show_application_messages then
    show.application_messages = omi_cme_globex_streamlined_sbe_v5_9.prefs.show_application_messages
  end
  if show.headers ~= omi_cme_globex_streamlined_sbe_v5_9.prefs.show_headers then
    show.headers = omi_cme_globex_streamlined_sbe_v5_9.prefs.show_headers
  end
  if show.repeating_groups ~= omi_cme_globex_streamlined_sbe_v5_9.prefs.show_repeating_groups then
    show.repeating_groups = omi_cme_globex_streamlined_sbe_v5_9.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cme_globex_streamlined_sbe_v5_9.prefs.show_structs then
    show.structs = omi_cme_globex_streamlined_sbe_v5_9.prefs.show_structs
  end
  if show.indexes ~= omi_cme_globex_streamlined_sbe_v5_9.prefs.show_indexes then
    show.indexes = omi_cme_globex_streamlined_sbe_v5_9.prefs.show_indexes
  end
  if cme_globex_streamlined_sbe_v5_9.timestamp_format ~= omi_cme_globex_streamlined_sbe_v5_9.prefs.timestamp_format then
    cme_globex_streamlined_sbe_v5_9.timestamp_format = omi_cme_globex_streamlined_sbe_v5_9.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Cme Globex Streamlined Sbe 5.9 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accrual Days: How many days have passed since settlement price was last calculated

cme_globex_streamlined_sbe_v5_9.accrual_days = {}

-- Size: Accrual Days
cme_globex_streamlined_sbe_v5_9.accrual_days.size = 4

-- Parse: Accrual Days
cme_globex_streamlined_sbe_v5_9.accrual_days.parse = TvbRange.le_uint

-- Display: Accrual Days
cme_globex_streamlined_sbe_v5_9.accrual_days.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Accrual Days: No Value"
  end

  return "Accrual Days: "..value
end

-- Dissect: Accrual Days
cme_globex_streamlined_sbe_v5_9.accrual_days.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.accrual_days.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.accrual_days.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.accrual_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.accrual_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Side: Indicates which side is aggressor of the trade. If there is no value present,
-- then there is no aggressor.

cme_globex_streamlined_sbe_v5_9.aggressor_side = {}

-- Size: Aggressor Side
cme_globex_streamlined_sbe_v5_9.aggressor_side.size = 1

-- Parse: Aggressor Side
cme_globex_streamlined_sbe_v5_9.aggressor_side.parse = TvbRange.uint

-- Display: Aggressor Side
cme_globex_streamlined_sbe_v5_9.aggressor_side.display = function(value)
  if value == 255 then
    return "Aggressor Side: No Value"
  end
  if value == 0 then
    return "Aggressor Side: No Aggressor (0)"
  end
  if value == 1 then
    return "Aggressor Side: Buy (1)"
  end
  if value == 2 then
    return "Aggressor Side: Sell (2)"
  end

  return "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
cme_globex_streamlined_sbe_v5_9.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.aggressor_side.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.aggressor_side.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Id: This value indicates the channel ID as defined in the XML configuration file.

cme_globex_streamlined_sbe_v5_9.appl_id = {}

-- Size: Appl Id
cme_globex_streamlined_sbe_v5_9.appl_id.size = 2

-- Parse: Appl Id
cme_globex_streamlined_sbe_v5_9.appl_id.parse = TvbRange.le_uint

-- Display: Appl Id
cme_globex_streamlined_sbe_v5_9.appl_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Appl Id: No Value"
  end

  return "Appl Id: "..value
end

-- Dissect: Appl Id
cme_globex_streamlined_sbe_v5_9.appl_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.appl_id.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.appl_id.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.appl_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.appl_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Batch Total Messages: Total number of messages contained within batch which is defined by match
-- event indicator (5799)

cme_globex_streamlined_sbe_v5_9.batch_total_messages = {}

-- Size: Batch Total Messages
cme_globex_streamlined_sbe_v5_9.batch_total_messages.size = 2

-- Parse: Batch Total Messages
cme_globex_streamlined_sbe_v5_9.batch_total_messages.parse = TvbRange.le_uint

-- Display: Batch Total Messages
cme_globex_streamlined_sbe_v5_9.batch_total_messages.display = function(value)
  return "Batch Total Messages: "..value
end

-- Dissect: Batch Total Messages
cme_globex_streamlined_sbe_v5_9.batch_total_messages.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.batch_total_messages.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.batch_total_messages.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.batch_total_messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.batch_total_messages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Batch Total Messages Optional: Total number of messages contained within batch which is defined
-- by match event indicator (5799)

cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional = {}

-- Size: Batch Total Messages Optional
cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size = 2

-- Parse: Batch Total Messages Optional
cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.parse = TvbRange.le_uint

-- Display: Batch Total Messages Optional
cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Batch Total Messages Optional: No Value"
  end

  return "Batch Total Messages Optional: "..value
end

-- Dissect: Batch Total Messages Optional
cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.batch_total_messages_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

cme_globex_streamlined_sbe_v5_9.block_length = {}

-- Size: Block Length
cme_globex_streamlined_sbe_v5_9.block_length.size = 2

-- Parse: Block Length
cme_globex_streamlined_sbe_v5_9.block_length.parse = TvbRange.le_uint

-- Display: Block Length
cme_globex_streamlined_sbe_v5_9.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
cme_globex_streamlined_sbe_v5_9.block_length.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.block_length.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.block_length.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Rate: Coupon Rate of the Swap.

cme_globex_streamlined_sbe_v5_9.coupon_rate = {}

-- Size: Coupon Rate
cme_globex_streamlined_sbe_v5_9.coupon_rate.size = 4

-- Parse: Coupon Rate
cme_globex_streamlined_sbe_v5_9.coupon_rate.parse = TvbRange.le_int

-- Display: Coupon Rate
cme_globex_streamlined_sbe_v5_9.coupon_rate.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Coupon Rate: No Value"
  end

  return "Coupon Rate: "..value
end

-- Translate: Coupon Rate
cme_globex_streamlined_sbe_v5_9.coupon_rate.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/10000
end

-- Dissect: Coupon Rate
cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.coupon_rate.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.coupon_rate.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.coupon_rate.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.coupon_rate.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.coupon_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Identifies the currency for the instrument traded.

cme_globex_streamlined_sbe_v5_9.currency = {}

-- Size: Currency
cme_globex_streamlined_sbe_v5_9.currency.size = 3

-- Display: Currency
cme_globex_streamlined_sbe_v5_9.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
cme_globex_streamlined_sbe_v5_9.currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.currency.size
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

  local display = cme_globex_streamlined_sbe_v5_9.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day: DD

cme_globex_streamlined_sbe_v5_9.day = {}

-- Size: Day
cme_globex_streamlined_sbe_v5_9.day.size = 1

-- Parse: Day
cme_globex_streamlined_sbe_v5_9.day.parse = TvbRange.uint

-- Display: Day
cme_globex_streamlined_sbe_v5_9.day.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Day: No Value"
  end

  return "Day: "..value
end

-- Dissect: Day
cme_globex_streamlined_sbe_v5_9.day.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.day.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.day.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoding Type

cme_globex_streamlined_sbe_v5_9.encoding_type = {}

-- Size: Encoding Type
cme_globex_streamlined_sbe_v5_9.encoding_type.size = 2

-- Parse: Encoding Type
cme_globex_streamlined_sbe_v5_9.encoding_type.parse = TvbRange.le_uint

-- Display: Encoding Type
cme_globex_streamlined_sbe_v5_9.encoding_type.display = function(value)
  if value == 51966 then
    return "Encoding Type: Cme Sbe Message (51966)"
  end

  return "Encoding Type: Unknown("..value..")"
end

-- Dissect: Encoding Type
cme_globex_streamlined_sbe_v5_9.encoding_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.encoding_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.encoding_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.encoding_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.encoding_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Eris Leg Ratio Qty: The ratio of quantity for this individual leg relative to the entire
-- multi-leg instrument.

cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty = {}

-- Size: Eris Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.size = 4

-- Parse: Eris Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.parse = TvbRange.le_int

-- Display: Eris Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Eris Leg Ratio Qty: No Value"
  end

  return "Eris Leg Ratio Qty: "..value
end

-- Dissect: Eris Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_ratio_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Time: Time of event. This is number of days since unix epoch

cme_globex_streamlined_sbe_v5_9.event_time = {}

-- Size: Event Time
cme_globex_streamlined_sbe_v5_9.event_time.size = 8

-- Parse: Event Time
cme_globex_streamlined_sbe_v5_9.event_time.parse = TvbRange.le_uint64

-- Display: Event Time
cme_globex_streamlined_sbe_v5_9.event_time.display = function(value)
  return "Event Time: "..value
end

-- Dissect: Event Time
cme_globex_streamlined_sbe_v5_9.event_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.event_time.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.event_time.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.event_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.event_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Time Optional: Time of event. This is number of days since unix epoch

cme_globex_streamlined_sbe_v5_9.event_time_optional = {}

-- Size: Event Time Optional
cme_globex_streamlined_sbe_v5_9.event_time_optional.size = 8

-- Parse: Event Time Optional
cme_globex_streamlined_sbe_v5_9.event_time_optional.parse = TvbRange.le_uint64

-- Display: Event Time Optional
cme_globex_streamlined_sbe_v5_9.event_time_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Event Time Optional: No Value"
  end

  return "Event Time Optional: "..value
end

-- Dissect: Event Time Optional
cme_globex_streamlined_sbe_v5_9.event_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.event_time_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.event_time_optional.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.event_time_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.event_time_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Type: Code to represent the type of event.

cme_globex_streamlined_sbe_v5_9.event_type = {}

-- Size: Event Type
cme_globex_streamlined_sbe_v5_9.event_type.size = 1

-- Parse: Event Type
cme_globex_streamlined_sbe_v5_9.event_type.parse = TvbRange.uint

-- Display: Event Type
cme_globex_streamlined_sbe_v5_9.event_type.display = function(value)
  return "Event Type: "..value
end

-- Dissect: Event Type
cme_globex_streamlined_sbe_v5_9.event_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.event_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.event_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.event_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Type Indices: Code to represent the type of event.

cme_globex_streamlined_sbe_v5_9.event_type_indices = {}

-- Size: Event Type Indices
cme_globex_streamlined_sbe_v5_9.event_type_indices.size = 1

-- Parse: Event Type Indices
cme_globex_streamlined_sbe_v5_9.event_type_indices.parse = TvbRange.uint

-- Display: Event Type Indices
cme_globex_streamlined_sbe_v5_9.event_type_indices.labels = {
  [5] = "Event Type Indices: Activation (5)",
  [6] = "Event Type Indices: Deletion (6)",
  [120] = "Event Type Indices: Modification (120)",
}

cme_globex_streamlined_sbe_v5_9.event_type_indices.display = function(value)
  return cme_globex_streamlined_sbe_v5_9.event_type_indices.labels[value] or "Event Type Indices: Unknown("..value..")"
end

-- Dissect: Event Type Indices
cme_globex_streamlined_sbe_v5_9.event_type_indices.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.event_type_indices.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.event_type_indices.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.event_type_indices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.event_type_indices, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Type Optional: Code to represent the type of event

cme_globex_streamlined_sbe_v5_9.event_type_optional = {}

-- Size: Event Type Optional
cme_globex_streamlined_sbe_v5_9.event_type_optional.size = 1

-- Parse: Event Type Optional
cme_globex_streamlined_sbe_v5_9.event_type_optional.parse = TvbRange.uint

-- Display: Event Type Optional
cme_globex_streamlined_sbe_v5_9.event_type_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Event Type Optional: No Value"
  end

  return "Event Type Optional: "..value
end

-- Dissect: Event Type Optional
cme_globex_streamlined_sbe_v5_9.event_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.event_type_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.event_type_optional.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.event_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.event_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exponent

cme_globex_streamlined_sbe_v5_9.exponent = {}

-- Size: Exponent
cme_globex_streamlined_sbe_v5_9.exponent.size = 1

-- Parse: Exponent
cme_globex_streamlined_sbe_v5_9.exponent.parse = TvbRange.int

-- Display: Exponent
cme_globex_streamlined_sbe_v5_9.exponent.display = function(value)
  return "Exponent: "..value
end

-- Dissect: Exponent
cme_globex_streamlined_sbe_v5_9.exponent.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.exponent.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.exponent.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exponent Optional: exponent

cme_globex_streamlined_sbe_v5_9.exponent_optional = {}

-- Size: Exponent Optional
cme_globex_streamlined_sbe_v5_9.exponent_optional.size = 1

-- Parse: Exponent Optional
cme_globex_streamlined_sbe_v5_9.exponent_optional.parse = TvbRange.int

-- Display: Exponent Optional
cme_globex_streamlined_sbe_v5_9.exponent_optional.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Exponent Optional: No Value"
  end

  return "Exponent Optional: "..value
end

-- Dissect: Exponent Optional
cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.exponent_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.exponent_optional.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.exponent_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.exponent_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fed Funds Date: The date that the for which the fed funds date was published

cme_globex_streamlined_sbe_v5_9.fed_funds_date = {}

-- Size: Fed Funds Date
cme_globex_streamlined_sbe_v5_9.fed_funds_date.size = 2

-- Parse: Fed Funds Date
cme_globex_streamlined_sbe_v5_9.fed_funds_date.parse = TvbRange.le_uint

-- Display: Fed Funds Date
cme_globex_streamlined_sbe_v5_9.fed_funds_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Fed Funds Date: No Value"
  end

  return string.format("Fed Funds Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Fed Funds Date
cme_globex_streamlined_sbe_v5_9.fed_funds_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.fed_funds_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.fed_funds_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.fed_funds_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.fed_funds_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Headline: The headline of a News message.

cme_globex_streamlined_sbe_v5_9.headline = {}

-- Size: Headline
cme_globex_streamlined_sbe_v5_9.headline.size = 50

-- Display: Headline
cme_globex_streamlined_sbe_v5_9.headline.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Headline: No Value"
  end

  return "Headline: "..value
end

-- Dissect: Headline
cme_globex_streamlined_sbe_v5_9.headline.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.headline.size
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

  local display = cme_globex_streamlined_sbe_v5_9.headline.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.headline, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Bt Int: Heartbeat interval (seconds)

cme_globex_streamlined_sbe_v5_9.heart_bt_int = {}

-- Size: Heart Bt Int
cme_globex_streamlined_sbe_v5_9.heart_bt_int.size = 1

-- Parse: Heart Bt Int
cme_globex_streamlined_sbe_v5_9.heart_bt_int.parse = TvbRange.int

-- Display: Heart Bt Int
cme_globex_streamlined_sbe_v5_9.heart_bt_int.display = function(value)
  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
cme_globex_streamlined_sbe_v5_9.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.heart_bt_int.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.heart_bt_int.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indices Open Close Settl Flag: Indicates whether the price is preliminary or previous day

cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag = {}

-- Size: Indices Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.size = 1

-- Parse: Indices Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.parse = TvbRange.int

-- Display: Indices Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Indices Open Close Settl Flag: No Value"
  end

  return "Indices Open Close Settl Flag: "..value
end

-- Dissect: Indices Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.indices_open_close_settl_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inst Attrib Type: Code to represent the type of instrument attribute.

cme_globex_streamlined_sbe_v5_9.inst_attrib_type = {}

-- Size: Inst Attrib Type
cme_globex_streamlined_sbe_v5_9.inst_attrib_type.size = 1

-- Parse: Inst Attrib Type
cme_globex_streamlined_sbe_v5_9.inst_attrib_type.parse = TvbRange.uint

-- Display: Inst Attrib Type
cme_globex_streamlined_sbe_v5_9.inst_attrib_type.display = function(value)
  return "Inst Attrib Type: "..value
end

-- Dissect: Inst Attrib Type
cme_globex_streamlined_sbe_v5_9.inst_attrib_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.inst_attrib_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.inst_attrib_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.inst_attrib_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inst Attrib Value: Attribute value appropriate to the InstrAttribType (871) field.

cme_globex_streamlined_sbe_v5_9.inst_attrib_value = {}

-- Size: Inst Attrib Value
cme_globex_streamlined_sbe_v5_9.inst_attrib_value.size = 100

-- Display: Inst Attrib Value
cme_globex_streamlined_sbe_v5_9.inst_attrib_value.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Inst Attrib Value: No Value"
  end

  return "Inst Attrib Value: "..value
end

-- Dissect: Inst Attrib Value
cme_globex_streamlined_sbe_v5_9.inst_attrib_value.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.inst_attrib_value.size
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

  local display = cme_globex_streamlined_sbe_v5_9.inst_attrib_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Benchmark Curve Name: Required for Floating Rate Leg. Floating rate reference.

cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name = {}

-- Size: Leg Benchmark Curve Name
cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name.size = 5

-- Display: Leg Benchmark Curve Name
cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Benchmark Curve Name: No Value"
  end

  return "Leg Benchmark Curve Name: "..value
end

-- Dissect: Leg Benchmark Curve Name
cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_benchmark_curve_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Credit Rating: Description of Float Rate.

cme_globex_streamlined_sbe_v5_9.leg_credit_rating = {}

-- Size: Leg Credit Rating
cme_globex_streamlined_sbe_v5_9.leg_credit_rating.size = 6

-- Display: Leg Credit Rating
cme_globex_streamlined_sbe_v5_9.leg_credit_rating.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Credit Rating: No Value"
  end

  return "Leg Credit Rating: "..value
end

-- Dissect: Leg Credit Rating
cme_globex_streamlined_sbe_v5_9.leg_credit_rating.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_credit_rating.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_credit_rating.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_credit_rating, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Currency: Currency associated with a particular Leg's quantity

cme_globex_streamlined_sbe_v5_9.leg_currency = {}

-- Size: Leg Currency
cme_globex_streamlined_sbe_v5_9.leg_currency.size = 3

-- Display: Leg Currency
cme_globex_streamlined_sbe_v5_9.leg_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Currency: No Value"
  end

  return "Leg Currency: "..value
end

-- Dissect: Leg Currency
cme_globex_streamlined_sbe_v5_9.leg_currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_currency.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Date Offset: Float reset date offset, specified when LegType = FLOAT.

cme_globex_streamlined_sbe_v5_9.leg_date_offset = {}

-- Size: Leg Date Offset
cme_globex_streamlined_sbe_v5_9.leg_date_offset.size = 1

-- Parse: Leg Date Offset
cme_globex_streamlined_sbe_v5_9.leg_date_offset.parse = TvbRange.int

-- Display: Leg Date Offset
cme_globex_streamlined_sbe_v5_9.leg_date_offset.display = function(value)
  -- Check if field has value
  if value == 127 then
    return "Leg Date Offset: No Value"
  end

  return "Leg Date Offset: "..value
end

-- Dissect: Leg Date Offset
cme_globex_streamlined_sbe_v5_9.leg_date_offset.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_date_offset.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.leg_date_offset.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.leg_date_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_date_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Id: Used to correlate leg instrument definitions with their executions.Cross referenced in
-- Tag 654

cme_globex_streamlined_sbe_v5_9.leg_id = {}

-- Size: Leg Id
cme_globex_streamlined_sbe_v5_9.leg_id.size = 17

-- Display: Leg Id
cme_globex_streamlined_sbe_v5_9.leg_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Id: No Value"
  end

  return "Leg Id: "..value
end

-- Dissect: Leg Id
cme_globex_streamlined_sbe_v5_9.leg_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Maturity Date: Multileg instrument's individual security's leg MaturityDate

cme_globex_streamlined_sbe_v5_9.leg_maturity_date = {}

-- Size: Leg Maturity Date
cme_globex_streamlined_sbe_v5_9.leg_maturity_date.size = 2

-- Parse: Leg Maturity Date
cme_globex_streamlined_sbe_v5_9.leg_maturity_date.parse = TvbRange.le_uint

-- Display: Leg Maturity Date
cme_globex_streamlined_sbe_v5_9.leg_maturity_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Leg Maturity Date: No Value"
  end

  return string.format("Leg Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Leg Maturity Date
cme_globex_streamlined_sbe_v5_9.leg_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_maturity_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.leg_maturity_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.leg_maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Pay Frequencey: Payment frequency of fixed and floating rates expresses as a period.

cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey = {}

-- Size: Leg Pay Frequencey
cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey.size = 3

-- Display: Leg Pay Frequencey
cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Pay Frequencey: No Value"
  end

  return "Leg Pay Frequencey: "..value
end

-- Dissect: Leg Pay Frequencey
cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_pay_frequencey, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Put Or Call: Multileg instrument's individual security's leg option put or call

cme_globex_streamlined_sbe_v5_9.leg_put_or_call = {}

-- Size: Leg Put Or Call
cme_globex_streamlined_sbe_v5_9.leg_put_or_call.size = 1

-- Parse: Leg Put Or Call
cme_globex_streamlined_sbe_v5_9.leg_put_or_call.parse = TvbRange.uint

-- Display: Leg Put Or Call
cme_globex_streamlined_sbe_v5_9.leg_put_or_call.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Leg Put Or Call: No Value"
  end

  return "Leg Put Or Call: "..value
end

-- Dissect: Leg Put Or Call
cme_globex_streamlined_sbe_v5_9.leg_put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_put_or_call.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.leg_put_or_call.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.leg_put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty: The ratio of quantity for this individual leg relative to the entire multileg
-- security

cme_globex_streamlined_sbe_v5_9.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.size = 2

-- Parse: Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Leg Ratio Qty: No Value"
  end

  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ref Id: Used to correlate leg instrument definitions with their executions. Cross referenced
-- to Tag 1788

cme_globex_streamlined_sbe_v5_9.leg_ref_id = {}

-- Size: Leg Ref Id
cme_globex_streamlined_sbe_v5_9.leg_ref_id.size = 17

-- Display: Leg Ref Id
cme_globex_streamlined_sbe_v5_9.leg_ref_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Ref Id: No Value"
  end

  return "Leg Ref Id: "..value
end

-- Dissect: Leg Ref Id
cme_globex_streamlined_sbe_v5_9.leg_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_ref_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_ref_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Alt Id: Multileg instrument's individual security's SecurityAltID.

cme_globex_streamlined_sbe_v5_9.leg_security_alt_id = {}

-- Size: Leg Security Alt Id
cme_globex_streamlined_sbe_v5_9.leg_security_alt_id.size = 26

-- Display: Leg Security Alt Id
cme_globex_streamlined_sbe_v5_9.leg_security_alt_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Security Alt Id: No Value"
  end

  return "Leg Security Alt Id: "..value
end

-- Dissect: Leg Security Alt Id
cme_globex_streamlined_sbe_v5_9.leg_security_alt_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_security_alt_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_security_alt_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_alt_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Alt Id Source: Multileg instrument's individual security's SecurityAltIDSource.

cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source = {}

-- Size: Leg Security Alt Id Source
cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.size = 1

-- Parse: Leg Security Alt Id Source
cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.parse = TvbRange.uint

-- Display: Leg Security Alt Id Source
cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Leg Security Alt Id Source: No Value"
  end

  return "Leg Security Alt Id Source: "..value
end

-- Dissect: Leg Security Alt Id Source
cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_alt_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Exchange: Multileg instrument's individual security's leg SecurityExchange

cme_globex_streamlined_sbe_v5_9.leg_security_exchange = {}

-- Size: Leg Security Exchange
cme_globex_streamlined_sbe_v5_9.leg_security_exchange.size = 4

-- Display: Leg Security Exchange
cme_globex_streamlined_sbe_v5_9.leg_security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Security Exchange: No Value"
  end

  return "Leg Security Exchange: "..value
end

-- Dissect: Leg Security Exchange
cme_globex_streamlined_sbe_v5_9.leg_security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_security_exchange.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_security_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Group: Leg equivalent of body tag 1151-SecurityGroup (i.e. leg 'product code')

cme_globex_streamlined_sbe_v5_9.leg_security_group = {}

-- Size: Leg Security Group
cme_globex_streamlined_sbe_v5_9.leg_security_group.size = 12

-- Display: Leg Security Group
cme_globex_streamlined_sbe_v5_9.leg_security_group.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Security Group: No Value"
  end

  return "Leg Security Group: "..value
end

-- Dissect: Leg Security Group
cme_globex_streamlined_sbe_v5_9.leg_security_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_security_group.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_security_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id: Multileg instrument's individual security's SecurityID.

cme_globex_streamlined_sbe_v5_9.leg_security_id = {}

-- Size: Leg Security Id
cme_globex_streamlined_sbe_v5_9.leg_security_id.size = 8

-- Parse: Leg Security Id
cme_globex_streamlined_sbe_v5_9.leg_security_id.parse = TvbRange.le_uint64

-- Display: Leg Security Id
cme_globex_streamlined_sbe_v5_9.leg_security_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Leg Security Id: No Value"
  end

  return "Leg Security Id: "..value
end

-- Dissect: Leg Security Id
cme_globex_streamlined_sbe_v5_9.leg_security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.leg_security_id.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.leg_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Type: Identifies the type of leg instrument

cme_globex_streamlined_sbe_v5_9.leg_security_type = {}

-- Size: Leg Security Type
cme_globex_streamlined_sbe_v5_9.leg_security_type.size = 9

-- Display: Leg Security Type
cme_globex_streamlined_sbe_v5_9.leg_security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Security Type: No Value"
  end

  return "Leg Security Type: "..value
end

-- Dissect: Leg Security Type
cme_globex_streamlined_sbe_v5_9.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_security_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- leg Security Type 4: Identifies the type of instrument.

cme_globex_streamlined_sbe_v5_9.leg_security_type_4 = {}

-- Size: leg Security Type 4
cme_globex_streamlined_sbe_v5_9.leg_security_type_4.size = 8

-- Display: leg Security Type 4
cme_globex_streamlined_sbe_v5_9.leg_security_type_4.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "leg Security Type 4: No Value"
  end

  return "leg Security Type 4: "..value
end

-- Dissect: leg Security Type 4
cme_globex_streamlined_sbe_v5_9.leg_security_type_4.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_security_type_4.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_security_type_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_security_type_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: The side of this individual leg (multileg security)

cme_globex_streamlined_sbe_v5_9.leg_side = {}

-- Size: Leg Side
cme_globex_streamlined_sbe_v5_9.leg_side.size = 1

-- Parse: Leg Side
cme_globex_streamlined_sbe_v5_9.leg_side.parse = TvbRange.uint

-- Display: Leg Side
cme_globex_streamlined_sbe_v5_9.leg_side.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Leg Side: No Value"
  end

  return "Leg Side: "..value
end

-- Dissect: Leg Side
cme_globex_streamlined_sbe_v5_9.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_side.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.leg_side.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Strike Price: Multileg instrument's individual security's StrikePrice

cme_globex_streamlined_sbe_v5_9.leg_strike_price = {}

-- Size: Leg Strike Price
cme_globex_streamlined_sbe_v5_9.leg_strike_price.size = 8

-- Parse: Leg Strike Price
cme_globex_streamlined_sbe_v5_9.leg_strike_price.parse = TvbRange.le_int64

-- Display: Leg Strike Price
cme_globex_streamlined_sbe_v5_9.leg_strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Leg Strike Price: No Value"
  end

  return "Leg Strike Price: "..value
end

-- Translate: Leg Strike Price
cme_globex_streamlined_sbe_v5_9.leg_strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Leg Strike Price
cme_globex_streamlined_sbe_v5_9.leg_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_strike_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.leg_strike_price.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.leg_strike_price.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.leg_strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol: This tag contains the instrument group of the requested security definition. Must be
-- present when tag 555-NoLegs is present. Also must be first tag in repeating group. Multileg
-- instrument's individual security's Symbol.

cme_globex_streamlined_sbe_v5_9.leg_symbol = {}

-- Size: Leg Symbol
cme_globex_streamlined_sbe_v5_9.leg_symbol.size = 50

-- Display: Leg Symbol
cme_globex_streamlined_sbe_v5_9.leg_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Symbol: No Value"
  end

  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cme_globex_streamlined_sbe_v5_9.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_symbol.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Unit Of Measure: Multileg instrument's individual security's leg UnitOfMeasure

cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure = {}

-- Size: Leg Unit Of Measure
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.size = 5

-- Display: Leg Unit Of Measure
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Unit Of Measure: No Value"
  end

  return "Leg Unit Of Measure: "..value
end

-- Dissect: Leg Unit Of Measure
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Unit Of Measure Currency: Indicates the currency of the unit of measure. Conditionally
-- required when LegUnitOfMeasure(999) = Ccy

cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency = {}

-- Size: Leg Unit Of Measure Currency
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.size = 3

-- Display: Leg Unit Of Measure Currency
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Unit Of Measure Currency: No Value"
  end

  return "Leg Unit Of Measure Currency: "..value
end

-- Dissect: Leg Unit Of Measure Currency
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.size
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

  local display = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Unit Of Measure Qty: Multileg instrument's individual security's leg UnitOfMeasureQty

cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty = {}

-- Size: Leg Unit Of Measure Qty
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.size = 8

-- Parse: Leg Unit Of Measure Qty
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.parse = TvbRange.le_int64

-- Display: Leg Unit Of Measure Qty
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Leg Unit Of Measure Qty: No Value"
  end

  return "Leg Unit Of Measure Qty: "..value
end

-- Translate: Leg Unit Of Measure Qty
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Leg Unit Of Measure Qty
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mantissa

cme_globex_streamlined_sbe_v5_9.mantissa = {}

-- Size: Mantissa
cme_globex_streamlined_sbe_v5_9.mantissa.size = 8

-- Parse: Mantissa
cme_globex_streamlined_sbe_v5_9.mantissa.parse = TvbRange.le_int64

-- Display: Mantissa
cme_globex_streamlined_sbe_v5_9.mantissa.display = function(value)
  -- Check if field has value
  if value == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Mantissa: No Value"
  end

  return "Mantissa: "..value
end

-- Dissect: Mantissa
cme_globex_streamlined_sbe_v5_9.mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.mantissa.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.mantissa.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mantissa 32: mantissa

cme_globex_streamlined_sbe_v5_9.mantissa_32 = {}

-- Size: Mantissa 32
cme_globex_streamlined_sbe_v5_9.mantissa_32.size = 4

-- Parse: Mantissa 32
cme_globex_streamlined_sbe_v5_9.mantissa_32.parse = TvbRange.le_int

-- Display: Mantissa 32
cme_globex_streamlined_sbe_v5_9.mantissa_32.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Mantissa 32: No Value"
  end

  return "Mantissa 32: "..value
end

-- Dissect: Mantissa 32
cme_globex_streamlined_sbe_v5_9.mantissa_32.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.mantissa_32.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.mantissa_32.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.mantissa_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.mantissa_32, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Depth: Indicated the level on the book traded.

cme_globex_streamlined_sbe_v5_9.market_depth = {}

-- Size: Market Depth
cme_globex_streamlined_sbe_v5_9.market_depth.size = 1

-- Parse: Market Depth
cme_globex_streamlined_sbe_v5_9.market_depth.parse = TvbRange.uint

-- Display: Market Depth
cme_globex_streamlined_sbe_v5_9.market_depth.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Market Depth: No Value"
  end

  return "Market Depth: "..value
end

-- Dissect: Market Depth
cme_globex_streamlined_sbe_v5_9.market_depth.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.market_depth.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.market_depth.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.market_depth.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.market_depth, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Sector: Identifies the market in which a product trades. For e.g. CDS, Dairy

cme_globex_streamlined_sbe_v5_9.market_sector = {}

-- Size: Market Sector
cme_globex_streamlined_sbe_v5_9.market_sector.size = 26

-- Display: Market Sector
cme_globex_streamlined_sbe_v5_9.market_sector.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Sector: No Value"
  end

  return "Market Sector: "..value
end

-- Dissect: Market Sector
cme_globex_streamlined_sbe_v5_9.market_sector.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.market_sector.size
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

  local display = cme_globex_streamlined_sbe_v5_9.market_sector.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.market_sector, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date: Maturity date of instrument

cme_globex_streamlined_sbe_v5_9.maturity_date = {}

-- Size: Maturity Date
cme_globex_streamlined_sbe_v5_9.maturity_date.size = 2

-- Parse: Maturity Date
cme_globex_streamlined_sbe_v5_9.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
cme_globex_streamlined_sbe_v5_9.maturity_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Maturity Date: No Value"
  end

  return string.format("Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Maturity Date
cme_globex_streamlined_sbe_v5_9.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.maturity_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.maturity_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Code: List of conditions describing a index value

cme_globex_streamlined_sbe_v5_9.md_entry_code = {}

-- Size: Md Entry Code
cme_globex_streamlined_sbe_v5_9.md_entry_code.size = 1

-- Parse: Md Entry Code
cme_globex_streamlined_sbe_v5_9.md_entry_code.parse = TvbRange.uint

-- Display: Md Entry Code
cme_globex_streamlined_sbe_v5_9.md_entry_code.display = function(value)
  if value == 255 then
    return "Md Entry Code: No Value"
  end
  if value == 1 then
    return "Md Entry Code: Indicative (1)"
  end
  if value == 2 then
    return "Md Entry Code: Pre Market (2)"
  end
  if value == 3 then
    return "Md Entry Code: Preliminary Close (3)"
  end
  if value == 4 then
    return "Md Entry Code: Session Close (4)"
  end
  if value == 5 then
    return "Md Entry Code: Close (5)"
  end

  return "Md Entry Code: Unknown("..value..")"
end

-- Dissect: Md Entry Code
cme_globex_streamlined_sbe_v5_9.md_entry_code.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_code.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.md_entry_code.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.md_entry_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Date: Indicates Market Data Entry Date

cme_globex_streamlined_sbe_v5_9.md_entry_date = {}

-- Size: Md Entry Date
cme_globex_streamlined_sbe_v5_9.md_entry_date.size = 4

-- Parse: Md Entry Date
cme_globex_streamlined_sbe_v5_9.md_entry_date.parse = TvbRange.le_int

-- Display: Md Entry Date
cme_globex_streamlined_sbe_v5_9.md_entry_date.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Md Entry Date: No Value"
  end

  return "Md Entry Date: "..value
end

-- Dissect: Md Entry Date
cme_globex_streamlined_sbe_v5_9.md_entry_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.md_entry_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.md_entry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Id: Market data entry identifier to map multiple prices of a single trade

cme_globex_streamlined_sbe_v5_9.md_entry_id = {}

-- Size: Md Entry Id
cme_globex_streamlined_sbe_v5_9.md_entry_id.size = 26

-- Display: Md Entry Id
cme_globex_streamlined_sbe_v5_9.md_entry_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Md Entry Id: No Value"
  end

  return "Md Entry Id: "..value
end

-- Dissect: Md Entry Id
cme_globex_streamlined_sbe_v5_9.md_entry_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.md_entry_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Position No: Position in the book.

cme_globex_streamlined_sbe_v5_9.md_entry_position_no = {}

-- Size: Md Entry Position No
cme_globex_streamlined_sbe_v5_9.md_entry_position_no.size = 4

-- Parse: Md Entry Position No
cme_globex_streamlined_sbe_v5_9.md_entry_position_no.parse = TvbRange.le_int

-- Display: Md Entry Position No
cme_globex_streamlined_sbe_v5_9.md_entry_position_no.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Md Entry Position No: No Value"
  end

  return "Md Entry Position No: "..value
end

-- Dissect: Md Entry Position No
cme_globex_streamlined_sbe_v5_9.md_entry_position_no.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_position_no.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.md_entry_position_no.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.md_entry_position_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_position_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px: Price of the Market Data Entry

cme_globex_streamlined_sbe_v5_9.md_entry_px = {}

-- Size: Md Entry Px
cme_globex_streamlined_sbe_v5_9.md_entry_px.size = 8

-- Parse: Md Entry Px
cme_globex_streamlined_sbe_v5_9.md_entry_px.parse = TvbRange.le_int64

-- Display: Md Entry Px
cme_globex_streamlined_sbe_v5_9.md_entry_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Px: No Value"
  end

  return "Md Entry Px: "..value
end

-- Translate: Md Entry Px
cme_globex_streamlined_sbe_v5_9.md_entry_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Md Entry Px
cme_globex_streamlined_sbe_v5_9.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_px.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.md_entry_px.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.md_entry_px.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.md_entry_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px Optional: Price of the Market Data Entry

cme_globex_streamlined_sbe_v5_9.md_entry_px_optional = {}

-- Size: Md Entry Px Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.size = 8

-- Parse: Md Entry Px Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.parse = TvbRange.le_int64

-- Display: Md Entry Px Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Px Optional: No Value"
  end

  return "Md Entry Px Optional: "..value
end

-- Translate: Md Entry Px Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Md Entry Px Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size Optional: Quantity or volume represented by the Market Data Entry

cme_globex_streamlined_sbe_v5_9.md_entry_size_optional = {}

-- Size: Md Entry Size Optional
cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.size = 8

-- Parse: Md Entry Size Optional
cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.parse = TvbRange.le_uint64

-- Display: Md Entry Size Optional
cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Md Entry Size Optional: No Value"
  end

  return "Md Entry Size Optional: "..value
end

-- Dissect: Md Entry Size Optional
cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_size_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Time: Indicates Market Data Entry Timestamp

cme_globex_streamlined_sbe_v5_9.md_entry_time = {}

-- Size: Md Entry Time
cme_globex_streamlined_sbe_v5_9.md_entry_time.size = 4

-- Parse: Md Entry Time
cme_globex_streamlined_sbe_v5_9.md_entry_time.parse = TvbRange.le_int

-- Display: Md Entry Time
cme_globex_streamlined_sbe_v5_9.md_entry_time.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Md Entry Time: No Value"
  end

  return "Md Entry Time: "..value
end

-- Dissect: Md Entry Time
cme_globex_streamlined_sbe_v5_9.md_entry_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_time.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.md_entry_time.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.md_entry_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type: Indicates the type of Market Data entry

cme_globex_streamlined_sbe_v5_9.md_entry_type = {}

-- Size: Md Entry Type
cme_globex_streamlined_sbe_v5_9.md_entry_type.size = 1

-- Display: Md Entry Type
cme_globex_streamlined_sbe_v5_9.md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type: No Value"
  end

  return "Md Entry Type: "..value
end

-- Dissect: Md Entry Type
cme_globex_streamlined_sbe_v5_9.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type Indices: Indicates Market Data Entry Type

cme_globex_streamlined_sbe_v5_9.md_entry_type_indices = {}

-- Size: Md Entry Type Indices
cme_globex_streamlined_sbe_v5_9.md_entry_type_indices.size = 1

-- Display: Md Entry Type Indices
cme_globex_streamlined_sbe_v5_9.md_entry_type_indices.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type Indices: No Value"
  end

  if value == "0" then
    return "Md Entry Type Indices: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type Indices: Offer (1)"
  end
  if value == "2" then
    return "Md Entry Type Indices: Trade (2)"
  end
  if value == "3" then
    return "Md Entry Type Indices: Index Value (3)"
  end
  if value == "4" then
    return "Md Entry Type Indices: Opening Value (4)"
  end
  if value == "5" then
    return "Md Entry Type Indices: Closing Price (5)"
  end
  if value == "6" then
    return "Md Entry Type Indices: Settlement Price (6)"
  end
  if value == "7" then
    return "Md Entry Type Indices: Session High Price (7)"
  end
  if value == "8" then
    return "Md Entry Type Indices: Session Low Price (8)"
  end
  if value == "e" then
    return "Md Entry Type Indices: Trade Volume (e)"
  end

  return "Md Entry Type Indices: Unknown("..value..")"
end

-- Dissect: Md Entry Type Indices
cme_globex_streamlined_sbe_v5_9.md_entry_type_indices.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_entry_type_indices.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.md_entry_type_indices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_type_indices, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Feed Type: Describes a class of service for a given data feed.

cme_globex_streamlined_sbe_v5_9.md_feed_type = {}

-- Size: Md Feed Type
cme_globex_streamlined_sbe_v5_9.md_feed_type.size = 2

-- Display: Md Feed Type
cme_globex_streamlined_sbe_v5_9.md_feed_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Md Feed Type: No Value"
  end

  return "Md Feed Type: "..value
end

-- Dissect: Md Feed Type
cme_globex_streamlined_sbe_v5_9.md_feed_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_feed_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.md_feed_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_feed_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Feed Type 3: Describes a class of service for a given data feed. This value will always be EBX
-- for Eris

cme_globex_streamlined_sbe_v5_9.md_feed_type_3 = {}

-- Size: Md Feed Type 3
cme_globex_streamlined_sbe_v5_9.md_feed_type_3.size = 3

-- Display: Md Feed Type 3
cme_globex_streamlined_sbe_v5_9.md_feed_type_3.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Md Feed Type 3: No Value"
  end

  return "Md Feed Type 3: "..value
end

-- Dissect: Md Feed Type 3
cme_globex_streamlined_sbe_v5_9.md_feed_type_3.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_feed_type_3.size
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

  local display = cme_globex_streamlined_sbe_v5_9.md_feed_type_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_feed_type_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Quote Type: Identifies the type of quote. 0=Indicative, 1=Tradeable

cme_globex_streamlined_sbe_v5_9.md_quote_type = {}

-- Size: Md Quote Type
cme_globex_streamlined_sbe_v5_9.md_quote_type.size = 1

-- Parse: Md Quote Type
cme_globex_streamlined_sbe_v5_9.md_quote_type.parse = TvbRange.uint

-- Display: Md Quote Type
cme_globex_streamlined_sbe_v5_9.md_quote_type.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Md Quote Type: No Value"
  end

  return "Md Quote Type: "..value
end

-- Dissect: Md Quote Type
cme_globex_streamlined_sbe_v5_9.md_quote_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_quote_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.md_quote_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.md_quote_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_quote_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action: Market Data update Action

cme_globex_streamlined_sbe_v5_9.md_update_action = {}

-- Size: Md Update Action
cme_globex_streamlined_sbe_v5_9.md_update_action.size = 1

-- Parse: Md Update Action
cme_globex_streamlined_sbe_v5_9.md_update_action.parse = TvbRange.uint

-- Display: Md Update Action
cme_globex_streamlined_sbe_v5_9.md_update_action.labels = {
  [0] = "Md Update Action: New (0)",
  [1] = "Md Update Action: Change (1)",
  [2] = "Md Update Action: Delete (2)",
  [3] = "Md Update Action: Delete Thru (3)",
  [4] = "Md Update Action: Delete From (4)",
  [5] = "Md Update Action: Overlay (5)",
}

cme_globex_streamlined_sbe_v5_9.md_update_action.display = function(value)
  return cme_globex_streamlined_sbe_v5_9.md_update_action.labels[value] or "Md Update Action: Unknown("..value..")"
end

-- Dissect: Md Update Action
cme_globex_streamlined_sbe_v5_9.md_update_action.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_update_action.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.md_update_action.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.md_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action Char: Indicates the type of Market Data update action

cme_globex_streamlined_sbe_v5_9.md_update_action_char = {}

-- Size: Md Update Action Char
cme_globex_streamlined_sbe_v5_9.md_update_action_char.size = 1

-- Display: Md Update Action Char
cme_globex_streamlined_sbe_v5_9.md_update_action_char.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Update Action Char: No Value"
  end

  return "Md Update Action Char: "..value
end

-- Dissect: Md Update Action Char
cme_globex_streamlined_sbe_v5_9.md_update_action_char.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.md_update_action_char.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.md_update_action_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_update_action_char, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Sequence Number: Packet Sequence Number

cme_globex_streamlined_sbe_v5_9.message_sequence_number = {}

-- Size: Message Sequence Number
cme_globex_streamlined_sbe_v5_9.message_sequence_number.size = 4

-- Parse: Message Sequence Number
cme_globex_streamlined_sbe_v5_9.message_sequence_number.parse = TvbRange.le_uint

-- Display: Message Sequence Number
cme_globex_streamlined_sbe_v5_9.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
cme_globex_streamlined_sbe_v5_9.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.message_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.message_sequence_number.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size

cme_globex_streamlined_sbe_v5_9.message_size = {}

-- Size: Message Size
cme_globex_streamlined_sbe_v5_9.message_size.size = 2

-- Parse: Message Size
cme_globex_streamlined_sbe_v5_9.message_size.parse = TvbRange.le_uint

-- Display: Message Size
cme_globex_streamlined_sbe_v5_9.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
cme_globex_streamlined_sbe_v5_9.message_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.message_size.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.message_size.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month: MM

cme_globex_streamlined_sbe_v5_9.month = {}

-- Size: Month
cme_globex_streamlined_sbe_v5_9.month.size = 1

-- Parse: Month
cme_globex_streamlined_sbe_v5_9.month.parse = TvbRange.uint

-- Display: Month
cme_globex_streamlined_sbe_v5_9.month.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Month: No Value"
  end

  return "Month: "..value
end

-- Dissect: Month
cme_globex_streamlined_sbe_v5_9.month.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.month.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.month.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Fixed Payment Date: The date the next fixed payment will be made

cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date = {}

-- Size: Next Fixed Payment Date
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.size = 2

-- Parse: Next Fixed Payment Date
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.parse = TvbRange.le_uint

-- Display: Next Fixed Payment Date
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Next Fixed Payment Date: No Value"
  end

  return string.format("Next Fixed Payment Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Next Fixed Payment Date
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.next_fixed_payment_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Floating Payment Date: The date the next floating payment will be made

cme_globex_streamlined_sbe_v5_9.next_floating_payment_date = {}

-- Size: Next Floating Payment Date
cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.size = 2

-- Parse: Next Floating Payment Date
cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.parse = TvbRange.le_uint

-- Display: Next Floating Payment Date
cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Next Floating Payment Date: No Value"
  end

  return string.format("Next Floating Payment Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Next Floating Payment Date
cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.next_floating_payment_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal: This is the notional value used to calculate NPV and Fixed and Floating Payment amounts

cme_globex_streamlined_sbe_v5_9.nominal = {}

-- Size: Nominal
cme_globex_streamlined_sbe_v5_9.nominal.size = 8

-- Parse: Nominal
cme_globex_streamlined_sbe_v5_9.nominal.parse = TvbRange.le_uint64

-- Display: Nominal
cme_globex_streamlined_sbe_v5_9.nominal.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Nominal: No Value"
  end

  return "Nominal: "..value
end

-- Dissect: Nominal
cme_globex_streamlined_sbe_v5_9.nominal.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.nominal.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.nominal.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.nominal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.nominal, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Percentage Outstanding: Indicates the notional percentage of the deal that is still
-- outstanding based on the remaining components of the index

cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding = {}

-- Size: Notional Percentage Outstanding
cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.size = 4

-- Parse: Notional Percentage Outstanding
cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.parse = TvbRange.le_int

-- Display: Notional Percentage Outstanding
cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Notional Percentage Outstanding: No Value"
  end

  return "Notional Percentage Outstanding: "..value
end

-- Translate: Notional Percentage Outstanding
cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/10000
end

-- Dissect: Notional Percentage Outstanding
cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.notional_percentage_outstanding, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

cme_globex_streamlined_sbe_v5_9.num_in_group = {}

-- Size: Num In Group
cme_globex_streamlined_sbe_v5_9.num_in_group.size = 2

-- Parse: Num In Group
cme_globex_streamlined_sbe_v5_9.num_in_group.parse = TvbRange.le_uint

-- Display: Num In Group
cme_globex_streamlined_sbe_v5_9.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
cme_globex_streamlined_sbe_v5_9.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.num_in_group.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.num_in_group.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group 8

cme_globex_streamlined_sbe_v5_9.num_in_group_8 = {}

-- Size: Num In Group 8
cme_globex_streamlined_sbe_v5_9.num_in_group_8.size = 1

-- Parse: Num In Group 8
cme_globex_streamlined_sbe_v5_9.num_in_group_8.parse = TvbRange.uint

-- Display: Num In Group 8
cme_globex_streamlined_sbe_v5_9.num_in_group_8.display = function(value)
  return "Num In Group 8: "..value
end

-- Dissect: Num In Group 8
cme_globex_streamlined_sbe_v5_9.num_in_group_8.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.num_in_group_8.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.num_in_group_8.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.num_in_group_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.num_in_group_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Orders: The total number of real orders per instrument that participated in a match
-- step within a match event

cme_globex_streamlined_sbe_v5_9.number_of_orders = {}

-- Size: Number Of Orders
cme_globex_streamlined_sbe_v5_9.number_of_orders.size = 4

-- Parse: Number Of Orders
cme_globex_streamlined_sbe_v5_9.number_of_orders.parse = TvbRange.le_int

-- Display: Number Of Orders
cme_globex_streamlined_sbe_v5_9.number_of_orders.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Number Of Orders: No Value"
  end

  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
cme_globex_streamlined_sbe_v5_9.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.number_of_orders.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.number_of_orders.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Settl Flag: Flag that identifies a market data entry

cme_globex_streamlined_sbe_v5_9.open_close_settl_flag = {}

-- Size: Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.size = 1

-- Parse: Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.parse = TvbRange.uint

-- Display: Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Open Close Settl Flag: No Value"
  end

  return "Open Close Settl Flag: "..value
end

-- Dissect: Open Close Settl Flag
cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.open_close_settl_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty: Quantity Requested

cme_globex_streamlined_sbe_v5_9.order_qty = {}

-- Size: Order Qty
cme_globex_streamlined_sbe_v5_9.order_qty.size = 8

-- Parse: Order Qty
cme_globex_streamlined_sbe_v5_9.order_qty.parse = TvbRange.le_uint64

-- Display: Order Qty
cme_globex_streamlined_sbe_v5_9.order_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Qty: No Value"
  end

  return "Order Qty: "..value
end

-- Dissect: Order Qty
cme_globex_streamlined_sbe_v5_9.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.order_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.order_qty.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Time: Time of message origination expressed as number of nanoseconds since unix epoch

cme_globex_streamlined_sbe_v5_9.orig_time = {}

-- Size: Orig Time
cme_globex_streamlined_sbe_v5_9.orig_time.size = 8

-- Parse: Orig Time
cme_globex_streamlined_sbe_v5_9.orig_time.parse = TvbRange.le_uint64

-- Dissect: Orig Time
cme_globex_streamlined_sbe_v5_9.orig_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.orig_time.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.orig_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_streamlined_sbe_v5_9.fields.orig_time
  if cme_globex_streamlined_sbe_v5_9.timestamp_format == 3 then field = omi_cme_globex_streamlined_sbe_v5_9.fields.orig_time_utc end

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

-- ***********************************************************************
-- Packet Sequence Number

cme_globex_streamlined_sbe_v5_9.packet_sequence_number = {}

-- Size: Packet Sequence Number
cme_globex_streamlined_sbe_v5_9.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
cme_globex_streamlined_sbe_v5_9.packet_sequence_number.parse = TvbRange.le_uint

-- Display: Packet Sequence Number
cme_globex_streamlined_sbe_v5_9.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
cme_globex_streamlined_sbe_v5_9.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.packet_sequence_number.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id: Party identifier/code

cme_globex_streamlined_sbe_v5_9.party_id = {}

-- Size: Party Id
cme_globex_streamlined_sbe_v5_9.party_id.size = 50

-- Display: Party Id
cme_globex_streamlined_sbe_v5_9.party_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id: No Value"
  end

  return "Party Id: "..value
end

-- Dissect: Party Id
cme_globex_streamlined_sbe_v5_9.party_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.party_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.party_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.party_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Role: Identifies the type or role of the PartyID specified

cme_globex_streamlined_sbe_v5_9.party_role = {}

-- Size: Party Role
cme_globex_streamlined_sbe_v5_9.party_role.size = 2

-- Display: Party Role
cme_globex_streamlined_sbe_v5_9.party_role.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Role: No Value"
  end

  return "Party Role: "..value
end

-- Dissect: Party Role
cme_globex_streamlined_sbe_v5_9.party_role.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.party_role.size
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

  local display = cme_globex_streamlined_sbe_v5_9.party_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.party_role, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Fixing Date: Issue date for one leg of a multi-issue trade. It is the previous fixing
-- date on the float leg.

cme_globex_streamlined_sbe_v5_9.previous_fixing_date = {}

-- Size: Previous Fixing Date
cme_globex_streamlined_sbe_v5_9.previous_fixing_date.size = 2

-- Parse: Previous Fixing Date
cme_globex_streamlined_sbe_v5_9.previous_fixing_date.parse = TvbRange.le_uint

-- Display: Previous Fixing Date
cme_globex_streamlined_sbe_v5_9.previous_fixing_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Previous Fixing Date: No Value"
  end

  return string.format("Previous Fixing Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Previous Fixing Date
cme_globex_streamlined_sbe_v5_9.previous_fixing_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.previous_fixing_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.previous_fixing_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.previous_fixing_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.previous_fixing_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type: Valid price types for intraday trade

cme_globex_streamlined_sbe_v5_9.price_type = {}

-- Size: Price Type
cme_globex_streamlined_sbe_v5_9.price_type.size = 2

-- Parse: Price Type
cme_globex_streamlined_sbe_v5_9.price_type.parse = TvbRange.le_uint

-- Display: Price Type
cme_globex_streamlined_sbe_v5_9.price_type.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Price Type: No Value"
  end

  return "Price Type: "..value
end

-- Dissect: Price Type
cme_globex_streamlined_sbe_v5_9.price_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.price_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.price_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product: Indicates the type of product the instrument is associated with in the message

cme_globex_streamlined_sbe_v5_9.product = {}

-- Size: Product
cme_globex_streamlined_sbe_v5_9.product.size = 1

-- Parse: Product
cme_globex_streamlined_sbe_v5_9.product.parse = TvbRange.int

-- Display: Product
cme_globex_streamlined_sbe_v5_9.product.display = function(value)
  return "Product: "..value
end

-- Dissect: Product
cme_globex_streamlined_sbe_v5_9.product.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.product.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.product.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Complex: Identifies an entire suite of products for a given market.

cme_globex_streamlined_sbe_v5_9.product_complex = {}

-- Size: Product Complex
cme_globex_streamlined_sbe_v5_9.product_complex.size = 26

-- Display: Product Complex
cme_globex_streamlined_sbe_v5_9.product_complex.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Product Complex: No Value"
  end

  return "Product Complex: "..value
end

-- Dissect: Product Complex
cme_globex_streamlined_sbe_v5_9.product_complex.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.product_complex.size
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

  local display = cme_globex_streamlined_sbe_v5_9.product_complex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.product_complex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Optional: Identifies the type of product.

cme_globex_streamlined_sbe_v5_9.product_optional = {}

-- Size: Product Optional
cme_globex_streamlined_sbe_v5_9.product_optional.size = 1

-- Parse: Product Optional
cme_globex_streamlined_sbe_v5_9.product_optional.parse = TvbRange.uint

-- Display: Product Optional
cme_globex_streamlined_sbe_v5_9.product_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Product Optional: No Value"
  end

  return "Product Optional: "..value
end

-- Dissect: Product Optional
cme_globex_streamlined_sbe_v5_9.product_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.product_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.product_optional.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.product_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.product_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: Indicates whether an option instrument is a put or call

cme_globex_streamlined_sbe_v5_9.put_or_call = {}

-- Size: Put Or Call
cme_globex_streamlined_sbe_v5_9.put_or_call.size = 1

-- Parse: Put Or Call
cme_globex_streamlined_sbe_v5_9.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
cme_globex_streamlined_sbe_v5_9.put_or_call.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Put Or Call: No Value"
  end

  return "Put Or Call: "..value
end

-- Dissect: Put Or Call
cme_globex_streamlined_sbe_v5_9.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.put_or_call.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.put_or_call.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: Condition describing a quote

cme_globex_streamlined_sbe_v5_9.quote_condition = {}

-- Size: Quote Condition
cme_globex_streamlined_sbe_v5_9.quote_condition.size = 1

-- Display: Quote Condition
cme_globex_streamlined_sbe_v5_9.quote_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Condition: No Value"
  end

  return "Quote Condition: "..value
end

-- Dissect: Quote Condition
cme_globex_streamlined_sbe_v5_9.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Req Id: Quote request ID defined by the exchange.

cme_globex_streamlined_sbe_v5_9.quote_req_id = {}

-- Size: Quote Req Id
cme_globex_streamlined_sbe_v5_9.quote_req_id.size = 26

-- Display: Quote Req Id
cme_globex_streamlined_sbe_v5_9.quote_req_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Req Id: No Value"
  end

  return "Quote Req Id: "..value
end

-- Dissect: Quote Req Id
cme_globex_streamlined_sbe_v5_9.quote_req_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.quote_req_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.quote_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.quote_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Type: Type of quote requested. A tradable quote can trade against other orders and quotes
-- upon acceptance.

cme_globex_streamlined_sbe_v5_9.quote_type = {}

-- Size: Quote Type
cme_globex_streamlined_sbe_v5_9.quote_type.size = 1

-- Parse: Quote Type
cme_globex_streamlined_sbe_v5_9.quote_type.parse = TvbRange.uint

-- Display: Quote Type
cme_globex_streamlined_sbe_v5_9.quote_type.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Quote Type: No Value"
  end

  return "Quote Type: "..value
end

-- Dissect: Quote Type
cme_globex_streamlined_sbe_v5_9.quote_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.quote_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.quote_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.quote_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.quote_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rate Descriptor: Rate Descriptor.

cme_globex_streamlined_sbe_v5_9.rate_descriptor = {}

-- Size: Rate Descriptor
cme_globex_streamlined_sbe_v5_9.rate_descriptor.size = 8

-- Display: Rate Descriptor
cme_globex_streamlined_sbe_v5_9.rate_descriptor.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rate Descriptor: No Value"
  end

  return "Rate Descriptor: "..value
end

-- Dissect: Rate Descriptor
cme_globex_streamlined_sbe_v5_9.rate_descriptor.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.rate_descriptor.size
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

  local display = cme_globex_streamlined_sbe_v5_9.rate_descriptor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.rate_descriptor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rate Type: Rate type for the swap and spread.

cme_globex_streamlined_sbe_v5_9.rate_type = {}

-- Size: Rate Type
cme_globex_streamlined_sbe_v5_9.rate_type.size = 2

-- Display: Rate Type
cme_globex_streamlined_sbe_v5_9.rate_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rate Type: No Value"
  end

  return "Rate Type: "..value
end

-- Dissect: Rate Type
cme_globex_streamlined_sbe_v5_9.rate_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.rate_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.rate_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.rate_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Id 100: For future use

cme_globex_streamlined_sbe_v5_9.reference_id_100 = {}

-- Size: Reference Id 100
cme_globex_streamlined_sbe_v5_9.reference_id_100.size = 100

-- Display: Reference Id 100
cme_globex_streamlined_sbe_v5_9.reference_id_100.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reference Id 100: No Value"
  end

  return "Reference Id 100: "..value
end

-- Dissect: Reference Id 100
cme_globex_streamlined_sbe_v5_9.reference_id_100.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.reference_id_100.size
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

  local display = cme_globex_streamlined_sbe_v5_9.reference_id_100.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.reference_id_100, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Id 50: For future use

cme_globex_streamlined_sbe_v5_9.reference_id_50 = {}

-- Size: Reference Id 50
cme_globex_streamlined_sbe_v5_9.reference_id_50.size = 50

-- Display: Reference Id 50
cme_globex_streamlined_sbe_v5_9.reference_id_50.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reference Id 50: No Value"
  end

  return "Reference Id 50: "..value
end

-- Dissect: Reference Id 50
cme_globex_streamlined_sbe_v5_9.reference_id_50.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.reference_id_50.size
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

  local display = cme_globex_streamlined_sbe_v5_9.reference_id_50.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.reference_id_50, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Instrument Type: The type of instrument relationship

cme_globex_streamlined_sbe_v5_9.related_instrument_type = {}

-- Size: Related Instrument Type
cme_globex_streamlined_sbe_v5_9.related_instrument_type.size = 1

-- Parse: Related Instrument Type
cme_globex_streamlined_sbe_v5_9.related_instrument_type.parse = TvbRange.uint

-- Display: Related Instrument Type
cme_globex_streamlined_sbe_v5_9.related_instrument_type.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Related Instrument Type: No Value"
  end

  return "Related Instrument Type: "..value
end

-- Dissect: Related Instrument Type
cme_globex_streamlined_sbe_v5_9.related_instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.related_instrument_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.related_instrument_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.related_instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.related_instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Security Group: Instrument Symbol Suffix for T+1 (Next Trading day)

cme_globex_streamlined_sbe_v5_9.related_security_group = {}

-- Size: Related Security Group
cme_globex_streamlined_sbe_v5_9.related_security_group.size = 26

-- Display: Related Security Group
cme_globex_streamlined_sbe_v5_9.related_security_group.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Related Security Group: No Value"
  end

  return "Related Security Group: "..value
end

-- Dissect: Related Security Group
cme_globex_streamlined_sbe_v5_9.related_security_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.related_security_group.size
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

  local display = cme_globex_streamlined_sbe_v5_9.related_security_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.related_security_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Symbol: Related instrument Symbol

cme_globex_streamlined_sbe_v5_9.related_symbol = {}

-- Size: Related Symbol
cme_globex_streamlined_sbe_v5_9.related_symbol.size = 50

-- Display: Related Symbol
cme_globex_streamlined_sbe_v5_9.related_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Related Symbol: No Value"
  end

  return "Related Symbol: "..value
end

-- Dissect: Related Symbol
cme_globex_streamlined_sbe_v5_9.related_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.related_symbol.size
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

  local display = cme_globex_streamlined_sbe_v5_9.related_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.related_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Restructuring Type: A category of CDS credit event in which the underlying bond experiences a
-- restructuring

cme_globex_streamlined_sbe_v5_9.restructuring_type = {}

-- Size: Restructuring Type
cme_globex_streamlined_sbe_v5_9.restructuring_type.size = 2

-- Display: Restructuring Type
cme_globex_streamlined_sbe_v5_9.restructuring_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Restructuring Type: No Value"
  end

  return "Restructuring Type: "..value
end

-- Dissect: Restructuring Type
cme_globex_streamlined_sbe_v5_9.restructuring_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.restructuring_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.restructuring_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.restructuring_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpt Seq: Sequence number per Index update

cme_globex_streamlined_sbe_v5_9.rpt_seq = {}

-- Size: Rpt Seq
cme_globex_streamlined_sbe_v5_9.rpt_seq.size = 4

-- Parse: Rpt Seq
cme_globex_streamlined_sbe_v5_9.rpt_seq.parse = TvbRange.le_uint

-- Display: Rpt Seq
cme_globex_streamlined_sbe_v5_9.rpt_seq.display = function(value)
  return "Rpt Seq: "..value
end

-- Dissect: Rpt Seq
cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.rpt_seq.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.rpt_seq.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.rpt_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.rpt_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id

cme_globex_streamlined_sbe_v5_9.schema_id = {}

-- Size: Schema Id
cme_globex_streamlined_sbe_v5_9.schema_id.size = 2

-- Parse: Schema Id
cme_globex_streamlined_sbe_v5_9.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
cme_globex_streamlined_sbe_v5_9.schema_id.display = function(value)
  if value == 5 then
    return "Schema Id: Streamlinemktdata (5)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
cme_globex_streamlined_sbe_v5_9.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.schema_id.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.schema_id.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sector Group: Group of related products. For e.g. High Yield, Cheese

cme_globex_streamlined_sbe_v5_9.sector_group = {}

-- Size: Sector Group
cme_globex_streamlined_sbe_v5_9.sector_group.size = 2

-- Display: Sector Group
cme_globex_streamlined_sbe_v5_9.sector_group.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Sector Group: No Value"
  end

  return "Sector Group: "..value
end

-- Dissect: Sector Group
cme_globex_streamlined_sbe_v5_9.sector_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.sector_group.size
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

  local display = cme_globex_streamlined_sbe_v5_9.sector_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.sector_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sector Sub Group: A further qualification of Sector Group For e.g. North American

cme_globex_streamlined_sbe_v5_9.sector_sub_group = {}

-- Size: Sector Sub Group
cme_globex_streamlined_sbe_v5_9.sector_sub_group.size = 26

-- Display: Sector Sub Group
cme_globex_streamlined_sbe_v5_9.sector_sub_group.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Sector Sub Group: No Value"
  end

  return "Sector Sub Group: "..value
end

-- Dissect: Sector Sub Group
cme_globex_streamlined_sbe_v5_9.sector_sub_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.sector_sub_group.size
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

  local display = cme_globex_streamlined_sbe_v5_9.sector_sub_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.sector_sub_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id: Expanded instrument description.

cme_globex_streamlined_sbe_v5_9.security_alt_id = {}

-- Size: Security Alt Id
cme_globex_streamlined_sbe_v5_9.security_alt_id.size = 26

-- Display: Security Alt Id
cme_globex_streamlined_sbe_v5_9.security_alt_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Alt Id: No Value"
  end

  return "Security Alt Id: "..value
end

-- Dissect: Security Alt Id
cme_globex_streamlined_sbe_v5_9.security_alt_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_alt_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_alt_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id 50: Expanded instrument description.

cme_globex_streamlined_sbe_v5_9.security_alt_id_50 = {}

-- Size: Security Alt Id 50
cme_globex_streamlined_sbe_v5_9.security_alt_id_50.size = 50

-- Display: Security Alt Id 50
cme_globex_streamlined_sbe_v5_9.security_alt_id_50.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Alt Id 50: No Value"
  end

  return "Security Alt Id 50: "..value
end

-- Dissect: Security Alt Id 50
cme_globex_streamlined_sbe_v5_9.security_alt_id_50.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_alt_id_50.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_alt_id_50.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id_50, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id Source: Identifies class or source of the SecurityAltID (455) value.

cme_globex_streamlined_sbe_v5_9.security_alt_id_source = {}

-- Size: Security Alt Id Source
cme_globex_streamlined_sbe_v5_9.security_alt_id_source.size = 1

-- Display: Security Alt Id Source
cme_globex_streamlined_sbe_v5_9.security_alt_id_source.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Alt Id Source: No Value"
  end

  return "Security Alt Id Source: "..value
end

-- Dissect: Security Alt Id Source
cme_globex_streamlined_sbe_v5_9.security_alt_id_source.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_alt_id_source.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.security_alt_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id Source Optional: Identifies class or source of the SecurityAltID (455) value.

cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional = {}

-- Size: Security Alt Id Source Optional
cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional.size = 1

-- Display: Security Alt Id Source Optional
cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == "0" then
    return "Security Alt Id Source Optional: No Value"
  end

  return "Security Alt Id Source Optional: "..value
end

-- Dissect: Security Alt Id Source Optional
cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_alt_id_source_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Description: Ticker symbol. Common, &amp;quot;human understood&amp;quot; representation
-- of the security.

cme_globex_streamlined_sbe_v5_9.security_description = {}

-- Size: Security Description
cme_globex_streamlined_sbe_v5_9.security_description.size = 30

-- Display: Security Description
cme_globex_streamlined_sbe_v5_9.security_description.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Description: No Value"
  end

  return "Security Description: "..value
end

-- Dissect: Security Description
cme_globex_streamlined_sbe_v5_9.security_description.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_description.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange: Market used to help identify an instrument

cme_globex_streamlined_sbe_v5_9.security_exchange = {}

-- Size: Security Exchange
cme_globex_streamlined_sbe_v5_9.security_exchange.size = 4

-- Display: Security Exchange
cme_globex_streamlined_sbe_v5_9.security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange: No Value"
  end

  return "Security Exchange: "..value
end

-- Dissect: Security Exchange
cme_globex_streamlined_sbe_v5_9.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_exchange.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange 4: Market used to help identify an instrument

cme_globex_streamlined_sbe_v5_9.security_exchange_4 = {}

-- Size: Security Exchange 4
cme_globex_streamlined_sbe_v5_9.security_exchange_4.size = 4

-- Display: Security Exchange 4
cme_globex_streamlined_sbe_v5_9.security_exchange_4.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange 4: No Value"
  end

  return "Security Exchange 4: "..value
end

-- Dissect: Security Exchange 4
cme_globex_streamlined_sbe_v5_9.security_exchange_4.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_exchange_4.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_exchange_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_exchange_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Group 12: Product code.

cme_globex_streamlined_sbe_v5_9.security_group_12 = {}

-- Size: Security Group 12
cme_globex_streamlined_sbe_v5_9.security_group_12.size = 12

-- Display: Security Group 12
cme_globex_streamlined_sbe_v5_9.security_group_12.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Group 12: No Value"
  end

  return "Security Group 12: "..value
end

-- Dissect: Security Group 12
cme_globex_streamlined_sbe_v5_9.security_group_12.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_group_12.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_group_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_group_12, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Group 26: Indicates the product code for the instrument

cme_globex_streamlined_sbe_v5_9.security_group_26 = {}

-- Size: Security Group 26
cme_globex_streamlined_sbe_v5_9.security_group_26.size = 26

-- Display: Security Group 26
cme_globex_streamlined_sbe_v5_9.security_group_26.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Group 26: No Value"
  end

  return "Security Group 26: "..value
end

-- Dissect: Security Group 26
cme_globex_streamlined_sbe_v5_9.security_group_26.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_group_26.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_group_26.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_group_26, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Unique security ID

cme_globex_streamlined_sbe_v5_9.security_id = {}

-- Size: Security Id
cme_globex_streamlined_sbe_v5_9.security_id.size = 8

-- Parse: Security Id
cme_globex_streamlined_sbe_v5_9.security_id.parse = TvbRange.le_uint64

-- Display: Security Id
cme_globex_streamlined_sbe_v5_9.security_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Security Id: No Value"
  end

  return "Security Id: "..value
end

-- Dissect: Security Id
cme_globex_streamlined_sbe_v5_9.security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.security_id.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Sub Type: SecuritySubType for CDS only

cme_globex_streamlined_sbe_v5_9.security_sub_type = {}

-- Size: Security Sub Type
cme_globex_streamlined_sbe_v5_9.security_sub_type.size = 2

-- Display: Security Sub Type
cme_globex_streamlined_sbe_v5_9.security_sub_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Sub Type: No Value"
  end

  return "Security Sub Type: "..value
end

-- Dissect: Security Sub Type
cme_globex_streamlined_sbe_v5_9.security_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_sub_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type: Indicates type of security

cme_globex_streamlined_sbe_v5_9.security_type = {}

-- Size: Security Type
cme_globex_streamlined_sbe_v5_9.security_type.size = 9

-- Display: Security Type
cme_globex_streamlined_sbe_v5_9.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Type: No Value"
  end

  return "Security Type: "..value
end

-- Dissect: Security Type
cme_globex_streamlined_sbe_v5_9.security_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type 4: Identifies the type of instrument.

cme_globex_streamlined_sbe_v5_9.security_type_4 = {}

-- Size: Security Type 4
cme_globex_streamlined_sbe_v5_9.security_type_4.size = 4

-- Display: Security Type 4
cme_globex_streamlined_sbe_v5_9.security_type_4.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Type 4: No Value"
  end

  return "Security Type 4: "..value
end

-- Dissect: Security Type 4
cme_globex_streamlined_sbe_v5_9.security_type_4.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_type_4.size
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

  local display = cme_globex_streamlined_sbe_v5_9.security_type_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_type_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Update Action: Included on the message when a modification or deletion occurs.

cme_globex_streamlined_sbe_v5_9.security_update_action = {}

-- Size: Security Update Action
cme_globex_streamlined_sbe_v5_9.security_update_action.size = 1

-- Display: Security Update Action
cme_globex_streamlined_sbe_v5_9.security_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Update Action: No Value"
  end

  if value == "A" then
    return "Security Update Action: Add (A)"
  end
  if value == "D" then
    return "Security Update Action: Delete (D)"
  end
  if value == "M" then
    return "Security Update Action: Modify (M)"
  end

  return "Security Update Action: Unknown("..value..")"
end

-- Dissect: Security Update Action
cme_globex_streamlined_sbe_v5_9.security_update_action.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.security_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.security_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.security_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Packet Sending Time

cme_globex_streamlined_sbe_v5_9.sending_time = {}

-- Size: Sending Time
cme_globex_streamlined_sbe_v5_9.sending_time.size = 8

-- Parse: Sending Time
cme_globex_streamlined_sbe_v5_9.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
cme_globex_streamlined_sbe_v5_9.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_streamlined_sbe_v5_9.fields.sending_time
  if cme_globex_streamlined_sbe_v5_9.timestamp_format == 3 then field = omi_cme_globex_streamlined_sbe_v5_9.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Seniority: Specifies which issue (underlying bond) will receive payment priority in the event of
-- a default

cme_globex_streamlined_sbe_v5_9.seniority = {}

-- Size: Seniority
cme_globex_streamlined_sbe_v5_9.seniority.size = 2

-- Display: Seniority
cme_globex_streamlined_sbe_v5_9.seniority.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Seniority: No Value"
  end

  return "Seniority: "..value
end

-- Dissect: Seniority
cme_globex_streamlined_sbe_v5_9.seniority.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.seniority.size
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

  local display = cme_globex_streamlined_sbe_v5_9.seniority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.seniority, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Date: Indicates date of settlement

cme_globex_streamlined_sbe_v5_9.settl_date = {}

-- Size: Settl Date
cme_globex_streamlined_sbe_v5_9.settl_date.size = 2

-- Parse: Settl Date
cme_globex_streamlined_sbe_v5_9.settl_date.parse = TvbRange.le_uint

-- Display: Settl Date
cme_globex_streamlined_sbe_v5_9.settl_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Settl Date: No Value"
  end

  return string.format("Settl Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Settl Date
cme_globex_streamlined_sbe_v5_9.settl_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.settl_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.settl_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.settl_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.settl_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Link Id: Identifies the multileg strategy (e.g. spread) to which the trade belongs. This
-- links together trade legs executed as part of a strategy during a single match event.

cme_globex_streamlined_sbe_v5_9.strategy_link_id = {}

-- Size: Strategy Link Id
cme_globex_streamlined_sbe_v5_9.strategy_link_id.size = 26

-- Display: Strategy Link Id
cme_globex_streamlined_sbe_v5_9.strategy_link_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Strategy Link Id: No Value"
  end

  return "Strategy Link Id: "..value
end

-- Dissect: Strategy Link Id
cme_globex_streamlined_sbe_v5_9.strategy_link_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.strategy_link_id.size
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

  local display = cme_globex_streamlined_sbe_v5_9.strategy_link_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.strategy_link_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike Price for an option instrument

cme_globex_streamlined_sbe_v5_9.strike_price = {}

-- Size: Strike Price
cme_globex_streamlined_sbe_v5_9.strike_price.size = 8

-- Parse: Strike Price
cme_globex_streamlined_sbe_v5_9.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
cme_globex_streamlined_sbe_v5_9.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
cme_globex_streamlined_sbe_v5_9.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Strike Price
cme_globex_streamlined_sbe_v5_9.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.strike_price.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.strike_price.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.strike_price.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Instrument Name or Symbol.

cme_globex_streamlined_sbe_v5_9.symbol = {}

-- Size: Symbol
cme_globex_streamlined_sbe_v5_9.symbol.size = 50

-- Display: Symbol
cme_globex_streamlined_sbe_v5_9.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cme_globex_streamlined_sbe_v5_9.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.symbol.size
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

  local display = cme_globex_streamlined_sbe_v5_9.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tcp Sending Time: Packet Sending Time

cme_globex_streamlined_sbe_v5_9.tcp_sending_time = {}

-- Size: Tcp Sending Time
cme_globex_streamlined_sbe_v5_9.tcp_sending_time.size = 8

-- Parse: Tcp Sending Time
cme_globex_streamlined_sbe_v5_9.tcp_sending_time.parse = TvbRange.le_uint64

-- Display: Tcp Sending Time
cme_globex_streamlined_sbe_v5_9.tcp_sending_time.display = function(value)
  return "Tcp Sending Time: "..value
end

-- Dissect: Tcp Sending Time
cme_globex_streamlined_sbe_v5_9.tcp_sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.tcp_sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.tcp_sending_time.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.tcp_sending_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.tcp_sending_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id

cme_globex_streamlined_sbe_v5_9.template_id = {}

-- Size: Template Id
cme_globex_streamlined_sbe_v5_9.template_id.size = 2

-- Parse: Template Id
cme_globex_streamlined_sbe_v5_9.template_id.parse = TvbRange.le_uint

-- Display: Template Id
cme_globex_streamlined_sbe_v5_9.template_id.labels = {
  [312] = "Template Id: Admin Heartbeat (312)",
  [315] = "Template Id: Admin Login (315)",
  [316] = "Template Id: Admin Logout (316)",
  [333] = "Template Id: Md Incremental Refresh Eris Reference Data And Daily Statistics (333)",
  [339] = "Template Id: Md News Indices (339)",
  [340] = "Template Id: Md Incremental Refresh Trade Blocks 340 (340)",
  [345] = "Template Id: Quote Request (345)",
  [347] = "Template Id: Md Instrument Definition Indices (347)",
  [348] = "Template Id: Md Incremental Refresh Indices (348)",
  [349] = "Template Id: Md Incremental Refresh Trade Blocks 349 (349)",
  [351] = "Template Id: Md Incremental Refresh Eris 351 (351)",
  [353] = "Template Id: Md Incremental Refresh Eris 353 (353)",
  [356] = "Template Id: Md Incremental Refresh Ot C 356 (356)",
  [363] = "Template Id: Md Instrument Definition Eris (363)",
  [365] = "Template Id: Md Incremental Refresh Trade Blocks 365 (365)",
  [366] = "Template Id: Md Incremental Refresh Ot C 366 (366)",
}

cme_globex_streamlined_sbe_v5_9.template_id.display = function(value)
  return cme_globex_streamlined_sbe_v5_9.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
cme_globex_streamlined_sbe_v5_9.template_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.template_id.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.template_id.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free format text string. May include logout confirmation or reason for logout

cme_globex_streamlined_sbe_v5_9.text = {}

-- Size: Text
cme_globex_streamlined_sbe_v5_9.text.size = 180

-- Display: Text
cme_globex_streamlined_sbe_v5_9.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
cme_globex_streamlined_sbe_v5_9.text.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.text.size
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

  local display = cme_globex_streamlined_sbe_v5_9.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text 500: This general purpose text field could contain any post-trade instructions used by
-- customers based on mutual understanding with their clearing firm. If incoming value is greater
-- than max length then take the right most fifty bytes. No validation is done for valid values and
-- this is a pass through to clearing. After any right justification if applicable the incoming
-- value is flipped back in the execution report and also becomes an attribute of the order.

cme_globex_streamlined_sbe_v5_9.text_500 = {}

-- Size: Text 500
cme_globex_streamlined_sbe_v5_9.text_500.size = 500

-- Display: Text 500
cme_globex_streamlined_sbe_v5_9.text_500.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text 500: No Value"
  end

  return "Text 500: "..value
end

-- Dissect: Text 500
cme_globex_streamlined_sbe_v5_9.text_500.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.text_500.size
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

  local display = cme_globex_streamlined_sbe_v5_9.text_500.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.text_500, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Indicates date of trade referenced in this message in YYYYMMDD format (expressed in
-- local time at place of trade). Returned only in trade and trade cancel execution reports.

cme_globex_streamlined_sbe_v5_9.trade_date = {}

-- Size: Trade Date
cme_globex_streamlined_sbe_v5_9.trade_date.size = 2

-- Parse: Trade Date
cme_globex_streamlined_sbe_v5_9.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cme_globex_streamlined_sbe_v5_9.trade_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Trade Date: No Value"
  end

  return string.format("Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trade Date
cme_globex_streamlined_sbe_v5_9.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.trade_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.trade_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique Trade Entry ID per Instrument and Trading Date

cme_globex_streamlined_sbe_v5_9.trade_id = {}

-- Size: Trade Id
cme_globex_streamlined_sbe_v5_9.trade_id.size = 4

-- Parse: Trade Id
cme_globex_streamlined_sbe_v5_9.trade_id.parse = TvbRange.le_int

-- Display: Trade Id
cme_globex_streamlined_sbe_v5_9.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
cme_globex_streamlined_sbe_v5_9.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.trade_id.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.trade_id.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Reference Date: Indicates the business date for previous settlement price

cme_globex_streamlined_sbe_v5_9.trading_reference_date = {}

-- Size: Trading Reference Date
cme_globex_streamlined_sbe_v5_9.trading_reference_date.size = 2

-- Parse: Trading Reference Date
cme_globex_streamlined_sbe_v5_9.trading_reference_date.parse = TvbRange.le_uint

-- Display: Trading Reference Date
cme_globex_streamlined_sbe_v5_9.trading_reference_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Trading Reference Date: No Value"
  end

  return string.format("Trading Reference Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trading Reference Date
cme_globex_streamlined_sbe_v5_9.trading_reference_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.trading_reference_date.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.trading_reference_date.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.trading_reference_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trading_reference_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Start of event processing time in number of nanoseconds since Unix epoch

cme_globex_streamlined_sbe_v5_9.transact_time = {}

-- Size: Transact Time
cme_globex_streamlined_sbe_v5_9.transact_time.size = 8

-- Parse: Transact Time
cme_globex_streamlined_sbe_v5_9.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
cme_globex_streamlined_sbe_v5_9.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.transact_time.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time
  if cme_globex_streamlined_sbe_v5_9.timestamp_format == 3 then field = omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time Optional: Start of event processing time in number of nanoseconds since Unix epoch.
-- Not present for EFP (828=2) and EFR (828=11) transactions

cme_globex_streamlined_sbe_v5_9.transact_time_optional = {}

-- Size: Transact Time Optional
cme_globex_streamlined_sbe_v5_9.transact_time_optional.size = 8

-- Parse: Transact Time Optional
cme_globex_streamlined_sbe_v5_9.transact_time_optional.parse = TvbRange.le_uint64

-- Dissect: Transact Time Optional
cme_globex_streamlined_sbe_v5_9.transact_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.transact_time_optional.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.transact_time_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time_optional
  if cme_globex_streamlined_sbe_v5_9.timestamp_format == 3 then field = omi_cme_globex_streamlined_sbe_v5_9.fields.transact_time_optional_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Transact Time Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trd Type: Valid trade types for intraday trade

cme_globex_streamlined_sbe_v5_9.trd_type = {}

-- Size: Trd Type
cme_globex_streamlined_sbe_v5_9.trd_type.size = 1

-- Parse: Trd Type
cme_globex_streamlined_sbe_v5_9.trd_type.parse = TvbRange.uint

-- Display: Trd Type
cme_globex_streamlined_sbe_v5_9.trd_type.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Trd Type: No Value"
  end

  return "Trd Type: "..value
end

-- Dissect: Trd Type
cme_globex_streamlined_sbe_v5_9.trd_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.trd_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.trd_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.trd_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trd_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Exchange: Underlying Security's SecurityExchange

cme_globex_streamlined_sbe_v5_9.underlying_security_exchange = {}

-- Size: Underlying Security Exchange
cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.size = 4

-- Display: Underlying Security Exchange
cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Exchange: No Value"
  end

  return "Underlying Security Exchange: "..value
end

-- Dissect: Underlying Security Exchange
cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.size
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

  local display = cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Type: Underlying Security's SecurityType

cme_globex_streamlined_sbe_v5_9.underlying_security_type = {}

-- Size: Underlying Security Type
cme_globex_streamlined_sbe_v5_9.underlying_security_type.size = 9

-- Display: Underlying Security Type
cme_globex_streamlined_sbe_v5_9.underlying_security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Type: No Value"
  end

  return "Underlying Security Type: "..value
end

-- Dissect: Underlying Security Type
cme_globex_streamlined_sbe_v5_9.underlying_security_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.underlying_security_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.underlying_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying Security's symbol

cme_globex_streamlined_sbe_v5_9.underlying_symbol = {}

-- Size: Underlying Symbol
cme_globex_streamlined_sbe_v5_9.underlying_symbol.size = 50

-- Display: Underlying Symbol
cme_globex_streamlined_sbe_v5_9.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
cme_globex_streamlined_sbe_v5_9.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.underlying_symbol.size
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

  local display = cme_globex_streamlined_sbe_v5_9.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure: Unit of measure for the products' original contract size

cme_globex_streamlined_sbe_v5_9.unit_of_measure = {}

-- Size: Unit Of Measure
cme_globex_streamlined_sbe_v5_9.unit_of_measure.size = 5

-- Display: Unit Of Measure
cme_globex_streamlined_sbe_v5_9.unit_of_measure.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Unit Of Measure: No Value"
  end

  return "Unit Of Measure: "..value
end

-- Dissect: Unit Of Measure
cme_globex_streamlined_sbe_v5_9.unit_of_measure.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.unit_of_measure.size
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

  local display = cme_globex_streamlined_sbe_v5_9.unit_of_measure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure Currency: Indicates the ISO Currency code if it is a currency product

cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency = {}

-- Size: Unit Of Measure Currency
cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.size = 3

-- Display: Unit Of Measure Currency
cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Unit Of Measure Currency: No Value"
  end

  return "Unit Of Measure Currency: "..value
end

-- Dissect: Unit Of Measure Currency
cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.size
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

  local display = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure Currency 3: Indicates the ISO Currency code if it is a currency product

cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3 = {}

-- Size: Unit Of Measure Currency 3
cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.size = 3

-- Display: Unit Of Measure Currency 3
cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Unit Of Measure Currency 3: No Value"
  end

  return "Unit Of Measure Currency 3: "..value
end

-- Dissect: Unit Of Measure Currency 3
cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.size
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

  local display = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_currency_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure Qty Optional: This field contains the notional value for each instrument. The
-- notional value is equivalent to the corresponding premium-quoted contract

cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional = {}

-- Size: Unit Of Measure Qty Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.size = 8

-- Parse: Unit Of Measure Qty Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.parse = TvbRange.le_int64

-- Display: Unit Of Measure Qty Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Unit Of Measure Qty Optional: No Value"
  end

  return "Unit Of Measure Qty Optional: "..value
end

-- Translate: Unit Of Measure Qty Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Unit Of Measure Qty Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.size
  local range = buffer(offset, length)
  local raw = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.parse(range)
  local value = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.translate(raw)
  local display = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_qty_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Defined Instrument: Identifies user-defined instruments. If the tag is not present, the
-- instrument is not user-defined.

cme_globex_streamlined_sbe_v5_9.user_defined_instrument = {}

-- Size: User Defined Instrument
cme_globex_streamlined_sbe_v5_9.user_defined_instrument.size = 1

-- Display: User Defined Instrument
cme_globex_streamlined_sbe_v5_9.user_defined_instrument.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "User Defined Instrument: No Value"
  end

  return "User Defined Instrument: "..value
end

-- Dissect: User Defined Instrument
cme_globex_streamlined_sbe_v5_9.user_defined_instrument.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.user_defined_instrument.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_streamlined_sbe_v5_9.user_defined_instrument.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "User Defined Instrument: No Value"
  end

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.user_defined_instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version

cme_globex_streamlined_sbe_v5_9.version = {}

-- Size: Version
cme_globex_streamlined_sbe_v5_9.version.size = 2

-- Parse: Version
cme_globex_streamlined_sbe_v5_9.version.parse = TvbRange.le_uint

-- Display: Version
cme_globex_streamlined_sbe_v5_9.version.display = function(value)
  if value == 9 then
    return "Version: 9"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
cme_globex_streamlined_sbe_v5_9.version.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.version.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.version.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vol Type: Volume types for end of day volume

cme_globex_streamlined_sbe_v5_9.vol_type = {}

-- Size: Vol Type
cme_globex_streamlined_sbe_v5_9.vol_type.size = 2

-- Parse: Vol Type
cme_globex_streamlined_sbe_v5_9.vol_type.parse = TvbRange.le_uint

-- Display: Vol Type
cme_globex_streamlined_sbe_v5_9.vol_type.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Vol Type: No Value"
  end

  return "Vol Type: "..value
end

-- Dissect: Vol Type
cme_globex_streamlined_sbe_v5_9.vol_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.vol_type.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.vol_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.vol_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.vol_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Week: WW

cme_globex_streamlined_sbe_v5_9.week = {}

-- Size: Week
cme_globex_streamlined_sbe_v5_9.week.size = 1

-- Parse: Week
cme_globex_streamlined_sbe_v5_9.week.parse = TvbRange.uint

-- Display: Week
cme_globex_streamlined_sbe_v5_9.week.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Week: No Value"
  end

  return "Week: "..value
end

-- Dissect: Week
cme_globex_streamlined_sbe_v5_9.week.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.week.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.week.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.week.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.week, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year: YYYY

cme_globex_streamlined_sbe_v5_9.year = {}

-- Size: Year
cme_globex_streamlined_sbe_v5_9.year.size = 2

-- Parse: Year
cme_globex_streamlined_sbe_v5_9.year.parse = TvbRange.le_uint

-- Display: Year
cme_globex_streamlined_sbe_v5_9.year.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Year: No Value"
  end

  return "Year: "..value
end

-- Dissect: Year
cme_globex_streamlined_sbe_v5_9.year.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.year.size
  local range = buffer(offset, length)
  local value = cme_globex_streamlined_sbe_v5_9.year.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Yield Type: Type of yield

cme_globex_streamlined_sbe_v5_9.yield_type = {}

-- Size: Yield Type
cme_globex_streamlined_sbe_v5_9.yield_type.size = 8

-- Display: Yield Type
cme_globex_streamlined_sbe_v5_9.yield_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Yield Type: No Value"
  end

  return "Yield Type: "..value
end

-- Dissect: Yield Type
cme_globex_streamlined_sbe_v5_9.yield_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_streamlined_sbe_v5_9.yield_type.size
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

  local display = cme_globex_streamlined_sbe_v5_9.yield_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.yield_type, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cme Globex Streamlined Sbe 5.9
-----------------------------------------------------------------------

-- ***********************************************************************
-- Otc Security Alt Id Group: Number of entries in AltID group.

cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group = {}

-- Size: Otc Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.size =
  cme_globex_streamlined_sbe_v5_9.security_alt_id_50.size + 
  cme_globex_streamlined_sbe_v5_9.security_alt_id_source.size

-- Display: Otc Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.fields = function(buffer, offset, packet, parent, otc_security_alt_id_group_index)
  local index = offset

  -- Implicit Otc Security Alt Id Group Index
  if otc_security_alt_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_security_alt_id_group_index, otc_security_alt_id_group_index)
    tree.set_generated(iteration)
  end

  -- Security Alt Id 50: StringLength50
  index, security_alt_id_50 = cme_globex_streamlined_sbe_v5_9.security_alt_id_50.dissect(buffer, index, packet, parent)

  -- Security Alt Id Source: CHAR
  index, security_alt_id_source = cme_globex_streamlined_sbe_v5_9.security_alt_id_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Otc Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.dissect = function(buffer, offset, packet, parent, otc_security_alt_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_security_alt_id_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.fields(buffer, offset, packet, parent, otc_security_alt_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.fields(buffer, offset, packet, parent, otc_security_alt_id_group_index)
  end
end

-- ***********************************************************************
-- Group Size: Repeating group dimensions

cme_globex_streamlined_sbe_v5_9.group_size = {}

-- Size: Group Size
cme_globex_streamlined_sbe_v5_9.group_size.size =
  cme_globex_streamlined_sbe_v5_9.block_length.size + 
  cme_globex_streamlined_sbe_v5_9.num_in_group_8.size

-- Display: Group Size
cme_globex_streamlined_sbe_v5_9.group_size.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size
cme_globex_streamlined_sbe_v5_9.group_size.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_streamlined_sbe_v5_9.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group 8: uint8
  index, num_in_group_8 = cme_globex_streamlined_sbe_v5_9.num_in_group_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size
cme_globex_streamlined_sbe_v5_9.group_size.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.group_size, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.group_size.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.group_size.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.group_size.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Otc Security Alt Id Groups: NoSecurityAltID Block

cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups = {}

-- Calculate size of: Otc Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local otc_security_alt_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + otc_security_alt_id_group_count * 51

  return index
end

-- Display: Otc Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Otc Security Alt Id Group
  for otc_security_alt_id_group_index = 1, num_in_group_8 do
    index, otc_security_alt_id_group = cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_group.dissect(buffer, index, packet, parent, otc_security_alt_id_group_index)
  end

  return index
end

-- Dissect: Otc Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_security_alt_id_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Maturity Month Year: Number of underlying legs that make up the security

cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year = {}

-- Size: Underlying Maturity Month Year
cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.size =
  cme_globex_streamlined_sbe_v5_9.year.size + 
  cme_globex_streamlined_sbe_v5_9.month.size + 
  cme_globex_streamlined_sbe_v5_9.day.size + 
  cme_globex_streamlined_sbe_v5_9.week.size

-- Display: Underlying Maturity Month Year
cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.display = function(packet, parent, year, month, day, week)
  if year == 65535 then
    return "No Value"
  end

  local text = string.format("%04d", year)
  if month ~= 255 then text = text..string.format("-%02d", month) end
  if day ~= 255 then text = text..string.format("-%02d", day) end
  if week ~= 255 then text = text.." week "..week end

  return text
end

-- Dissect Fields: Underlying Maturity Month Year
cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = cme_globex_streamlined_sbe_v5_9.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = cme_globex_streamlined_sbe_v5_9.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = cme_globex_streamlined_sbe_v5_9.day.dissect(buffer, index, packet, parent)

  -- Week: uint8
  index, week = cme_globex_streamlined_sbe_v5_9.week.dissect(buffer, index, packet, parent)

  return index, year, month, day, week
end

-- Dissect: Underlying Maturity Month Year
cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.underlying_maturity_month_year, buffer(offset, 0))
    local index, year, month, day, week = cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Otc Underlyings Group: Number of underlying legs that make up the security

cme_globex_streamlined_sbe_v5_9.otc_underlyings_group = {}

-- Size: Otc Underlyings Group
cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.size =
  cme_globex_streamlined_sbe_v5_9.underlying_symbol.size + 
  cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.size + 
  cme_globex_streamlined_sbe_v5_9.underlying_security_type.size + 
  cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.size

-- Display: Otc Underlyings Group
cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Underlyings Group
cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.fields = function(buffer, offset, packet, parent, otc_underlyings_group_index)
  local index = offset

  -- Implicit Otc Underlyings Group Index
  if otc_underlyings_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_underlyings_group_index, otc_underlyings_group_index)
    tree.set_generated(iteration)
  end

  -- Underlying Symbol: StringLength50
  index, underlying_symbol = cme_globex_streamlined_sbe_v5_9.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Month Year: Struct of 4 fields
  index, underlying_maturity_month_year = cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.dissect(buffer, index, packet, parent)

  -- Underlying Security Type: StringLength9
  index, underlying_security_type = cme_globex_streamlined_sbe_v5_9.underlying_security_type.dissect(buffer, index, packet, parent)

  -- Underlying Security Exchange: String4
  index, underlying_security_exchange = cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Otc Underlyings Group
cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.dissect = function(buffer, offset, packet, parent, otc_underlyings_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_underlyings_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.fields(buffer, offset, packet, parent, otc_underlyings_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.fields(buffer, offset, packet, parent, otc_underlyings_group_index)
  end
end

-- ***********************************************************************
-- Otc Underlyings Groups: NoUnderlyings Block

cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups = {}

-- Calculate size of: Otc Underlyings Groups
cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local otc_underlyings_group_count = buffer(offset + index - 1, 1):uint()
  index = index + otc_underlyings_group_count * 68

  return index
end

-- Display: Otc Underlyings Groups
cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Underlyings Groups
cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Otc Underlyings Group
  for otc_underlyings_group_index = 1, num_in_group_8 do
    index, otc_underlyings_group = cme_globex_streamlined_sbe_v5_9.otc_underlyings_group.dissect(buffer, index, packet, parent, otc_underlyings_group_index)
  end

  return index
end

-- Dissect: Otc Underlyings Groups
cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_underlyings_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Of Measure Qty Decimal Optional: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional = {}

-- Size: Unit Of Measure Qty Decimal Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Unit Of Measure Qty Decimal Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Unit Of Measure Qty Decimal Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local unit_of_measure_qty_decimal_optional = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then unit_of_measure_qty_decimal_optional = nil end

  return index, unit_of_measure_qty_decimal_optional
end

-- Dissect: Unit Of Measure Qty Decimal Optional
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_qty_decimal_optional, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strike Price Decimal Optional: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional = {}

-- Size: Strike Price Decimal Optional
cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Strike Price Decimal Optional
cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Strike Price Decimal Optional
cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local strike_price_decimal_optional = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then strike_price_decimal_optional = nil end

  return index, strike_price_decimal_optional
end

-- Dissect: Strike Price Decimal Optional
cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.strike_price_decimal_optional, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Maturity Month Year: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.maturity_month_year = {}

-- Size: Maturity Month Year
cme_globex_streamlined_sbe_v5_9.maturity_month_year.size =
  cme_globex_streamlined_sbe_v5_9.year.size + 
  cme_globex_streamlined_sbe_v5_9.month.size + 
  cme_globex_streamlined_sbe_v5_9.day.size + 
  cme_globex_streamlined_sbe_v5_9.week.size

-- Display: Maturity Month Year
cme_globex_streamlined_sbe_v5_9.maturity_month_year.display = function(packet, parent, year, month, day, week)
  if year == 65535 then
    return "No Value"
  end

  local text = string.format("%04d", year)
  if month ~= 255 then text = text..string.format("-%02d", month) end
  if day ~= 255 then text = text..string.format("-%02d", day) end
  if week ~= 255 then text = text.." week "..week end

  return text
end

-- Dissect Fields: Maturity Month Year
cme_globex_streamlined_sbe_v5_9.maturity_month_year.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = cme_globex_streamlined_sbe_v5_9.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = cme_globex_streamlined_sbe_v5_9.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = cme_globex_streamlined_sbe_v5_9.day.dissect(buffer, index, packet, parent)

  -- Week: uint8
  index, week = cme_globex_streamlined_sbe_v5_9.week.dissect(buffer, index, packet, parent)

  return index, year, month, day, week
end

-- Dissect: Maturity Month Year
cme_globex_streamlined_sbe_v5_9.maturity_month_year.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.maturity_month_year, buffer(offset, 0))
    local index, year, month, day, week = cme_globex_streamlined_sbe_v5_9.maturity_month_year.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.maturity_month_year.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.maturity_month_year.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Entry Size: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.md_entry_size = {}

-- Size: Md Entry Size
cme_globex_streamlined_sbe_v5_9.md_entry_size.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Md Entry Size
cme_globex_streamlined_sbe_v5_9.md_entry_size.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Md Entry Size
cme_globex_streamlined_sbe_v5_9.md_entry_size.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local md_entry_size = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then md_entry_size = nil end

  return index, md_entry_size
end

-- Dissect: Md Entry Size
cme_globex_streamlined_sbe_v5_9.md_entry_size.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_size, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.md_entry_size.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_entry_size.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_entry_size.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Otc Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.otc_group = {}

-- Calculate size of: Otc Group
cme_globex_streamlined_sbe_v5_9.otc_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_12.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_month_year.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.restructuring_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.seniority.size

  index = index + cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.size

  index = index + cme_globex_streamlined_sbe_v5_9.put_or_call.size

  index = index + cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.size

  index = index + cme_globex_streamlined_sbe_v5_9.price_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.settl_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.quote_condition.size

  index = index + cme_globex_streamlined_sbe_v5_9.market_sector.size

  index = index + cme_globex_streamlined_sbe_v5_9.sector_group.size

  index = index + cme_globex_streamlined_sbe_v5_9.sector_sub_group.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_complex.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_sub_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.vol_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_100.size

  index = index + cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.size(buffer, offset + index)

  return index
end

-- Display: Otc Group
cme_globex_streamlined_sbe_v5_9.otc_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Group
cme_globex_streamlined_sbe_v5_9.otc_group.fields = function(buffer, offset, packet, parent, otc_group_index)
  local index = offset

  -- Implicit Otc Group Index
  if otc_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_group_index, otc_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: CHAR
  index, md_entry_type = cme_globex_streamlined_sbe_v5_9.md_entry_type.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PRICENULL9
  index, md_entry_px = cme_globex_streamlined_sbe_v5_9.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: Struct of 2 fields
  index, md_entry_size = cme_globex_streamlined_sbe_v5_9.md_entry_size.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 12: String12
  index, security_group_12 = cme_globex_streamlined_sbe_v5_9.security_group_12.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_streamlined_sbe_v5_9.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Product Optional: uInt8NULL
  index, product_optional = cme_globex_streamlined_sbe_v5_9.product_optional.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal32
  index, coupon_rate = cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect(buffer, index, packet, parent)

  -- Restructuring Type: StringLength2
  index, restructuring_type = cme_globex_streamlined_sbe_v5_9.restructuring_type.dissect(buffer, index, packet, parent)

  -- Seniority: StringLength2
  index, seniority = cme_globex_streamlined_sbe_v5_9.seniority.dissect(buffer, index, packet, parent)

  -- Notional Percentage Outstanding: Decimal32
  index, notional_percentage_outstanding = cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.dissect(buffer, index, packet, parent)

  -- Put Or Call: uInt8NULL
  index, put_or_call = cme_globex_streamlined_sbe_v5_9.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price Decimal Optional: Struct of 2 fields
  index, strike_price_decimal_optional = cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: String5
  index, unit_of_measure = cme_globex_streamlined_sbe_v5_9.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Currency: Currency
  index, unit_of_measure_currency = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty Decimal Optional: Struct of 2 fields
  index, unit_of_measure_qty_decimal_optional = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.dissect(buffer, index, packet, parent)

  -- Md Entry Date: Int32NULL
  index, md_entry_date = cme_globex_streamlined_sbe_v5_9.md_entry_date.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: uInt8NULL
  index, open_close_settl_flag = cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Price Type: uInt16NULL
  index, price_type = cme_globex_streamlined_sbe_v5_9.price_type.dissect(buffer, index, packet, parent)

  -- Settl Date: LocalMktDate
  index, settl_date = cme_globex_streamlined_sbe_v5_9.settl_date.dissect(buffer, index, packet, parent)

  -- Quote Condition: CHAR
  index, quote_condition = cme_globex_streamlined_sbe_v5_9.quote_condition.dissect(buffer, index, packet, parent)

  -- Market Sector: StringLength26
  index, market_sector = cme_globex_streamlined_sbe_v5_9.market_sector.dissect(buffer, index, packet, parent)

  -- Sector Group: StringLength2
  index, sector_group = cme_globex_streamlined_sbe_v5_9.sector_group.dissect(buffer, index, packet, parent)

  -- Sector Sub Group: StringLength26
  index, sector_sub_group = cme_globex_streamlined_sbe_v5_9.sector_sub_group.dissect(buffer, index, packet, parent)

  -- Product Complex: StringLength26
  index, product_complex = cme_globex_streamlined_sbe_v5_9.product_complex.dissect(buffer, index, packet, parent)

  -- Security Sub Type: StringLength2
  index, security_sub_type = cme_globex_streamlined_sbe_v5_9.security_sub_type.dissect(buffer, index, packet, parent)

  -- Vol Type: uInt16NULL
  index, vol_type = cme_globex_streamlined_sbe_v5_9.vol_type.dissect(buffer, index, packet, parent)

  -- Reference Id 100: String100
  index, reference_id_100 = cme_globex_streamlined_sbe_v5_9.reference_id_100.dissect(buffer, index, packet, parent)

  -- Otc Underlyings Groups: Struct of 2 fields
  index, otc_underlyings_groups = cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.dissect(buffer, index, packet, parent)

  -- Otc Security Alt Id Groups: Struct of 2 fields
  index, otc_security_alt_id_groups = cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Otc Group
cme_globex_streamlined_sbe_v5_9.otc_group.dissect = function(buffer, offset, packet, parent, otc_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_group.fields(buffer, offset, packet, parent, otc_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_group.fields(buffer, offset, packet, parent, otc_group_index)
  end
end

-- ***********************************************************************
-- Otc Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.otc_groups = {}

-- Calculate size of: Otc Groups
cme_globex_streamlined_sbe_v5_9.otc_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local otc_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, otc_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.otc_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Otc Groups
cme_globex_streamlined_sbe_v5_9.otc_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Groups
cme_globex_streamlined_sbe_v5_9.otc_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Otc Group
  for otc_group_index = 1, num_in_group_8 do
    index, otc_group = cme_globex_streamlined_sbe_v5_9.otc_group.dissect(buffer, index, packet, parent, otc_group_index)
  end

  return index
end

-- Dissect: Otc Groups
cme_globex_streamlined_sbe_v5_9.otc_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Match Event Indicator: MatchEventIndicator bit set

cme_globex_streamlined_sbe_v5_9.match_event_indicator = {}

-- Size: Match Event Indicator
cme_globex_streamlined_sbe_v5_9.match_event_indicator.size = 1

-- Parse: Match Event Indicator
cme_globex_streamlined_sbe_v5_9.match_event_indicator.parse = TvbRange.le_uint

-- Display: Match Event Indicator
cme_globex_streamlined_sbe_v5_9.match_event_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Last Trade Msg flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Last Trade Msg"
  end
  -- Is Last Volume Msg flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Last Volume Msg"
  end
  -- Is Last Quote Msg flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Last Quote Msg"
  end
  -- Is Last Stats Msg flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Last Stats Msg"
  end
  -- Is Last Implied Msg flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Last Implied Msg"
  end
  -- Is Recovery Msg flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Recovery Msg"
  end
  -- Is End Of Event flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "End Of Event"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Match Event Indicator
cme_globex_streamlined_sbe_v5_9.match_event_indicator.bits = function(range, value, packet, parent)

  -- Last Trade Msg: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.last_trade_msg, range, value)

  -- Last Volume Msg: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.last_volume_msg, range, value)

  -- Last Quote Msg: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.last_quote_msg, range, value)

  -- Last Stats Msg: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.last_stats_msg, range, value)

  -- Last Implied Msg: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.last_implied_msg, range, value)

  -- Recovery Msg: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.recovery_msg, range, value)

  -- Reserved 7: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.reserved_7, range, value)

  -- End Of Event: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.end_of_event, range, value)
end

-- Dissect: Match Event Indicator
cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect = function(buffer, offset, packet, parent)
  local size = cme_globex_streamlined_sbe_v5_9.match_event_indicator.size
  local range = buffer(offset, size)
  local value = cme_globex_streamlined_sbe_v5_9.match_event_indicator.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.match_event_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.match_event_indicator, range, display)

  if show.structs then
    cme_globex_streamlined_sbe_v5_9.match_event_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Md Incremental Refresh Ot C 366: MDIncrementalRefreshOTC

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366 = {}

-- Calculate size of: Md Incremental Refresh Ot C 366
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.otc_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Ot C 366
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Ot C 366
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_streamlined_sbe_v5_9.trade_date.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages Optional: uInt16NULL
  index, batch_total_messages_optional = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.dissect(buffer, index, packet, parent)

  -- Otc Groups: Struct of 2 fields
  index, otc_groups = cme_globex_streamlined_sbe_v5_9.otc_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Ot C 366
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_ot_c_366, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Unit Of Measure Qty Decimal 64 Null: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null = {}

-- Size: Leg Unit Of Measure Qty Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Leg Unit Of Measure Qty Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Leg Unit Of Measure Qty Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local leg_unit_of_measure_qty_decimal_64_null = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then leg_unit_of_measure_qty_decimal_64_null = nil end

  return index, leg_unit_of_measure_qty_decimal_64_null
end

-- Dissect: Leg Unit Of Measure Qty Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_unit_of_measure_qty_decimal_64_null, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Strike Price Decimal 64 Null: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null = {}

-- Size: Leg Strike Price Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Leg Strike Price Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Leg Strike Price Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local leg_strike_price_decimal_64_null = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then leg_strike_price_decimal_64_null = nil end

  return index, leg_strike_price_decimal_64_null
end

-- Dissect: Leg Strike Price Decimal 64 Null
cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_strike_price_decimal_64_null, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Maturity Month Year: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year = {}

-- Size: Leg Maturity Month Year
cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.size =
  cme_globex_streamlined_sbe_v5_9.year.size + 
  cme_globex_streamlined_sbe_v5_9.month.size + 
  cme_globex_streamlined_sbe_v5_9.day.size + 
  cme_globex_streamlined_sbe_v5_9.week.size

-- Display: Leg Maturity Month Year
cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.display = function(packet, parent, year, month, day, week)
  if year == 65535 then
    return "No Value"
  end

  local text = string.format("%04d", year)
  if month ~= 255 then text = text..string.format("-%02d", month) end
  if day ~= 255 then text = text..string.format("-%02d", day) end
  if week ~= 255 then text = text.." week "..week end

  return text
end

-- Dissect Fields: Leg Maturity Month Year
cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = cme_globex_streamlined_sbe_v5_9.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = cme_globex_streamlined_sbe_v5_9.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = cme_globex_streamlined_sbe_v5_9.day.dissect(buffer, index, packet, parent)

  -- Week: uint8
  index, week = cme_globex_streamlined_sbe_v5_9.week.dissect(buffer, index, packet, parent)

  return index, year, month, day, week
end

-- Dissect: Leg Maturity Month Year
cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_maturity_month_year, buffer(offset, 0))
    local index, year, month, day, week = cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Blocks Legs Group: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group = {}

-- Size: Trade Blocks Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.size =
  cme_globex_streamlined_sbe_v5_9.leg_symbol.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_id.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_group.size + 
  cme_globex_streamlined_sbe_v5_9.leg_id.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_type.size + 
  cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.size + 
  cme_globex_streamlined_sbe_v5_9.leg_maturity_date.size + 
  cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.size + 
  cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.size + 
  cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_exchange.size + 
  cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.size + 
  cme_globex_streamlined_sbe_v5_9.leg_side.size + 
  cme_globex_streamlined_sbe_v5_9.leg_put_or_call.size + 
  cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.size

-- Display: Trade Blocks Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.fields = function(buffer, offset, packet, parent, trade_blocks_legs_group_index)
  local index = offset

  -- Implicit Trade Blocks Legs Group Index
  if trade_blocks_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legs_group_index, trade_blocks_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: StringLength50
  index, leg_symbol = cme_globex_streamlined_sbe_v5_9.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Security Id: uInt64NULL
  index, leg_security_id = cme_globex_streamlined_sbe_v5_9.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Security Group: String12
  index, leg_security_group = cme_globex_streamlined_sbe_v5_9.leg_security_group.dissect(buffer, index, packet, parent)

  -- Leg Id: StringLength17
  index, leg_id = cme_globex_streamlined_sbe_v5_9.leg_id.dissect(buffer, index, packet, parent)

  -- Leg Security Type: StringLength9
  index, leg_security_type = cme_globex_streamlined_sbe_v5_9.leg_security_type.dissect(buffer, index, packet, parent)

  -- Leg Maturity Month Year: Struct of 4 fields
  index, leg_maturity_month_year = cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.dissect(buffer, index, packet, parent)

  -- Leg Maturity Date: LocalMktDate
  index, leg_maturity_date = cme_globex_streamlined_sbe_v5_9.leg_maturity_date.dissect(buffer, index, packet, parent)

  -- Leg Strike Price Decimal 64 Null: Struct of 2 fields
  index, leg_strike_price_decimal_64_null = cme_globex_streamlined_sbe_v5_9.leg_strike_price_decimal_64_null.dissect(buffer, index, packet, parent)

  -- Leg Unit Of Measure: String5
  index, leg_unit_of_measure = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.dissect(buffer, index, packet, parent)

  -- Leg Unit Of Measure Qty Decimal 64 Null: Struct of 2 fields
  index, leg_unit_of_measure_qty_decimal_64_null = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty_decimal_64_null.dissect(buffer, index, packet, parent)

  -- Leg Security Exchange: String4
  index, leg_security_exchange = cme_globex_streamlined_sbe_v5_9.leg_security_exchange.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: uInt16NULL
  index, leg_ratio_qty = cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: uInt8NULL
  index, leg_side = cme_globex_streamlined_sbe_v5_9.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Put Or Call: uInt8NULL
  index, leg_put_or_call = cme_globex_streamlined_sbe_v5_9.leg_put_or_call.dissect(buffer, index, packet, parent)

  -- Leg Unit Of Measure Currency: StringLen3
  index, leg_unit_of_measure_currency = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Blocks Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.dissect = function(buffer, offset, packet, parent, trade_blocks_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legs_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.fields(buffer, offset, packet, parent, trade_blocks_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.fields(buffer, offset, packet, parent, trade_blocks_legs_group_index)
  end
end

-- ***********************************************************************
-- Trade Blocks Legs Groups: NoLegs Block

cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups = {}

-- Calculate size of: Trade Blocks Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local trade_blocks_legs_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_blocks_legs_group_count * 137

  return index
end

-- Display: Trade Blocks Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Trade Blocks Legs Group
  for trade_blocks_legs_group_index = 1, num_in_group_8 do
    index, trade_blocks_legs_group = cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_group.dissect(buffer, index, packet, parent, trade_blocks_legs_group_index)
  end

  return index
end

-- Dissect: Trade Blocks Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legs_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Blocks Party Ids Group: Number of party roles

cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group = {}

-- Size: Trade Blocks Party Ids Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.size =
  cme_globex_streamlined_sbe_v5_9.party_id.size + 
  cme_globex_streamlined_sbe_v5_9.party_role.size

-- Display: Trade Blocks Party Ids Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Party Ids Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.fields = function(buffer, offset, packet, parent, trade_blocks_party_ids_group_index)
  local index = offset

  -- Implicit Trade Blocks Party Ids Group Index
  if trade_blocks_party_ids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_party_ids_group_index, trade_blocks_party_ids_group_index)
    tree.set_generated(iteration)
  end

  -- Party Id: StringLength50
  index, party_id = cme_globex_streamlined_sbe_v5_9.party_id.dissect(buffer, index, packet, parent)

  -- Party Role: StringLength2
  index, party_role = cme_globex_streamlined_sbe_v5_9.party_role.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Blocks Party Ids Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.dissect = function(buffer, offset, packet, parent, trade_blocks_party_ids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_party_ids_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.fields(buffer, offset, packet, parent, trade_blocks_party_ids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.fields(buffer, offset, packet, parent, trade_blocks_party_ids_group_index)
  end
end

-- ***********************************************************************
-- Trade Blocks Party Ids Groups: NoPartyIDs Block

cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups = {}

-- Calculate size of: Trade Blocks Party Ids Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local trade_blocks_party_ids_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_blocks_party_ids_group_count * 52

  return index
end

-- Display: Trade Blocks Party Ids Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Party Ids Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Trade Blocks Party Ids Group
  for trade_blocks_party_ids_group_index = 1, num_in_group_8 do
    index, trade_blocks_party_ids_group = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_group.dissect(buffer, index, packet, parent, trade_blocks_party_ids_group_index)
  end

  return index
end

-- Dissect: Trade Blocks Party Ids Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_party_ids_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Blocks Underlyings Group: Number of underlying legs that make up the security

cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group = {}

-- Size: Trade Blocks Underlyings Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.size =
  cme_globex_streamlined_sbe_v5_9.underlying_symbol.size + 
  cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.size + 
  cme_globex_streamlined_sbe_v5_9.underlying_security_type.size + 
  cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.size

-- Display: Trade Blocks Underlyings Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Underlyings Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.fields = function(buffer, offset, packet, parent, trade_blocks_underlyings_group_index)
  local index = offset

  -- Implicit Trade Blocks Underlyings Group Index
  if trade_blocks_underlyings_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_underlyings_group_index, trade_blocks_underlyings_group_index)
    tree.set_generated(iteration)
  end

  -- Underlying Symbol: StringLength50
  index, underlying_symbol = cme_globex_streamlined_sbe_v5_9.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Month Year: Struct of 4 fields
  index, underlying_maturity_month_year = cme_globex_streamlined_sbe_v5_9.underlying_maturity_month_year.dissect(buffer, index, packet, parent)

  -- Underlying Security Type: StringLength9
  index, underlying_security_type = cme_globex_streamlined_sbe_v5_9.underlying_security_type.dissect(buffer, index, packet, parent)

  -- Underlying Security Exchange: String4
  index, underlying_security_exchange = cme_globex_streamlined_sbe_v5_9.underlying_security_exchange.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Blocks Underlyings Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.dissect = function(buffer, offset, packet, parent, trade_blocks_underlyings_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_underlyings_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.fields(buffer, offset, packet, parent, trade_blocks_underlyings_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.fields(buffer, offset, packet, parent, trade_blocks_underlyings_group_index)
  end
end

-- ***********************************************************************
-- Trade Blocks Underlyings Groups: NoUnderlyings Block

cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups = {}

-- Calculate size of: Trade Blocks Underlyings Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local trade_blocks_underlyings_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_blocks_underlyings_group_count * 68

  return index
end

-- Display: Trade Blocks Underlyings Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Underlyings Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Trade Blocks Underlyings Group
  for trade_blocks_underlyings_group_index = 1, num_in_group_8 do
    index, trade_blocks_underlyings_group = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_group.dissect(buffer, index, packet, parent, trade_blocks_underlyings_group_index)
  end

  return index
end

-- Dissect: Trade Blocks Underlyings Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_underlyings_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Blocks Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.trade_blocks_group = {}

-- Calculate size of: Trade Blocks Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_update_action.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size.size

  index = index + cme_globex_streamlined_sbe_v5_9.number_of_orders.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.aggressor_side.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_12.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_sub_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_month_year.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange_4.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.price_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.trd_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.put_or_call.size

  index = index + cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.restructuring_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.seniority.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_100.size

  index = index + cme_globex_streamlined_sbe_v5_9.strategy_link_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_ref_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Trade Blocks Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_group.fields = function(buffer, offset, packet, parent, trade_blocks_group_index)
  local index = offset

  -- Implicit Trade Blocks Group Index
  if trade_blocks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_group_index, trade_blocks_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_streamlined_sbe_v5_9.md_update_action.dissect(buffer, index, packet, parent)

  -- Security Id: uInt64NULL
  index, security_id = cme_globex_streamlined_sbe_v5_9.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PRICENULL9
  index, md_entry_px = cme_globex_streamlined_sbe_v5_9.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: Struct of 2 fields
  index, md_entry_size = cme_globex_streamlined_sbe_v5_9.md_entry_size.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int32NULL
  index, number_of_orders = cme_globex_streamlined_sbe_v5_9.number_of_orders.dissect(buffer, index, packet, parent)

  -- Trade Id: Int32
  index, trade_id = cme_globex_streamlined_sbe_v5_9.trade_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_streamlined_sbe_v5_9.aggressor_side.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 12: String12
  index, security_group_12 = cme_globex_streamlined_sbe_v5_9.security_group_12.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Security Sub Type: StringLength2
  index, security_sub_type = cme_globex_streamlined_sbe_v5_9.security_sub_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_streamlined_sbe_v5_9.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Security Exchange 4: String4
  index, security_exchange_4 = cme_globex_streamlined_sbe_v5_9.security_exchange_4.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: String5
  index, unit_of_measure = cme_globex_streamlined_sbe_v5_9.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Currency 3: StringLen3
  index, unit_of_measure_currency_3 = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty Decimal Optional: Struct of 2 fields
  index, unit_of_measure_qty_decimal_optional = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal_optional.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal32
  index, coupon_rate = cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect(buffer, index, packet, parent)

  -- Price Type: uInt16NULL
  index, price_type = cme_globex_streamlined_sbe_v5_9.price_type.dissect(buffer, index, packet, parent)

  -- Trd Type: uInt8NULL
  index, trd_type = cme_globex_streamlined_sbe_v5_9.trd_type.dissect(buffer, index, packet, parent)

  -- Md Entry Id: StringLength26
  index, md_entry_id = cme_globex_streamlined_sbe_v5_9.md_entry_id.dissect(buffer, index, packet, parent)

  -- Put Or Call: uInt8NULL
  index, put_or_call = cme_globex_streamlined_sbe_v5_9.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price Decimal Optional: Struct of 2 fields
  index, strike_price_decimal_optional = cme_globex_streamlined_sbe_v5_9.strike_price_decimal_optional.dissect(buffer, index, packet, parent)

  -- Restructuring Type: StringLength2
  index, restructuring_type = cme_globex_streamlined_sbe_v5_9.restructuring_type.dissect(buffer, index, packet, parent)

  -- Seniority: StringLength2
  index, seniority = cme_globex_streamlined_sbe_v5_9.seniority.dissect(buffer, index, packet, parent)

  -- Reference Id 100: String100
  index, reference_id_100 = cme_globex_streamlined_sbe_v5_9.reference_id_100.dissect(buffer, index, packet, parent)

  -- Strategy Link Id: StringLength26
  index, strategy_link_id = cme_globex_streamlined_sbe_v5_9.strategy_link_id.dissect(buffer, index, packet, parent)

  -- Leg Ref Id: StringLength17
  index, leg_ref_id = cme_globex_streamlined_sbe_v5_9.leg_ref_id.dissect(buffer, index, packet, parent)

  -- Trade Blocks Underlyings Groups: Struct of 2 fields
  index, trade_blocks_underlyings_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.dissect(buffer, index, packet, parent)

  -- Trade Blocks Party Ids Groups: Struct of 2 fields
  index, trade_blocks_party_ids_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.dissect(buffer, index, packet, parent)

  -- Trade Blocks Legs Groups: Struct of 2 fields
  index, trade_blocks_legs_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Blocks Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_group.dissect = function(buffer, offset, packet, parent, trade_blocks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_group.fields(buffer, offset, packet, parent, trade_blocks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_group.fields(buffer, offset, packet, parent, trade_blocks_group_index)
  end
end

-- ***********************************************************************
-- Trade Blocks Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.trade_blocks_groups = {}

-- Calculate size of: Trade Blocks Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local trade_blocks_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, trade_blocks_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Trade Blocks Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Trade Blocks Group
  for trade_blocks_group_index = 1, num_in_group_8 do
    index, trade_blocks_group = cme_globex_streamlined_sbe_v5_9.trade_blocks_group.dissect(buffer, index, packet, parent, trade_blocks_group_index)
  end

  return index
end

-- Dissect: Trade Blocks Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Trade Blocks 365: MDIncrementalRefreshTradeBlocks

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365 = {}

-- Calculate size of: Md Incremental Refresh Trade Blocks 365
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Trade Blocks 365
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Trade Blocks 365
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time Optional: uInt64NULL
  index, transact_time_optional = cme_globex_streamlined_sbe_v5_9.transact_time_optional.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages: uInt16
  index, batch_total_messages = cme_globex_streamlined_sbe_v5_9.batch_total_messages.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_streamlined_sbe_v5_9.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Blocks Groups: Struct of 2 fields
  index, trade_blocks_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Trade Blocks 365
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_trade_blocks_365, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Leg Security Alt Id Group: Multileg instrument's individual security's NoSecurityAltID.

cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group = {}

-- Size: Eris Leg Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.size =
  cme_globex_streamlined_sbe_v5_9.leg_security_alt_id.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.size

-- Display: Eris Leg Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Leg Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.fields = function(buffer, offset, packet, parent, eris_leg_security_alt_id_group_index)
  local index = offset

  -- Implicit Eris Leg Security Alt Id Group Index
  if eris_leg_security_alt_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_security_alt_id_group_index, eris_leg_security_alt_id_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Security Alt Id: StringLength26
  index, leg_security_alt_id = cme_globex_streamlined_sbe_v5_9.leg_security_alt_id.dissect(buffer, index, packet, parent)

  -- Leg Security Alt Id Source: uInt8NULL
  index, leg_security_alt_id_source = cme_globex_streamlined_sbe_v5_9.leg_security_alt_id_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Leg Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.dissect = function(buffer, offset, packet, parent, eris_leg_security_alt_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_security_alt_id_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.fields(buffer, offset, packet, parent, eris_leg_security_alt_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.fields(buffer, offset, packet, parent, eris_leg_security_alt_id_group_index)
  end
end

-- ***********************************************************************
-- Eris Leg Security Alt Id Groups: NoLegSecurityAltID Block

cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups = {}

-- Calculate size of: Eris Leg Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_leg_security_alt_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + eris_leg_security_alt_id_group_count * 27

  return index
end

-- Display: Eris Leg Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Leg Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Leg Security Alt Id Group
  for eris_leg_security_alt_id_group_index = 1, num_in_group_8 do
    index, eris_leg_security_alt_id_group = cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_group.dissect(buffer, index, packet, parent, eris_leg_security_alt_id_group_index)
  end

  return index
end

-- Dissect: Eris Leg Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_leg_security_alt_id_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Interpolation Factor: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.interpolation_factor = {}

-- Size: Interpolation Factor
cme_globex_streamlined_sbe_v5_9.interpolation_factor.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Interpolation Factor
cme_globex_streamlined_sbe_v5_9.interpolation_factor.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Interpolation Factor
cme_globex_streamlined_sbe_v5_9.interpolation_factor.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local interpolation_factor = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then interpolation_factor = nil end

  return index, interpolation_factor
end

-- Dissect: Interpolation Factor
cme_globex_streamlined_sbe_v5_9.interpolation_factor.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.interpolation_factor, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.interpolation_factor.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.interpolation_factor.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.interpolation_factor.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Previous Fixing Rate: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.previous_fixing_rate = {}

-- Size: Previous Fixing Rate
cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Previous Fixing Rate
cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Previous Fixing Rate
cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local previous_fixing_rate = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then previous_fixing_rate = nil end

  return index, previous_fixing_rate
end

-- Dissect: Previous Fixing Rate
cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.previous_fixing_rate, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Legs Group: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.eris_legs_group = {}

-- Calculate size of: Eris Legs Group
cme_globex_streamlined_sbe_v5_9.eris_legs_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name.size

  index = index + cme_globex_streamlined_sbe_v5_9.rate_descriptor.size

  index = index + cme_globex_streamlined_sbe_v5_9.previous_fixing_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey.size

  index = index + cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_side.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_currency.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_security_type_4.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_security_group.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_date_offset.size

  index = index + cme_globex_streamlined_sbe_v5_9.interpolation_factor.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.size(buffer, offset + index)

  return index
end

-- Display: Eris Legs Group
cme_globex_streamlined_sbe_v5_9.eris_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Legs Group
cme_globex_streamlined_sbe_v5_9.eris_legs_group.fields = function(buffer, offset, packet, parent, eris_legs_group_index)
  local index = offset

  -- Implicit Eris Legs Group Index
  if eris_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_legs_group_index, eris_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Benchmark Curve Name: String5
  index, leg_benchmark_curve_name = cme_globex_streamlined_sbe_v5_9.leg_benchmark_curve_name.dissect(buffer, index, packet, parent)

  -- Rate Descriptor: String8
  index, rate_descriptor = cme_globex_streamlined_sbe_v5_9.rate_descriptor.dissect(buffer, index, packet, parent)

  -- Previous Fixing Date: LocalMktDate
  index, previous_fixing_date = cme_globex_streamlined_sbe_v5_9.previous_fixing_date.dissect(buffer, index, packet, parent)

  -- Leg Pay Frequencey: StringLen3
  index, leg_pay_frequencey = cme_globex_streamlined_sbe_v5_9.leg_pay_frequencey.dissect(buffer, index, packet, parent)

  -- Previous Fixing Rate: Struct of 2 fields
  index, previous_fixing_rate = cme_globex_streamlined_sbe_v5_9.previous_fixing_rate.dissect(buffer, index, packet, parent)

  -- Leg Symbol: StringLength50
  index, leg_symbol = cme_globex_streamlined_sbe_v5_9.leg_symbol.dissect(buffer, index, packet, parent)

  -- Eris Leg Ratio Qty: Int32NULL
  index, eris_leg_ratio_qty = cme_globex_streamlined_sbe_v5_9.eris_leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: uInt8NULL
  index, leg_side = cme_globex_streamlined_sbe_v5_9.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Currency: Currency
  index, leg_currency = cme_globex_streamlined_sbe_v5_9.leg_currency.dissect(buffer, index, packet, parent)

  -- leg Security Type 4: String8
  index, leg_security_type_4 = cme_globex_streamlined_sbe_v5_9.leg_security_type_4.dissect(buffer, index, packet, parent)

  -- Leg Security Group: String12
  index, leg_security_group = cme_globex_streamlined_sbe_v5_9.leg_security_group.dissect(buffer, index, packet, parent)

  -- Leg Date Offset: Int8NULL
  index, leg_date_offset = cme_globex_streamlined_sbe_v5_9.leg_date_offset.dissect(buffer, index, packet, parent)

  -- Interpolation Factor: Struct of 2 fields
  index, interpolation_factor = cme_globex_streamlined_sbe_v5_9.interpolation_factor.dissect(buffer, index, packet, parent)

  -- Eris Leg Security Alt Id Groups: Struct of 2 fields
  index, eris_leg_security_alt_id_groups = cme_globex_streamlined_sbe_v5_9.eris_leg_security_alt_id_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Legs Group
cme_globex_streamlined_sbe_v5_9.eris_legs_group.dissect = function(buffer, offset, packet, parent, eris_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_legs_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_legs_group.fields(buffer, offset, packet, parent, eris_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_legs_group.fields(buffer, offset, packet, parent, eris_legs_group_index)
  end
end

-- ***********************************************************************
-- Eris Legs Groups: NoLegs Block

cme_globex_streamlined_sbe_v5_9.eris_legs_groups = {}

-- Calculate size of: Eris Legs Groups
cme_globex_streamlined_sbe_v5_9.eris_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_legs_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, eris_legs_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.eris_legs_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Eris Legs Groups
cme_globex_streamlined_sbe_v5_9.eris_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Legs Groups
cme_globex_streamlined_sbe_v5_9.eris_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Legs Group
  for eris_legs_group_index = 1, num_in_group_8 do
    index, eris_legs_group = cme_globex_streamlined_sbe_v5_9.eris_legs_group.dissect(buffer, index, packet, parent, eris_legs_group_index)
  end

  return index
end

-- Dissect: Eris Legs Groups
cme_globex_streamlined_sbe_v5_9.eris_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_legs_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Security Alt Id Group: Number of entries in AltID group.

cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group = {}

-- Size: Eris Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.size =
  cme_globex_streamlined_sbe_v5_9.security_alt_id.size + 
  cme_globex_streamlined_sbe_v5_9.security_alt_id_source.size

-- Display: Eris Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.fields = function(buffer, offset, packet, parent, eris_security_alt_id_group_index)
  local index = offset

  -- Implicit Eris Security Alt Id Group Index
  if eris_security_alt_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_security_alt_id_group_index, eris_security_alt_id_group_index)
    tree.set_generated(iteration)
  end

  -- Security Alt Id: StringLength26
  index, security_alt_id = cme_globex_streamlined_sbe_v5_9.security_alt_id.dissect(buffer, index, packet, parent)

  -- Security Alt Id Source: CHAR
  index, security_alt_id_source = cme_globex_streamlined_sbe_v5_9.security_alt_id_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.dissect = function(buffer, offset, packet, parent, eris_security_alt_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_security_alt_id_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.fields(buffer, offset, packet, parent, eris_security_alt_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.fields(buffer, offset, packet, parent, eris_security_alt_id_group_index)
  end
end

-- ***********************************************************************
-- Eris Security Alt Id Groups: NoSecurityAltID Block

cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups = {}

-- Calculate size of: Eris Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_security_alt_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + eris_security_alt_id_group_count * 27

  return index
end

-- Display: Eris Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Security Alt Id Group
  for eris_security_alt_id_group_index = 1, num_in_group_8 do
    index, eris_security_alt_id_group = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_group.dissect(buffer, index, packet, parent, eris_security_alt_id_group_index)
  end

  return index
end

-- Dissect: Eris Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_security_alt_id_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Events Group: Number of repeating EventType entries.

cme_globex_streamlined_sbe_v5_9.events_group = {}

-- Size: Events Group
cme_globex_streamlined_sbe_v5_9.events_group.size =
  cme_globex_streamlined_sbe_v5_9.event_type_optional.size + 
  cme_globex_streamlined_sbe_v5_9.event_time_optional.size

-- Display: Events Group
cme_globex_streamlined_sbe_v5_9.events_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Events Group
cme_globex_streamlined_sbe_v5_9.events_group.fields = function(buffer, offset, packet, parent, events_group_index)
  local index = offset

  -- Implicit Events Group Index
  if events_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.events_group_index, events_group_index)
    tree.set_generated(iteration)
  end

  -- Event Type Optional: uInt8NULL
  index, event_type_optional = cme_globex_streamlined_sbe_v5_9.event_type_optional.dissect(buffer, index, packet, parent)

  -- Event Time Optional: uInt64NULL
  index, event_time_optional = cme_globex_streamlined_sbe_v5_9.event_time_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Events Group
cme_globex_streamlined_sbe_v5_9.events_group.dissect = function(buffer, offset, packet, parent, events_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.events_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.events_group.fields(buffer, offset, packet, parent, events_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.events_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.events_group.fields(buffer, offset, packet, parent, events_group_index)
  end
end

-- ***********************************************************************
-- Events Groups: NoEvents Block

cme_globex_streamlined_sbe_v5_9.events_groups = {}

-- Calculate size of: Events Groups
cme_globex_streamlined_sbe_v5_9.events_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local events_group_count = buffer(offset + index - 1, 1):uint()
  index = index + events_group_count * 9

  return index
end

-- Display: Events Groups
cme_globex_streamlined_sbe_v5_9.events_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Events Groups
cme_globex_streamlined_sbe_v5_9.events_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Events Group
  for events_group_index = 1, num_in_group_8 do
    index, events_group = cme_globex_streamlined_sbe_v5_9.events_group.dissect(buffer, index, packet, parent, events_group_index)
  end

  return index
end

-- Dissect: Events Groups
cme_globex_streamlined_sbe_v5_9.events_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.events_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.events_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.events_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.events_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Feed Types Group: Number of feed type repeating group entries.

cme_globex_streamlined_sbe_v5_9.eris_feed_types_group = {}

-- Size: Eris Feed Types Group
cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.size =
  cme_globex_streamlined_sbe_v5_9.md_feed_type_3.size + 
  cme_globex_streamlined_sbe_v5_9.market_depth.size

-- Display: Eris Feed Types Group
cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Feed Types Group
cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.fields = function(buffer, offset, packet, parent, eris_feed_types_group_index)
  local index = offset

  -- Implicit Eris Feed Types Group Index
  if eris_feed_types_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_feed_types_group_index, eris_feed_types_group_index)
    tree.set_generated(iteration)
  end

  -- Md Feed Type 3: StringLen3
  index, md_feed_type_3 = cme_globex_streamlined_sbe_v5_9.md_feed_type_3.dissect(buffer, index, packet, parent)

  -- Market Depth: uInt8NULL
  index, market_depth = cme_globex_streamlined_sbe_v5_9.market_depth.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Feed Types Group
cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.dissect = function(buffer, offset, packet, parent, eris_feed_types_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_feed_types_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.fields(buffer, offset, packet, parent, eris_feed_types_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.fields(buffer, offset, packet, parent, eris_feed_types_group_index)
  end
end

-- ***********************************************************************
-- Eris Feed Types Groups: NoMDFeedTypes Block

cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups = {}

-- Calculate size of: Eris Feed Types Groups
cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_feed_types_group_count = buffer(offset + index - 1, 1):uint()
  index = index + eris_feed_types_group_count * 4

  return index
end

-- Display: Eris Feed Types Groups
cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Feed Types Groups
cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Feed Types Group
  for eris_feed_types_group_index = 1, num_in_group_8 do
    index, eris_feed_types_group = cme_globex_streamlined_sbe_v5_9.eris_feed_types_group.dissect(buffer, index, packet, parent, eris_feed_types_group_index)
  end

  return index
end

-- Dissect: Eris Feed Types Groups
cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_feed_types_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Min Price Increment: MDInstrumentDefinitionEris

cme_globex_streamlined_sbe_v5_9.min_price_increment = {}

-- Size: Min Price Increment
cme_globex_streamlined_sbe_v5_9.min_price_increment.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Min Price Increment
cme_globex_streamlined_sbe_v5_9.min_price_increment.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Min Price Increment
cme_globex_streamlined_sbe_v5_9.min_price_increment.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local min_price_increment = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then min_price_increment = nil end

  return index, min_price_increment
end

-- Dissect: Min Price Increment
cme_globex_streamlined_sbe_v5_9.min_price_increment.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.min_price_increment, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.min_price_increment.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.min_price_increment.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.min_price_increment.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Eris

cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris = {}

-- Calculate size of: Md Instrument Definition Eris
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_12.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type_4.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.currency.size

  index = index + cme_globex_streamlined_sbe_v5_9.min_price_increment.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_update_action.size

  index = index + cme_globex_streamlined_sbe_v5_9.rate_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.user_defined_instrument.size

  index = index + cme_globex_streamlined_sbe_v5_9.appl_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.events_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.eris_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Eris
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Eris
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Group 12: String12
  index, security_group_12 = cme_globex_streamlined_sbe_v5_9.security_group_12.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Type 4: String4
  index, security_type_4 = cme_globex_streamlined_sbe_v5_9.security_type_4.dissect(buffer, index, packet, parent)

  -- Product Optional: uInt8NULL
  index, product_optional = cme_globex_streamlined_sbe_v5_9.product_optional.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_streamlined_sbe_v5_9.currency.dissect(buffer, index, packet, parent)

  -- Min Price Increment: Struct of 2 fields
  index, min_price_increment = cme_globex_streamlined_sbe_v5_9.min_price_increment.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_streamlined_sbe_v5_9.security_update_action.dissect(buffer, index, packet, parent)

  -- Rate Type: StringLength2
  index, rate_type = cme_globex_streamlined_sbe_v5_9.rate_type.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal32
  index, coupon_rate = cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect(buffer, index, packet, parent)

  -- User Defined Instrument: ErisUDI
  index, user_defined_instrument = cme_globex_streamlined_sbe_v5_9.user_defined_instrument.dissect(buffer, index, packet, parent)

  -- Appl Id: uInt16NULL
  index, appl_id = cme_globex_streamlined_sbe_v5_9.appl_id.dissect(buffer, index, packet, parent)

  -- Eris Feed Types Groups: Struct of 2 fields
  index, eris_feed_types_groups = cme_globex_streamlined_sbe_v5_9.eris_feed_types_groups.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_streamlined_sbe_v5_9.events_groups.dissect(buffer, index, packet, parent)

  -- Eris Security Alt Id Groups: Struct of 2 fields
  index, eris_security_alt_id_groups = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.dissect(buffer, index, packet, parent)

  -- Eris Legs Groups: Struct of 2 fields
  index, eris_legs_groups = cme_globex_streamlined_sbe_v5_9.eris_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Eris
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_instrument_definition_eris, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Of Measure Qty Decimal: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal = {}

-- Size: Unit Of Measure Qty Decimal
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Unit Of Measure Qty Decimal
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Unit Of Measure Qty Decimal
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local unit_of_measure_qty_decimal = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then unit_of_measure_qty_decimal = nil end

  return index, unit_of_measure_qty_decimal
end

-- Dissect: Unit Of Measure Qty Decimal
cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.unit_of_measure_qty_decimal, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strike Price Decimal: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.strike_price_decimal = {}

-- Size: Strike Price Decimal
cme_globex_streamlined_sbe_v5_9.strike_price_decimal.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Strike Price Decimal
cme_globex_streamlined_sbe_v5_9.strike_price_decimal.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Strike Price Decimal
cme_globex_streamlined_sbe_v5_9.strike_price_decimal.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local strike_price_decimal = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then strike_price_decimal = nil end

  return index, strike_price_decimal
end

-- Dissect: Strike Price Decimal
cme_globex_streamlined_sbe_v5_9.strike_price_decimal.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.strike_price_decimal, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.strike_price_decimal.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.strike_price_decimal.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.strike_price_decimal.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Otc Original Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.otc_original_group = {}

-- Calculate size of: Otc Original Group
cme_globex_streamlined_sbe_v5_9.otc_original_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_12.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_month_year.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.restructuring_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.seniority.size

  index = index + cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.size

  index = index + cme_globex_streamlined_sbe_v5_9.put_or_call.size

  index = index + cme_globex_streamlined_sbe_v5_9.strike_price_decimal.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.size

  index = index + cme_globex_streamlined_sbe_v5_9.price_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.settl_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.quote_condition.size

  index = index + cme_globex_streamlined_sbe_v5_9.market_sector.size

  index = index + cme_globex_streamlined_sbe_v5_9.sector_group.size

  index = index + cme_globex_streamlined_sbe_v5_9.sector_sub_group.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_complex.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_sub_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.vol_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_100.size

  index = index + cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.size(buffer, offset + index)

  return index
end

-- Display: Otc Original Group
cme_globex_streamlined_sbe_v5_9.otc_original_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Original Group
cme_globex_streamlined_sbe_v5_9.otc_original_group.fields = function(buffer, offset, packet, parent, otc_original_group_index)
  local index = offset

  -- Implicit Otc Original Group Index
  if otc_original_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_original_group_index, otc_original_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: CHAR
  index, md_entry_type = cme_globex_streamlined_sbe_v5_9.md_entry_type.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px Optional: PRICENULL
  index, md_entry_px_optional = cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.dissect(buffer, index, packet, parent)

  -- Md Entry Size: Struct of 2 fields
  index, md_entry_size = cme_globex_streamlined_sbe_v5_9.md_entry_size.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 12: String12
  index, security_group_12 = cme_globex_streamlined_sbe_v5_9.security_group_12.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_streamlined_sbe_v5_9.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Product Optional: uInt8NULL
  index, product_optional = cme_globex_streamlined_sbe_v5_9.product_optional.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal32
  index, coupon_rate = cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect(buffer, index, packet, parent)

  -- Restructuring Type: StringLength2
  index, restructuring_type = cme_globex_streamlined_sbe_v5_9.restructuring_type.dissect(buffer, index, packet, parent)

  -- Seniority: StringLength2
  index, seniority = cme_globex_streamlined_sbe_v5_9.seniority.dissect(buffer, index, packet, parent)

  -- Notional Percentage Outstanding: Decimal32
  index, notional_percentage_outstanding = cme_globex_streamlined_sbe_v5_9.notional_percentage_outstanding.dissect(buffer, index, packet, parent)

  -- Put Or Call: uInt8NULL
  index, put_or_call = cme_globex_streamlined_sbe_v5_9.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price Decimal: Struct of 2 fields
  index, strike_price_decimal = cme_globex_streamlined_sbe_v5_9.strike_price_decimal.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: String5
  index, unit_of_measure = cme_globex_streamlined_sbe_v5_9.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Currency: Currency
  index, unit_of_measure_currency = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty Decimal: Struct of 2 fields
  index, unit_of_measure_qty_decimal = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_decimal.dissect(buffer, index, packet, parent)

  -- Md Entry Date: Int32NULL
  index, md_entry_date = cme_globex_streamlined_sbe_v5_9.md_entry_date.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: uInt8NULL
  index, open_close_settl_flag = cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Price Type: uInt16NULL
  index, price_type = cme_globex_streamlined_sbe_v5_9.price_type.dissect(buffer, index, packet, parent)

  -- Settl Date: LocalMktDate
  index, settl_date = cme_globex_streamlined_sbe_v5_9.settl_date.dissect(buffer, index, packet, parent)

  -- Quote Condition: CHAR
  index, quote_condition = cme_globex_streamlined_sbe_v5_9.quote_condition.dissect(buffer, index, packet, parent)

  -- Market Sector: StringLength26
  index, market_sector = cme_globex_streamlined_sbe_v5_9.market_sector.dissect(buffer, index, packet, parent)

  -- Sector Group: StringLength2
  index, sector_group = cme_globex_streamlined_sbe_v5_9.sector_group.dissect(buffer, index, packet, parent)

  -- Sector Sub Group: StringLength26
  index, sector_sub_group = cme_globex_streamlined_sbe_v5_9.sector_sub_group.dissect(buffer, index, packet, parent)

  -- Product Complex: StringLength26
  index, product_complex = cme_globex_streamlined_sbe_v5_9.product_complex.dissect(buffer, index, packet, parent)

  -- Security Sub Type: StringLength2
  index, security_sub_type = cme_globex_streamlined_sbe_v5_9.security_sub_type.dissect(buffer, index, packet, parent)

  -- Vol Type: uInt16NULL
  index, vol_type = cme_globex_streamlined_sbe_v5_9.vol_type.dissect(buffer, index, packet, parent)

  -- Reference Id 100: String100
  index, reference_id_100 = cme_globex_streamlined_sbe_v5_9.reference_id_100.dissect(buffer, index, packet, parent)

  -- Otc Underlyings Groups: Struct of 2 fields
  index, otc_underlyings_groups = cme_globex_streamlined_sbe_v5_9.otc_underlyings_groups.dissect(buffer, index, packet, parent)

  -- Otc Security Alt Id Groups: Struct of 2 fields
  index, otc_security_alt_id_groups = cme_globex_streamlined_sbe_v5_9.otc_security_alt_id_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Otc Original Group
cme_globex_streamlined_sbe_v5_9.otc_original_group.dissect = function(buffer, offset, packet, parent, otc_original_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_original_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_original_group.fields(buffer, offset, packet, parent, otc_original_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_original_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_original_group.fields(buffer, offset, packet, parent, otc_original_group_index)
  end
end

-- ***********************************************************************
-- Otc Original Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.otc_original_groups = {}

-- Calculate size of: Otc Original Groups
cme_globex_streamlined_sbe_v5_9.otc_original_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local otc_original_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, otc_original_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.otc_original_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Otc Original Groups
cme_globex_streamlined_sbe_v5_9.otc_original_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Otc Original Groups
cme_globex_streamlined_sbe_v5_9.otc_original_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Otc Original Group
  for otc_original_group_index = 1, num_in_group_8 do
    index, otc_original_group = cme_globex_streamlined_sbe_v5_9.otc_original_group.dissect(buffer, index, packet, parent, otc_original_group_index)
  end

  return index
end

-- Dissect: Otc Original Groups
cme_globex_streamlined_sbe_v5_9.otc_original_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.otc_original_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.otc_original_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.otc_original_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.otc_original_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Ot C 356: MDIncrementalRefreshOTC

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356 = {}

-- Calculate size of: Md Incremental Refresh Ot C 356
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.otc_original_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Ot C 356
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Ot C 356
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_streamlined_sbe_v5_9.trade_date.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages Optional: uInt16NULL
  index, batch_total_messages_optional = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.dissect(buffer, index, packet, parent)

  -- Otc Original Groups: Struct of 2 fields
  index, otc_original_groups = cme_globex_streamlined_sbe_v5_9.otc_original_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Ot C 356
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_ot_c_356, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Eris Events Group: Number of repeating EventType entries.

cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group = {}

-- Size: Incremental Refresh Eris Events Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.size =
  cme_globex_streamlined_sbe_v5_9.event_type.size + 
  cme_globex_streamlined_sbe_v5_9.event_time_optional.size

-- Display: Incremental Refresh Eris Events Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Eris Events Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.fields = function(buffer, offset, packet, parent, incremental_refresh_eris_events_group_index)
  local index = offset

  -- Implicit Incremental Refresh Eris Events Group Index
  if incremental_refresh_eris_events_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_events_group_index, incremental_refresh_eris_events_group_index)
    tree.set_generated(iteration)
  end

  -- Event Type: uInt8
  index, event_type = cme_globex_streamlined_sbe_v5_9.event_type.dissect(buffer, index, packet, parent)

  -- Event Time Optional: uInt64NULL
  index, event_time_optional = cme_globex_streamlined_sbe_v5_9.event_time_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Eris Events Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_eris_events_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_events_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.fields(buffer, offset, packet, parent, incremental_refresh_eris_events_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.fields(buffer, offset, packet, parent, incremental_refresh_eris_events_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Eris Events Groups: NoEvents Block

cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups = {}

-- Calculate size of: Incremental Refresh Eris Events Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local incremental_refresh_eris_events_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_eris_events_group_count * 9

  return index
end

-- Display: Incremental Refresh Eris Events Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Eris Events Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Eris Events Group
  for incremental_refresh_eris_events_group_index = 1, num_in_group_8 do
    index, incremental_refresh_eris_events_group = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_group.dissect(buffer, index, packet, parent, incremental_refresh_eris_events_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Eris Events Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_events_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cal Fut Px: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.cal_fut_px = {}

-- Size: Cal Fut Px
cme_globex_streamlined_sbe_v5_9.cal_fut_px.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Cal Fut Px
cme_globex_streamlined_sbe_v5_9.cal_fut_px.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Cal Fut Px
cme_globex_streamlined_sbe_v5_9.cal_fut_px.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local cal_fut_px = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then cal_fut_px = nil end

  return index, cal_fut_px
end

-- Dissect: Cal Fut Px
cme_globex_streamlined_sbe_v5_9.cal_fut_px.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.cal_fut_px, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.cal_fut_px.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.cal_fut_px.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.cal_fut_px.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Entry Px Decimal: Number of entries in Market Data message

cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal = {}

-- Size: Md Entry Px Decimal
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Md Entry Px Decimal
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Md Entry Px Decimal
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local md_entry_px_decimal = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then md_entry_px_decimal = nil end

  return index, md_entry_px_decimal
end

-- Dissect: Md Entry Px Decimal
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px_decimal, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.eris_group = {}

-- Calculate size of: Eris Group
cme_globex_streamlined_sbe_v5_9.eris_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_update_action_char.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.cal_fut_px.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_position_no.size

  index = index + cme_globex_streamlined_sbe_v5_9.number_of_orders.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.aggressor_side.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_26.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_50.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_quote_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.size(buffer, offset + index)

  return index
end

-- Display: Eris Group
cme_globex_streamlined_sbe_v5_9.eris_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Group
cme_globex_streamlined_sbe_v5_9.eris_group.fields = function(buffer, offset, packet, parent, eris_group_index)
  local index = offset

  -- Implicit Eris Group Index
  if eris_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_group_index, eris_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action Char: CHAR
  index, md_update_action_char = cme_globex_streamlined_sbe_v5_9.md_update_action_char.dissect(buffer, index, packet, parent)

  -- Md Entry Type: CHAR
  index, md_entry_type = cme_globex_streamlined_sbe_v5_9.md_entry_type.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px Decimal: Struct of 2 fields
  index, md_entry_px_decimal = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Cal Fut Px: Struct of 2 fields
  index, cal_fut_px = cme_globex_streamlined_sbe_v5_9.cal_fut_px.dissect(buffer, index, packet, parent)

  -- Md Entry Position No: Int32NULL
  index, md_entry_position_no = cme_globex_streamlined_sbe_v5_9.md_entry_position_no.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int32NULL
  index, number_of_orders = cme_globex_streamlined_sbe_v5_9.number_of_orders.dissect(buffer, index, packet, parent)

  -- Trade Id: Int32
  index, trade_id = cme_globex_streamlined_sbe_v5_9.trade_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_streamlined_sbe_v5_9.aggressor_side.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 26: StringLength26
  index, security_group_26 = cme_globex_streamlined_sbe_v5_9.security_group_26.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Product Optional: uInt8NULL
  index, product_optional = cme_globex_streamlined_sbe_v5_9.product_optional.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Reference Id 50: StringLength50
  index, reference_id_50 = cme_globex_streamlined_sbe_v5_9.reference_id_50.dissect(buffer, index, packet, parent)

  -- Md Quote Type: uInt8NULL
  index, md_quote_type = cme_globex_streamlined_sbe_v5_9.md_quote_type.dissect(buffer, index, packet, parent)

  -- Eris Security Alt Id Groups: Struct of 2 fields
  index, eris_security_alt_id_groups = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Eris Events Groups: Struct of 2 fields
  index, incremental_refresh_eris_events_groups = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Group
cme_globex_streamlined_sbe_v5_9.eris_group.dissect = function(buffer, offset, packet, parent, eris_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_group.fields(buffer, offset, packet, parent, eris_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_group.fields(buffer, offset, packet, parent, eris_group_index)
  end
end

-- ***********************************************************************
-- Eris Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.eris_groups = {}

-- Calculate size of: Eris Groups
cme_globex_streamlined_sbe_v5_9.eris_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, eris_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.eris_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Eris Groups
cme_globex_streamlined_sbe_v5_9.eris_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Groups
cme_globex_streamlined_sbe_v5_9.eris_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Group
  for eris_group_index = 1, num_in_group_8 do
    index, eris_group = cme_globex_streamlined_sbe_v5_9.eris_group.dissect(buffer, index, packet, parent, eris_group_index)
  end

  return index
end

-- Dissect: Eris Groups
cme_globex_streamlined_sbe_v5_9.eris_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Eris 353: MDIncrementalRefreshEris

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353 = {}

-- Calculate size of: Md Incremental Refresh Eris 353
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Eris 353
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Eris 353
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages Optional: uInt16NULL
  index, batch_total_messages_optional = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.dissect(buffer, index, packet, parent)

  -- Eris Groups: Struct of 2 fields
  index, eris_groups = cme_globex_streamlined_sbe_v5_9.eris_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Eris 353
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_eris_353, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Original Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.eris_original_group = {}

-- Calculate size of: Eris Original Group
cme_globex_streamlined_sbe_v5_9.eris_original_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_update_action_char.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.cal_fut_px.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_position_no.size

  index = index + cme_globex_streamlined_sbe_v5_9.number_of_orders.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.aggressor_side.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_26.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_50.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.size(buffer, offset + index)

  return index
end

-- Display: Eris Original Group
cme_globex_streamlined_sbe_v5_9.eris_original_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Original Group
cme_globex_streamlined_sbe_v5_9.eris_original_group.fields = function(buffer, offset, packet, parent, eris_original_group_index)
  local index = offset

  -- Implicit Eris Original Group Index
  if eris_original_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_original_group_index, eris_original_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action Char: CHAR
  index, md_update_action_char = cme_globex_streamlined_sbe_v5_9.md_update_action_char.dissect(buffer, index, packet, parent)

  -- Md Entry Type: CHAR
  index, md_entry_type = cme_globex_streamlined_sbe_v5_9.md_entry_type.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px Decimal: Struct of 2 fields
  index, md_entry_px_decimal = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Cal Fut Px: Struct of 2 fields
  index, cal_fut_px = cme_globex_streamlined_sbe_v5_9.cal_fut_px.dissect(buffer, index, packet, parent)

  -- Md Entry Position No: Int32NULL
  index, md_entry_position_no = cme_globex_streamlined_sbe_v5_9.md_entry_position_no.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int32NULL
  index, number_of_orders = cme_globex_streamlined_sbe_v5_9.number_of_orders.dissect(buffer, index, packet, parent)

  -- Trade Id: Int32
  index, trade_id = cme_globex_streamlined_sbe_v5_9.trade_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_streamlined_sbe_v5_9.aggressor_side.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 26: StringLength26
  index, security_group_26 = cme_globex_streamlined_sbe_v5_9.security_group_26.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Product Optional: uInt8NULL
  index, product_optional = cme_globex_streamlined_sbe_v5_9.product_optional.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Reference Id 50: StringLength50
  index, reference_id_50 = cme_globex_streamlined_sbe_v5_9.reference_id_50.dissect(buffer, index, packet, parent)

  -- Eris Security Alt Id Groups: Struct of 2 fields
  index, eris_security_alt_id_groups = cme_globex_streamlined_sbe_v5_9.eris_security_alt_id_groups.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Eris Events Groups: Struct of 2 fields
  index, incremental_refresh_eris_events_groups = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_events_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Original Group
cme_globex_streamlined_sbe_v5_9.eris_original_group.dissect = function(buffer, offset, packet, parent, eris_original_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_original_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_original_group.fields(buffer, offset, packet, parent, eris_original_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_original_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_original_group.fields(buffer, offset, packet, parent, eris_original_group_index)
  end
end

-- ***********************************************************************
-- Eris Original Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.eris_original_groups = {}

-- Calculate size of: Eris Original Groups
cme_globex_streamlined_sbe_v5_9.eris_original_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_original_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, eris_original_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.eris_original_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Eris Original Groups
cme_globex_streamlined_sbe_v5_9.eris_original_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Original Groups
cme_globex_streamlined_sbe_v5_9.eris_original_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Original Group
  for eris_original_group_index = 1, num_in_group_8 do
    index, eris_original_group = cme_globex_streamlined_sbe_v5_9.eris_original_group.dissect(buffer, index, packet, parent, eris_original_group_index)
  end

  return index
end

-- Dissect: Eris Original Groups
cme_globex_streamlined_sbe_v5_9.eris_original_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_original_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_original_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_original_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_original_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Eris 351: MDIncrementalRefreshEris

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351 = {}

-- Calculate size of: Md Incremental Refresh Eris 351
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_original_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Eris 351
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Eris 351
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages Optional: uInt16NULL
  index, batch_total_messages_optional = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.dissect(buffer, index, packet, parent)

  -- Eris Original Groups: Struct of 2 fields
  index, eris_original_groups = cme_globex_streamlined_sbe_v5_9.eris_original_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Eris 351
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_eris_351, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Blocks Original Legs Group: Number of legs (repeating groups)

cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group = {}

-- Size: Trade Blocks Original Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.size =
  cme_globex_streamlined_sbe_v5_9.leg_symbol.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_id.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_group.size + 
  cme_globex_streamlined_sbe_v5_9.leg_id.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_type.size + 
  cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.size + 
  cme_globex_streamlined_sbe_v5_9.leg_maturity_date.size + 
  cme_globex_streamlined_sbe_v5_9.leg_strike_price.size + 
  cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.size + 
  cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.size + 
  cme_globex_streamlined_sbe_v5_9.leg_security_exchange.size + 
  cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.size + 
  cme_globex_streamlined_sbe_v5_9.leg_side.size + 
  cme_globex_streamlined_sbe_v5_9.leg_put_or_call.size + 
  cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.size

-- Display: Trade Blocks Original Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Original Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.fields = function(buffer, offset, packet, parent, trade_blocks_original_legs_group_index)
  local index = offset

  -- Implicit Trade Blocks Original Legs Group Index
  if trade_blocks_original_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_legs_group_index, trade_blocks_original_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: StringLength50
  index, leg_symbol = cme_globex_streamlined_sbe_v5_9.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Security Id: uInt64NULL
  index, leg_security_id = cme_globex_streamlined_sbe_v5_9.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Security Group: String12
  index, leg_security_group = cme_globex_streamlined_sbe_v5_9.leg_security_group.dissect(buffer, index, packet, parent)

  -- Leg Id: StringLength17
  index, leg_id = cme_globex_streamlined_sbe_v5_9.leg_id.dissect(buffer, index, packet, parent)

  -- Leg Security Type: StringLength9
  index, leg_security_type = cme_globex_streamlined_sbe_v5_9.leg_security_type.dissect(buffer, index, packet, parent)

  -- Leg Maturity Month Year: Struct of 4 fields
  index, leg_maturity_month_year = cme_globex_streamlined_sbe_v5_9.leg_maturity_month_year.dissect(buffer, index, packet, parent)

  -- Leg Maturity Date: LocalMktDate
  index, leg_maturity_date = cme_globex_streamlined_sbe_v5_9.leg_maturity_date.dissect(buffer, index, packet, parent)

  -- Leg Strike Price: PRICENULL
  index, leg_strike_price = cme_globex_streamlined_sbe_v5_9.leg_strike_price.dissect(buffer, index, packet, parent)

  -- Leg Unit Of Measure: String5
  index, leg_unit_of_measure = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure.dissect(buffer, index, packet, parent)

  -- Leg Unit Of Measure Qty: PRICENULL
  index, leg_unit_of_measure_qty = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_qty.dissect(buffer, index, packet, parent)

  -- Leg Security Exchange: String4
  index, leg_security_exchange = cme_globex_streamlined_sbe_v5_9.leg_security_exchange.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: uInt16NULL
  index, leg_ratio_qty = cme_globex_streamlined_sbe_v5_9.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: uInt8NULL
  index, leg_side = cme_globex_streamlined_sbe_v5_9.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Put Or Call: uInt8NULL
  index, leg_put_or_call = cme_globex_streamlined_sbe_v5_9.leg_put_or_call.dissect(buffer, index, packet, parent)

  -- Leg Unit Of Measure Currency: StringLen3
  index, leg_unit_of_measure_currency = cme_globex_streamlined_sbe_v5_9.leg_unit_of_measure_currency.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Blocks Original Legs Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.dissect = function(buffer, offset, packet, parent, trade_blocks_original_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_legs_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.fields(buffer, offset, packet, parent, trade_blocks_original_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.fields(buffer, offset, packet, parent, trade_blocks_original_legs_group_index)
  end
end

-- ***********************************************************************
-- Trade Blocks Original Legs Groups: NoLegs Block

cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups = {}

-- Calculate size of: Trade Blocks Original Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local trade_blocks_original_legs_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_blocks_original_legs_group_count * 135

  return index
end

-- Display: Trade Blocks Original Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Original Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Trade Blocks Original Legs Group
  for trade_blocks_original_legs_group_index = 1, num_in_group_8 do
    index, trade_blocks_original_legs_group = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_group.dissect(buffer, index, packet, parent, trade_blocks_original_legs_group_index)
  end

  return index
end

-- Dissect: Trade Blocks Original Legs Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_legs_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Blocks Legacy Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group = {}

-- Calculate size of: Trade Blocks Legacy Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_update_action.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size.size

  index = index + cme_globex_streamlined_sbe_v5_9.number_of_orders.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.aggressor_side.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_12.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_sub_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_month_year.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange_4.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.price_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.trd_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.put_or_call.size

  index = index + cme_globex_streamlined_sbe_v5_9.strike_price.size

  index = index + cme_globex_streamlined_sbe_v5_9.restructuring_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.seniority.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_100.size

  index = index + cme_globex_streamlined_sbe_v5_9.strategy_link_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_ref_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Trade Blocks Legacy Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Legacy Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.fields = function(buffer, offset, packet, parent, trade_blocks_legacy_group_index)
  local index = offset

  -- Implicit Trade Blocks Legacy Group Index
  if trade_blocks_legacy_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legacy_group_index, trade_blocks_legacy_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_streamlined_sbe_v5_9.md_update_action.dissect(buffer, index, packet, parent)

  -- Security Id: uInt64NULL
  index, security_id = cme_globex_streamlined_sbe_v5_9.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px Optional: PRICENULL
  index, md_entry_px_optional = cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.dissect(buffer, index, packet, parent)

  -- Md Entry Size: Struct of 2 fields
  index, md_entry_size = cme_globex_streamlined_sbe_v5_9.md_entry_size.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int32NULL
  index, number_of_orders = cme_globex_streamlined_sbe_v5_9.number_of_orders.dissect(buffer, index, packet, parent)

  -- Trade Id: Int32
  index, trade_id = cme_globex_streamlined_sbe_v5_9.trade_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_streamlined_sbe_v5_9.aggressor_side.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 12: String12
  index, security_group_12 = cme_globex_streamlined_sbe_v5_9.security_group_12.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Security Sub Type: StringLength2
  index, security_sub_type = cme_globex_streamlined_sbe_v5_9.security_sub_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_streamlined_sbe_v5_9.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Security Exchange 4: String4
  index, security_exchange_4 = cme_globex_streamlined_sbe_v5_9.security_exchange_4.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: String5
  index, unit_of_measure = cme_globex_streamlined_sbe_v5_9.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Currency 3: StringLen3
  index, unit_of_measure_currency_3 = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty Optional: PRICENULL
  index, unit_of_measure_qty_optional = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal32
  index, coupon_rate = cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect(buffer, index, packet, parent)

  -- Price Type: uInt16NULL
  index, price_type = cme_globex_streamlined_sbe_v5_9.price_type.dissect(buffer, index, packet, parent)

  -- Trd Type: uInt8NULL
  index, trd_type = cme_globex_streamlined_sbe_v5_9.trd_type.dissect(buffer, index, packet, parent)

  -- Md Entry Id: StringLength26
  index, md_entry_id = cme_globex_streamlined_sbe_v5_9.md_entry_id.dissect(buffer, index, packet, parent)

  -- Put Or Call: uInt8NULL
  index, put_or_call = cme_globex_streamlined_sbe_v5_9.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: PRICENULL
  index, strike_price = cme_globex_streamlined_sbe_v5_9.strike_price.dissect(buffer, index, packet, parent)

  -- Restructuring Type: StringLength2
  index, restructuring_type = cme_globex_streamlined_sbe_v5_9.restructuring_type.dissect(buffer, index, packet, parent)

  -- Seniority: StringLength2
  index, seniority = cme_globex_streamlined_sbe_v5_9.seniority.dissect(buffer, index, packet, parent)

  -- Reference Id 100: String100
  index, reference_id_100 = cme_globex_streamlined_sbe_v5_9.reference_id_100.dissect(buffer, index, packet, parent)

  -- Strategy Link Id: StringLength26
  index, strategy_link_id = cme_globex_streamlined_sbe_v5_9.strategy_link_id.dissect(buffer, index, packet, parent)

  -- Leg Ref Id: StringLength17
  index, leg_ref_id = cme_globex_streamlined_sbe_v5_9.leg_ref_id.dissect(buffer, index, packet, parent)

  -- Trade Blocks Underlyings Groups: Struct of 2 fields
  index, trade_blocks_underlyings_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.dissect(buffer, index, packet, parent)

  -- Trade Blocks Party Ids Groups: Struct of 2 fields
  index, trade_blocks_party_ids_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.dissect(buffer, index, packet, parent)

  -- Trade Blocks Original Legs Groups: Struct of 2 fields
  index, trade_blocks_original_legs_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Blocks Legacy Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.dissect = function(buffer, offset, packet, parent, trade_blocks_legacy_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legacy_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.fields(buffer, offset, packet, parent, trade_blocks_legacy_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.fields(buffer, offset, packet, parent, trade_blocks_legacy_group_index)
  end
end

-- ***********************************************************************
-- Trade Blocks Legacy Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups = {}

-- Calculate size of: Trade Blocks Legacy Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local trade_blocks_legacy_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, trade_blocks_legacy_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Trade Blocks Legacy Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Legacy Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Trade Blocks Legacy Group
  for trade_blocks_legacy_group_index = 1, num_in_group_8 do
    index, trade_blocks_legacy_group = cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_group.dissect(buffer, index, packet, parent, trade_blocks_legacy_group_index)
  end

  return index
end

-- Dissect: Trade Blocks Legacy Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_legacy_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Trade Blocks 349: MDIncrementalRefreshTradeBlocks

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349 = {}

-- Calculate size of: Md Incremental Refresh Trade Blocks 349
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Trade Blocks 349
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Trade Blocks 349
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time Optional: uInt64NULL
  index, transact_time_optional = cme_globex_streamlined_sbe_v5_9.transact_time_optional.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages: uInt16
  index, batch_total_messages = cme_globex_streamlined_sbe_v5_9.batch_total_messages.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_streamlined_sbe_v5_9.trade_date.dissect(buffer, index, packet, parent)

  -- Trade Blocks Legacy Groups: Struct of 2 fields
  index, trade_blocks_legacy_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_legacy_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Trade Blocks 349
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_trade_blocks_349, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Percent Trading: Number of entries in Market Data message

cme_globex_streamlined_sbe_v5_9.percent_trading = {}

-- Size: Percent Trading
cme_globex_streamlined_sbe_v5_9.percent_trading.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Percent Trading
cme_globex_streamlined_sbe_v5_9.percent_trading.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Percent Trading
cme_globex_streamlined_sbe_v5_9.percent_trading.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local percent_trading = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then percent_trading = nil end

  return index, percent_trading
end

-- Dissect: Percent Trading
cme_globex_streamlined_sbe_v5_9.percent_trading.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.percent_trading, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.percent_trading.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.percent_trading.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.percent_trading.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Net Pct Chg: Number of entries in Market Data message

cme_globex_streamlined_sbe_v5_9.net_pct_chg = {}

-- Size: Net Pct Chg
cme_globex_streamlined_sbe_v5_9.net_pct_chg.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Net Pct Chg
cme_globex_streamlined_sbe_v5_9.net_pct_chg.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Net Pct Chg
cme_globex_streamlined_sbe_v5_9.net_pct_chg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local net_pct_chg = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then net_pct_chg = nil end

  return index, net_pct_chg
end

-- Dissect: Net Pct Chg
cme_globex_streamlined_sbe_v5_9.net_pct_chg.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.net_pct_chg, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.net_pct_chg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.net_pct_chg.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.net_pct_chg.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Net Chg Prev Day: Number of entries in Market Data message

cme_globex_streamlined_sbe_v5_9.net_chg_prev_day = {}

-- Size: Net Chg Prev Day
cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Net Chg Prev Day
cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Net Chg Prev Day
cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local net_chg_prev_day = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then net_chg_prev_day = nil end

  return index, net_chg_prev_day
end

-- Dissect: Net Chg Prev Day
cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.net_chg_prev_day, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Yield: Number of entries in Market Data message

cme_globex_streamlined_sbe_v5_9.yield = {}

-- Size: Yield
cme_globex_streamlined_sbe_v5_9.yield.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent.size

-- Display: Yield
cme_globex_streamlined_sbe_v5_9.yield.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Yield
cme_globex_streamlined_sbe_v5_9.yield.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_streamlined_sbe_v5_9.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local yield = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then yield = nil end

  return index, yield
end

-- Dissect: Yield
cme_globex_streamlined_sbe_v5_9.yield.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.yield, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.yield.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.yield.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.yield.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Indices Group: Number of entries in Market Data message

cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group = {}

-- Size: Incremental Refresh Indices Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.size =
  cme_globex_streamlined_sbe_v5_9.md_entry_type_indices.size + 
  cme_globex_streamlined_sbe_v5_9.rpt_seq.size + 
  cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.size + 
  cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.size + 
  cme_globex_streamlined_sbe_v5_9.symbol.size + 
  cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.size + 
  cme_globex_streamlined_sbe_v5_9.yield_type.size + 
  cme_globex_streamlined_sbe_v5_9.yield.size + 
  cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.size + 
  cme_globex_streamlined_sbe_v5_9.net_pct_chg.size + 
  cme_globex_streamlined_sbe_v5_9.percent_trading.size + 
  cme_globex_streamlined_sbe_v5_9.md_entry_code.size + 
  cme_globex_streamlined_sbe_v5_9.md_entry_date.size + 
  cme_globex_streamlined_sbe_v5_9.md_entry_time.size + 
  cme_globex_streamlined_sbe_v5_9.reference_id_50.size

-- Display: Incremental Refresh Indices Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Indices Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.fields = function(buffer, offset, packet, parent, incremental_refresh_indices_group_index)
  local index = offset

  -- Implicit Incremental Refresh Indices Group Index
  if incremental_refresh_indices_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_indices_group_index, incremental_refresh_indices_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type Indices: MDEntryTypeIndices
  index, md_entry_type_indices = cme_globex_streamlined_sbe_v5_9.md_entry_type_indices.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px Decimal: Struct of 2 fields
  index, md_entry_px_decimal = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Indices Open Close Settl Flag: Int8NULL
  index, indices_open_close_settl_flag = cme_globex_streamlined_sbe_v5_9.indices_open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Yield Type: String8
  index, yield_type = cme_globex_streamlined_sbe_v5_9.yield_type.dissect(buffer, index, packet, parent)

  -- Yield: Struct of 2 fields
  index, yield = cme_globex_streamlined_sbe_v5_9.yield.dissect(buffer, index, packet, parent)

  -- Net Chg Prev Day: Struct of 2 fields
  index, net_chg_prev_day = cme_globex_streamlined_sbe_v5_9.net_chg_prev_day.dissect(buffer, index, packet, parent)

  -- Net Pct Chg: Struct of 2 fields
  index, net_pct_chg = cme_globex_streamlined_sbe_v5_9.net_pct_chg.dissect(buffer, index, packet, parent)

  -- Percent Trading: Struct of 2 fields
  index, percent_trading = cme_globex_streamlined_sbe_v5_9.percent_trading.dissect(buffer, index, packet, parent)

  -- Md Entry Code: MDEntryCode
  index, md_entry_code = cme_globex_streamlined_sbe_v5_9.md_entry_code.dissect(buffer, index, packet, parent)

  -- Md Entry Date: Int32NULL
  index, md_entry_date = cme_globex_streamlined_sbe_v5_9.md_entry_date.dissect(buffer, index, packet, parent)

  -- Md Entry Time: Int32NULL
  index, md_entry_time = cme_globex_streamlined_sbe_v5_9.md_entry_time.dissect(buffer, index, packet, parent)

  -- Reference Id 50: StringLength50
  index, reference_id_50 = cme_globex_streamlined_sbe_v5_9.reference_id_50.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Indices Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_indices_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_indices_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.fields(buffer, offset, packet, parent, incremental_refresh_indices_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.fields(buffer, offset, packet, parent, incremental_refresh_indices_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Indices Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups = {}

-- Calculate size of: Incremental Refresh Indices Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local incremental_refresh_indices_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_indices_group_count * 176

  return index
end

-- Display: Incremental Refresh Indices Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Indices Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Indices Group
  for incremental_refresh_indices_group_index = 1, num_in_group_8 do
    index, incremental_refresh_indices_group = cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_group.dissect(buffer, index, packet, parent, incremental_refresh_indices_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Indices Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_indices_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Indices

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices = {}

-- Calculate size of: Md Incremental Refresh Indices
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_feed_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Indices
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Indices
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Md Feed Type: StringLength2
  index, md_feed_type = cme_globex_streamlined_sbe_v5_9.md_feed_type.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages Optional: uInt16NULL
  index, batch_total_messages_optional = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Indices Groups: Struct of 2 fields
  index, incremental_refresh_indices_groups = cme_globex_streamlined_sbe_v5_9.incremental_refresh_indices_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Indices
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_indices, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Indices Events Group: Number of repeating EventType entries.

cme_globex_streamlined_sbe_v5_9.indices_events_group = {}

-- Size: Indices Events Group
cme_globex_streamlined_sbe_v5_9.indices_events_group.size =
  cme_globex_streamlined_sbe_v5_9.event_type_indices.size + 
  cme_globex_streamlined_sbe_v5_9.event_time.size

-- Display: Indices Events Group
cme_globex_streamlined_sbe_v5_9.indices_events_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indices Events Group
cme_globex_streamlined_sbe_v5_9.indices_events_group.fields = function(buffer, offset, packet, parent, indices_events_group_index)
  local index = offset

  -- Implicit Indices Events Group Index
  if indices_events_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.indices_events_group_index, indices_events_group_index)
    tree.set_generated(iteration)
  end

  -- Event Type Indices: EventTypeIndices
  index, event_type_indices = cme_globex_streamlined_sbe_v5_9.event_type_indices.dissect(buffer, index, packet, parent)

  -- Event Time: uInt64
  index, event_time = cme_globex_streamlined_sbe_v5_9.event_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indices Events Group
cme_globex_streamlined_sbe_v5_9.indices_events_group.dissect = function(buffer, offset, packet, parent, indices_events_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.indices_events_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.indices_events_group.fields(buffer, offset, packet, parent, indices_events_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.indices_events_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.indices_events_group.fields(buffer, offset, packet, parent, indices_events_group_index)
  end
end

-- ***********************************************************************
-- Group Size Encoding: Repeating group dimensions

cme_globex_streamlined_sbe_v5_9.group_size_encoding = {}

-- Size: Group Size Encoding
cme_globex_streamlined_sbe_v5_9.group_size_encoding.size =
  cme_globex_streamlined_sbe_v5_9.block_length.size + 
  cme_globex_streamlined_sbe_v5_9.num_in_group.size

-- Display: Group Size Encoding
cme_globex_streamlined_sbe_v5_9.group_size_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size Encoding
cme_globex_streamlined_sbe_v5_9.group_size_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_streamlined_sbe_v5_9.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint16
  index, num_in_group = cme_globex_streamlined_sbe_v5_9.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size Encoding
cme_globex_streamlined_sbe_v5_9.group_size_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.group_size_encoding, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.group_size_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.group_size_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.group_size_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Indices Events Groups: NoEvents Block

cme_globex_streamlined_sbe_v5_9.indices_events_groups = {}

-- Calculate size of: Indices Events Groups
cme_globex_streamlined_sbe_v5_9.indices_events_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size_encoding.size

  -- Calculate field size from count
  local indices_events_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + indices_events_group_count * 9

  return index
end

-- Display: Indices Events Groups
cme_globex_streamlined_sbe_v5_9.indices_events_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indices Events Groups
cme_globex_streamlined_sbe_v5_9.indices_events_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = cme_globex_streamlined_sbe_v5_9.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Indices Events Group
  for indices_events_group_index = 1, num_in_group do
    index, indices_events_group = cme_globex_streamlined_sbe_v5_9.indices_events_group.dissect(buffer, index, packet, parent, indices_events_group_index)
  end

  return index
end

-- Dissect: Indices Events Groups
cme_globex_streamlined_sbe_v5_9.indices_events_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.indices_events_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.indices_events_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.indices_events_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.indices_events_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inst Attrib Group: Number of repeating InstrAttribType entries.

cme_globex_streamlined_sbe_v5_9.inst_attrib_group = {}

-- Size: Inst Attrib Group
cme_globex_streamlined_sbe_v5_9.inst_attrib_group.size =
  cme_globex_streamlined_sbe_v5_9.inst_attrib_type.size + 
  cme_globex_streamlined_sbe_v5_9.inst_attrib_value.size

-- Display: Inst Attrib Group
cme_globex_streamlined_sbe_v5_9.inst_attrib_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inst Attrib Group
cme_globex_streamlined_sbe_v5_9.inst_attrib_group.fields = function(buffer, offset, packet, parent, inst_attrib_group_index)
  local index = offset

  -- Implicit Inst Attrib Group Index
  if inst_attrib_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_group_index, inst_attrib_group_index)
    tree.set_generated(iteration)
  end

  -- Inst Attrib Type: uInt8
  index, inst_attrib_type = cme_globex_streamlined_sbe_v5_9.inst_attrib_type.dissect(buffer, index, packet, parent)

  -- Inst Attrib Value: String100
  index, inst_attrib_value = cme_globex_streamlined_sbe_v5_9.inst_attrib_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inst Attrib Group
cme_globex_streamlined_sbe_v5_9.inst_attrib_group.dissect = function(buffer, offset, packet, parent, inst_attrib_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.inst_attrib_group.fields(buffer, offset, packet, parent, inst_attrib_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.inst_attrib_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.inst_attrib_group.fields(buffer, offset, packet, parent, inst_attrib_group_index)
  end
end

-- ***********************************************************************
-- Inst Attrib Groups: NoInstAttrib Block

cme_globex_streamlined_sbe_v5_9.inst_attrib_groups = {}

-- Calculate size of: Inst Attrib Groups
cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size_encoding.size

  -- Calculate field size from count
  local inst_attrib_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + inst_attrib_group_count * 101

  return index
end

-- Display: Inst Attrib Groups
cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inst Attrib Groups
cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = cme_globex_streamlined_sbe_v5_9.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Inst Attrib Group
  for inst_attrib_group_index = 1, num_in_group do
    index, inst_attrib_group = cme_globex_streamlined_sbe_v5_9.inst_attrib_group.dissect(buffer, index, packet, parent, inst_attrib_group_index)
  end

  return index
end

-- Dissect: Inst Attrib Groups
cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.inst_attrib_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Definition Indices

cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices = {}

-- Calculate size of: Md Instrument Definition Indices
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.product.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.currency.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_update_action.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_feed_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.appl_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.indices_events_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Instrument Definition Indices
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Definition Indices
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Product: Int8
  index, product = cme_globex_streamlined_sbe_v5_9.product.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = cme_globex_streamlined_sbe_v5_9.currency.dissect(buffer, index, packet, parent)

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = cme_globex_streamlined_sbe_v5_9.security_update_action.dissect(buffer, index, packet, parent)

  -- Md Feed Type: StringLength2
  index, md_feed_type = cme_globex_streamlined_sbe_v5_9.md_feed_type.dissect(buffer, index, packet, parent)

  -- Appl Id: uInt16NULL
  index, appl_id = cme_globex_streamlined_sbe_v5_9.appl_id.dissect(buffer, index, packet, parent)

  -- Inst Attrib Groups: Struct of 2 fields
  index, inst_attrib_groups = cme_globex_streamlined_sbe_v5_9.inst_attrib_groups.dissect(buffer, index, packet, parent)

  -- Indices Events Groups: Struct of 2 fields
  index, indices_events_groups = cme_globex_streamlined_sbe_v5_9.indices_events_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Definition Indices
cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_instrument_definition_indices, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Request Related Sym Group: Specifies the number of repeating symbols specified.

cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group = {}

-- Calculate size of: Quote Request Related Sym Group
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.order_qty.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_26.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type_4.size

  index = index + cme_globex_streamlined_sbe_v5_9.quote_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.events_groups.size(buffer, offset + index)

  return index
end

-- Display: Quote Request Related Sym Group
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request Related Sym Group
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.fields = function(buffer, offset, packet, parent, quote_request_related_sym_group_index)
  local index = offset

  -- Implicit Quote Request Related Sym Group Index
  if quote_request_related_sym_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request_related_sym_group_index, quote_request_related_sym_group_index)
    tree.set_generated(iteration)
  end

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal32
  index, coupon_rate = cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect(buffer, index, packet, parent)

  -- Order Qty: uInt64NULL
  index, order_qty = cme_globex_streamlined_sbe_v5_9.order_qty.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Product Optional: uInt8NULL
  index, product_optional = cme_globex_streamlined_sbe_v5_9.product_optional.dissect(buffer, index, packet, parent)

  -- Security Group 26: StringLength26
  index, security_group_26 = cme_globex_streamlined_sbe_v5_9.security_group_26.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Security Type 4: String4
  index, security_type_4 = cme_globex_streamlined_sbe_v5_9.security_type_4.dissect(buffer, index, packet, parent)

  -- Quote Type: uInt8NULL
  index, quote_type = cme_globex_streamlined_sbe_v5_9.quote_type.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_streamlined_sbe_v5_9.events_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Request Related Sym Group
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.dissect = function(buffer, offset, packet, parent, quote_request_related_sym_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request_related_sym_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.fields(buffer, offset, packet, parent, quote_request_related_sym_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.fields(buffer, offset, packet, parent, quote_request_related_sym_group_index)
  end
end

-- ***********************************************************************
-- Quote Request Related Sym Groups: NoRelatedSym Block

cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups = {}

-- Calculate size of: Quote Request Related Sym Groups
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local quote_request_related_sym_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, quote_request_related_sym_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Quote Request Related Sym Groups
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request Related Sym Groups
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Quote Request Related Sym Group
  for quote_request_related_sym_group_index = 1, num_in_group_8 do
    index, quote_request_related_sym_group = cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_group.dissect(buffer, index, packet, parent, quote_request_related_sym_group_index)
  end

  return index
end

-- Dissect: Quote Request Related Sym Groups
cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request_related_sym_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Request

cme_globex_streamlined_sbe_v5_9.quote_request = {}

-- Calculate size of: Quote Request
cme_globex_streamlined_sbe_v5_9.quote_request.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.quote_req_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.size(buffer, offset + index)

  return index
end

-- Display: Quote Request
cme_globex_streamlined_sbe_v5_9.quote_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request
cme_globex_streamlined_sbe_v5_9.quote_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Quote Req Id: StringLength26
  index, quote_req_id = cme_globex_streamlined_sbe_v5_9.quote_req_id.dissect(buffer, index, packet, parent)

  -- Quote Request Related Sym Groups: Struct of 2 fields
  index, quote_request_related_sym_groups = cme_globex_streamlined_sbe_v5_9.quote_request_related_sym_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Request
cme_globex_streamlined_sbe_v5_9.quote_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.quote_request, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.quote_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.quote_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.quote_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Blocks Original Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group = {}

-- Calculate size of: Trade Blocks Original Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_update_action.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.number_of_orders.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.aggressor_side.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_12.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_sub_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_month_year.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange_4.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.size

  index = index + cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.price_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.trd_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.put_or_call.size

  index = index + cme_globex_streamlined_sbe_v5_9.strike_price.size

  index = index + cme_globex_streamlined_sbe_v5_9.restructuring_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.seniority.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_100.size

  index = index + cme_globex_streamlined_sbe_v5_9.strategy_link_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_ref_id.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Trade Blocks Original Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Original Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.fields = function(buffer, offset, packet, parent, trade_blocks_original_group_index)
  local index = offset

  -- Implicit Trade Blocks Original Group Index
  if trade_blocks_original_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_group_index, trade_blocks_original_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_streamlined_sbe_v5_9.md_update_action.dissect(buffer, index, packet, parent)

  -- Security Id: uInt64NULL
  index, security_id = cme_globex_streamlined_sbe_v5_9.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px Optional: PRICENULL
  index, md_entry_px_optional = cme_globex_streamlined_sbe_v5_9.md_entry_px_optional.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int32NULL
  index, number_of_orders = cme_globex_streamlined_sbe_v5_9.number_of_orders.dissect(buffer, index, packet, parent)

  -- Trade Id: Int32
  index, trade_id = cme_globex_streamlined_sbe_v5_9.trade_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_streamlined_sbe_v5_9.aggressor_side.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 12: String12
  index, security_group_12 = cme_globex_streamlined_sbe_v5_9.security_group_12.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Security Sub Type: StringLength2
  index, security_sub_type = cme_globex_streamlined_sbe_v5_9.security_sub_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_streamlined_sbe_v5_9.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Security Exchange 4: String4
  index, security_exchange_4 = cme_globex_streamlined_sbe_v5_9.security_exchange_4.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: String5
  index, unit_of_measure = cme_globex_streamlined_sbe_v5_9.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Currency 3: StringLen3
  index, unit_of_measure_currency_3 = cme_globex_streamlined_sbe_v5_9.unit_of_measure_currency_3.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Qty Optional: PRICENULL
  index, unit_of_measure_qty_optional = cme_globex_streamlined_sbe_v5_9.unit_of_measure_qty_optional.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Decimal32
  index, coupon_rate = cme_globex_streamlined_sbe_v5_9.coupon_rate.dissect(buffer, index, packet, parent)

  -- Price Type: uInt16NULL
  index, price_type = cme_globex_streamlined_sbe_v5_9.price_type.dissect(buffer, index, packet, parent)

  -- Trd Type: uInt8NULL
  index, trd_type = cme_globex_streamlined_sbe_v5_9.trd_type.dissect(buffer, index, packet, parent)

  -- Md Entry Id: StringLength26
  index, md_entry_id = cme_globex_streamlined_sbe_v5_9.md_entry_id.dissect(buffer, index, packet, parent)

  -- Put Or Call: uInt8NULL
  index, put_or_call = cme_globex_streamlined_sbe_v5_9.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: PRICENULL
  index, strike_price = cme_globex_streamlined_sbe_v5_9.strike_price.dissect(buffer, index, packet, parent)

  -- Restructuring Type: StringLength2
  index, restructuring_type = cme_globex_streamlined_sbe_v5_9.restructuring_type.dissect(buffer, index, packet, parent)

  -- Seniority: StringLength2
  index, seniority = cme_globex_streamlined_sbe_v5_9.seniority.dissect(buffer, index, packet, parent)

  -- Reference Id 100: String100
  index, reference_id_100 = cme_globex_streamlined_sbe_v5_9.reference_id_100.dissect(buffer, index, packet, parent)

  -- Strategy Link Id: StringLength26
  index, strategy_link_id = cme_globex_streamlined_sbe_v5_9.strategy_link_id.dissect(buffer, index, packet, parent)

  -- Leg Ref Id: StringLength17
  index, leg_ref_id = cme_globex_streamlined_sbe_v5_9.leg_ref_id.dissect(buffer, index, packet, parent)

  -- Trade Blocks Underlyings Groups: Struct of 2 fields
  index, trade_blocks_underlyings_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_underlyings_groups.dissect(buffer, index, packet, parent)

  -- Trade Blocks Party Ids Groups: Struct of 2 fields
  index, trade_blocks_party_ids_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_party_ids_groups.dissect(buffer, index, packet, parent)

  -- Trade Blocks Original Legs Groups: Struct of 2 fields
  index, trade_blocks_original_legs_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Blocks Original Group
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.dissect = function(buffer, offset, packet, parent, trade_blocks_original_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.fields(buffer, offset, packet, parent, trade_blocks_original_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.fields(buffer, offset, packet, parent, trade_blocks_original_group_index)
  end
end

-- ***********************************************************************
-- Trade Blocks Original Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups = {}

-- Calculate size of: Trade Blocks Original Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local trade_blocks_original_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, trade_blocks_original_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Trade Blocks Original Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Blocks Original Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Trade Blocks Original Group
  for trade_blocks_original_group_index = 1, num_in_group_8 do
    index, trade_blocks_original_group = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_group.dissect(buffer, index, packet, parent, trade_blocks_original_group_index)
  end

  return index
end

-- Dissect: Trade Blocks Original Groups
cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.trade_blocks_original_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Trade Blocks 340: MDIncrementalRefreshTradeBlocks

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340 = {}

-- Calculate size of: Md Incremental Refresh Trade Blocks 340
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Trade Blocks 340
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Trade Blocks 340
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages: uInt16
  index, batch_total_messages = cme_globex_streamlined_sbe_v5_9.batch_total_messages.dissect(buffer, index, packet, parent)

  -- Trade Blocks Original Groups: Struct of 2 fields
  index, trade_blocks_original_groups = cme_globex_streamlined_sbe_v5_9.trade_blocks_original_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Trade Blocks 340
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_trade_blocks_340, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Lines Of Text Group: Identifies number of lines of text body.

cme_globex_streamlined_sbe_v5_9.lines_of_text_group = {}

-- Size: Lines Of Text Group
cme_globex_streamlined_sbe_v5_9.lines_of_text_group.size =
  cme_globex_streamlined_sbe_v5_9.text_500.size

-- Display: Lines Of Text Group
cme_globex_streamlined_sbe_v5_9.lines_of_text_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Lines Of Text Group
cme_globex_streamlined_sbe_v5_9.lines_of_text_group.fields = function(buffer, offset, packet, parent, lines_of_text_group_index)
  local index = offset

  -- Implicit Lines Of Text Group Index
  if lines_of_text_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.lines_of_text_group_index, lines_of_text_group_index)
    tree.set_generated(iteration)
  end

  -- Text 500: StringLength500
  index, text_500 = cme_globex_streamlined_sbe_v5_9.text_500.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Lines Of Text Group
cme_globex_streamlined_sbe_v5_9.lines_of_text_group.dissect = function(buffer, offset, packet, parent, lines_of_text_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.lines_of_text_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.lines_of_text_group.fields(buffer, offset, packet, parent, lines_of_text_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.lines_of_text_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.lines_of_text_group.fields(buffer, offset, packet, parent, lines_of_text_group_index)
  end
end

-- ***********************************************************************
-- Lines Of Text Groups: NoLinesOfText Block

cme_globex_streamlined_sbe_v5_9.lines_of_text_groups = {}

-- Calculate size of: Lines Of Text Groups
cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local lines_of_text_group_count = buffer(offset + index - 1, 1):uint()
  index = index + lines_of_text_group_count * 500

  return index
end

-- Display: Lines Of Text Groups
cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Lines Of Text Groups
cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Lines Of Text Group
  for lines_of_text_group_index = 1, num_in_group_8 do
    index, lines_of_text_group = cme_globex_streamlined_sbe_v5_9.lines_of_text_group.dissect(buffer, index, packet, parent, lines_of_text_group_index)
  end

  return index
end

-- Dissect: Lines Of Text Groups
cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.lines_of_text_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- News Indices Related Sym Group: Specifies the number of repeating symbols specified.

cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group = {}

-- Size: News Indices Related Sym Group
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.size =
  cme_globex_streamlined_sbe_v5_9.symbol.size

-- Display: News Indices Related Sym Group
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Indices Related Sym Group
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.fields = function(buffer, offset, packet, parent, news_indices_related_sym_group_index)
  local index = offset

  -- Implicit News Indices Related Sym Group Index
  if news_indices_related_sym_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.news_indices_related_sym_group_index, news_indices_related_sym_group_index)
    tree.set_generated(iteration)
  end

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Indices Related Sym Group
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.dissect = function(buffer, offset, packet, parent, news_indices_related_sym_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.news_indices_related_sym_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.fields(buffer, offset, packet, parent, news_indices_related_sym_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.fields(buffer, offset, packet, parent, news_indices_related_sym_group_index)
  end
end

-- ***********************************************************************
-- News Indices Related Sym Groups: NoRelatedSym Block

cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups = {}

-- Calculate size of: News Indices Related Sym Groups
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local news_indices_related_sym_group_count = buffer(offset + index - 1, 1):uint()
  index = index + news_indices_related_sym_group_count * 50

  return index
end

-- Display: News Indices Related Sym Groups
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Indices Related Sym Groups
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: News Indices Related Sym Group
  for news_indices_related_sym_group_index = 1, num_in_group_8 do
    index, news_indices_related_sym_group = cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_group.dissect(buffer, index, packet, parent, news_indices_related_sym_group_index)
  end

  return index
end

-- Dissect: News Indices Related Sym Groups
cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.news_indices_related_sym_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md News Indices

cme_globex_streamlined_sbe_v5_9.md_news_indices = {}

-- Calculate size of: Md News Indices
cme_globex_streamlined_sbe_v5_9.md_news_indices.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.headline.size

  index = index + cme_globex_streamlined_sbe_v5_9.orig_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_feed_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.size(buffer, offset + index)

  return index
end

-- Display: Md News Indices
cme_globex_streamlined_sbe_v5_9.md_news_indices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md News Indices
cme_globex_streamlined_sbe_v5_9.md_news_indices.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Headline: StringLength50
  index, headline = cme_globex_streamlined_sbe_v5_9.headline.dissect(buffer, index, packet, parent)

  -- Orig Time: uInt64NULL
  index, orig_time = cme_globex_streamlined_sbe_v5_9.orig_time.dissect(buffer, index, packet, parent)

  -- Md Feed Type: StringLength2
  index, md_feed_type = cme_globex_streamlined_sbe_v5_9.md_feed_type.dissect(buffer, index, packet, parent)

  -- News Indices Related Sym Groups: Struct of 2 fields
  index, news_indices_related_sym_groups = cme_globex_streamlined_sbe_v5_9.news_indices_related_sym_groups.dissect(buffer, index, packet, parent)

  -- Lines Of Text Groups: Struct of 2 fields
  index, lines_of_text_groups = cme_globex_streamlined_sbe_v5_9.lines_of_text_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md News Indices
cme_globex_streamlined_sbe_v5_9.md_news_indices.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_news_indices, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_news_indices.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_news_indices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_news_indices.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Eris Related Instruments Group: Number of related instruments group

cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group = {}

-- Size: Incremental Refresh Eris Related Instruments Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.size =
  cme_globex_streamlined_sbe_v5_9.related_instrument_type.size + 
  cme_globex_streamlined_sbe_v5_9.related_symbol.size + 
  cme_globex_streamlined_sbe_v5_9.related_security_group.size

-- Display: Incremental Refresh Eris Related Instruments Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Eris Related Instruments Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.fields = function(buffer, offset, packet, parent, incremental_refresh_eris_related_instruments_group_index)
  local index = offset

  -- Implicit Incremental Refresh Eris Related Instruments Group Index
  if incremental_refresh_eris_related_instruments_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_related_instruments_group_index, incremental_refresh_eris_related_instruments_group_index)
    tree.set_generated(iteration)
  end

  -- Related Instrument Type: uInt8NULL
  index, related_instrument_type = cme_globex_streamlined_sbe_v5_9.related_instrument_type.dissect(buffer, index, packet, parent)

  -- Related Symbol: StringLength50
  index, related_symbol = cme_globex_streamlined_sbe_v5_9.related_symbol.dissect(buffer, index, packet, parent)

  -- Related Security Group: StringLength26
  index, related_security_group = cme_globex_streamlined_sbe_v5_9.related_security_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Eris Related Instruments Group
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_eris_related_instruments_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_related_instruments_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.fields(buffer, offset, packet, parent, incremental_refresh_eris_related_instruments_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.fields(buffer, offset, packet, parent, incremental_refresh_eris_related_instruments_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Eris Related Instruments Groups: NoRelatedInstruments Block

cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups = {}

-- Calculate size of: Incremental Refresh Eris Related Instruments Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local incremental_refresh_eris_related_instruments_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_eris_related_instruments_group_count * 77

  return index
end

-- Display: Incremental Refresh Eris Related Instruments Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Eris Related Instruments Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Eris Related Instruments Group
  for incremental_refresh_eris_related_instruments_group_index = 1, num_in_group_8 do
    index, incremental_refresh_eris_related_instruments_group = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_group.dissect(buffer, index, packet, parent, incremental_refresh_eris_related_instruments_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Eris Related Instruments Groups
cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.incremental_refresh_eris_related_instruments_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Reference Data Security Alt Id Group: Number of entries in AltID group.

cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group = {}

-- Size: Eris Reference Data Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.size =
  cme_globex_streamlined_sbe_v5_9.security_alt_id.size + 
  cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional.size

-- Display: Eris Reference Data Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Reference Data Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.fields = function(buffer, offset, packet, parent, eris_reference_data_security_alt_id_group_index)
  local index = offset

  -- Implicit Eris Reference Data Security Alt Id Group Index
  if eris_reference_data_security_alt_id_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_security_alt_id_group_index, eris_reference_data_security_alt_id_group_index)
    tree.set_generated(iteration)
  end

  -- Security Alt Id: StringLength26
  index, security_alt_id = cme_globex_streamlined_sbe_v5_9.security_alt_id.dissect(buffer, index, packet, parent)

  -- Security Alt Id Source Optional: charNULL
  index, security_alt_id_source_optional = cme_globex_streamlined_sbe_v5_9.security_alt_id_source_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Reference Data Security Alt Id Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.dissect = function(buffer, offset, packet, parent, eris_reference_data_security_alt_id_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_security_alt_id_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.fields(buffer, offset, packet, parent, eris_reference_data_security_alt_id_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.fields(buffer, offset, packet, parent, eris_reference_data_security_alt_id_group_index)
  end
end

-- ***********************************************************************
-- Eris Reference Data Security Alt Id Groups: NoSecurityAltID Block

cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups = {}

-- Calculate size of: Eris Reference Data Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_reference_data_security_alt_id_group_count = buffer(offset + index - 1, 1):uint()
  index = index + eris_reference_data_security_alt_id_group_count * 27

  return index
end

-- Display: Eris Reference Data Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Reference Data Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Reference Data Security Alt Id Group
  for eris_reference_data_security_alt_id_group_index = 1, num_in_group_8 do
    index, eris_reference_data_security_alt_id_group = cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_group.dissect(buffer, index, packet, parent, eris_reference_data_security_alt_id_group_index)
  end

  return index
end

-- Dissect: Eris Reference Data Security Alt Id Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_security_alt_id_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Final Settlement Futures Price: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price = {}

-- Size: Final Settlement Futures Price
cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Final Settlement Futures Price
cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Final Settlement Futures Price
cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local final_settlement_futures_price = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then final_settlement_futures_price = nil end

  return index, final_settlement_futures_price
end

-- Dissect: Final Settlement Futures Price
cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.final_settlement_futures_price, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settlement Npv: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.settlement_npv = {}

-- Size: Settlement Npv
cme_globex_streamlined_sbe_v5_9.settlement_npv.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Settlement Npv
cme_globex_streamlined_sbe_v5_9.settlement_npv.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Settlement Npv
cme_globex_streamlined_sbe_v5_9.settlement_npv.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local settlement_npv = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then settlement_npv = nil end

  return index, settlement_npv
end

-- Dissect: Settlement Npv
cme_globex_streamlined_sbe_v5_9.settlement_npv.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.settlement_npv, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.settlement_npv.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.settlement_npv.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.settlement_npv.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- D V 01: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.d_v_01 = {}

-- Size: D V 01
cme_globex_streamlined_sbe_v5_9.d_v_01.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: D V 01
cme_globex_streamlined_sbe_v5_9.d_v_01.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: D V 01
cme_globex_streamlined_sbe_v5_9.d_v_01.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local d_v_01 = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then d_v_01 = nil end

  return index, d_v_01
end

-- Dissect: D V 01
cme_globex_streamlined_sbe_v5_9.d_v_01.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.d_v_01, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.d_v_01.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.d_v_01.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.d_v_01.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- P V 01: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.p_v_01 = {}

-- Size: P V 01
cme_globex_streamlined_sbe_v5_9.p_v_01.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: P V 01
cme_globex_streamlined_sbe_v5_9.p_v_01.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: P V 01
cme_globex_streamlined_sbe_v5_9.p_v_01.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local p_v_01 = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then p_v_01 = nil end

  return index, p_v_01
end

-- Dissect: P V 01
cme_globex_streamlined_sbe_v5_9.p_v_01.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.p_v_01, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.p_v_01.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.p_v_01.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.p_v_01.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Contract Multiplier: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier = {}

-- Size: Leg Contract Multiplier
cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Leg Contract Multiplier
cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Leg Contract Multiplier
cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local leg_contract_multiplier = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then leg_contract_multiplier = nil end

  return index, leg_contract_multiplier
end

-- Dissect: Leg Contract Multiplier
cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_contract_multiplier, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Previous Eris Pai: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.previous_eris_pai = {}

-- Size: Previous Eris Pai
cme_globex_streamlined_sbe_v5_9.previous_eris_pai.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Previous Eris Pai
cme_globex_streamlined_sbe_v5_9.previous_eris_pai.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Previous Eris Pai
cme_globex_streamlined_sbe_v5_9.previous_eris_pai.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local previous_eris_pai = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then previous_eris_pai = nil end

  return index, previous_eris_pai
end

-- Dissect: Previous Eris Pai
cme_globex_streamlined_sbe_v5_9.previous_eris_pai.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.previous_eris_pai, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.previous_eris_pai.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.previous_eris_pai.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.previous_eris_pai.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Next Floating Payment Amount: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount = {}

-- Size: Next Floating Payment Amount
cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Next Floating Payment Amount
cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Next Floating Payment Amount
cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local next_floating_payment_amount = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then next_floating_payment_amount = nil end

  return index, next_floating_payment_amount
end

-- Dissect: Next Floating Payment Amount
cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.next_floating_payment_amount, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Next Fixed Payment Amount: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount = {}

-- Size: Next Fixed Payment Amount
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Next Fixed Payment Amount
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Next Fixed Payment Amount
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local next_fixed_payment_amount = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then next_fixed_payment_amount = nil end

  return index, next_fixed_payment_amount
end

-- Dissect: Next Fixed Payment Amount
cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.next_fixed_payment_amount, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Floating Payment: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.floating_payment = {}

-- Size: Floating Payment
cme_globex_streamlined_sbe_v5_9.floating_payment.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Floating Payment
cme_globex_streamlined_sbe_v5_9.floating_payment.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Floating Payment
cme_globex_streamlined_sbe_v5_9.floating_payment.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local floating_payment = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then floating_payment = nil end

  return index, floating_payment
end

-- Dissect: Floating Payment
cme_globex_streamlined_sbe_v5_9.floating_payment.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.floating_payment, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.floating_payment.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.floating_payment.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.floating_payment.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fixed Payment: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.fixed_payment = {}

-- Size: Fixed Payment
cme_globex_streamlined_sbe_v5_9.fixed_payment.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Fixed Payment
cme_globex_streamlined_sbe_v5_9.fixed_payment.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Fixed Payment
cme_globex_streamlined_sbe_v5_9.fixed_payment.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local fixed_payment = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then fixed_payment = nil end

  return index, fixed_payment
end

-- Dissect: Fixed Payment
cme_globex_streamlined_sbe_v5_9.fixed_payment.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.fixed_payment, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.fixed_payment.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.fixed_payment.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.fixed_payment.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Min Price Increment Optional: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.min_price_increment_optional = {}

-- Size: Min Price Increment Optional
cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Min Price Increment Optional
cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Min Price Increment Optional
cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local min_price_increment_optional = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then min_price_increment_optional = nil end

  return index, min_price_increment_optional
end

-- Dissect: Min Price Increment Optional
cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.min_price_increment_optional, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fed Funds Rate: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.fed_funds_rate = {}

-- Size: Fed Funds Rate
cme_globex_streamlined_sbe_v5_9.fed_funds_rate.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Fed Funds Rate
cme_globex_streamlined_sbe_v5_9.fed_funds_rate.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Fed Funds Rate
cme_globex_streamlined_sbe_v5_9.fed_funds_rate.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local fed_funds_rate = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then fed_funds_rate = nil end

  return index, fed_funds_rate
end

-- Dissect: Fed Funds Rate
cme_globex_streamlined_sbe_v5_9.fed_funds_rate.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.fed_funds_rate, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.fed_funds_rate.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.fed_funds_rate.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.fed_funds_rate.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Pai: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.eris_pai = {}

-- Size: Eris Pai
cme_globex_streamlined_sbe_v5_9.eris_pai.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Eris Pai
cme_globex_streamlined_sbe_v5_9.eris_pai.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Eris Pai
cme_globex_streamlined_sbe_v5_9.eris_pai.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local eris_pai = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then eris_pai = nil end

  return index, eris_pai
end

-- Dissect: Eris Pai
cme_globex_streamlined_sbe_v5_9.eris_pai.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_pai, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.eris_pai.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_pai.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_pai.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Daily Incremental Eris Pai: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai = {}

-- Size: Daily Incremental Eris Pai
cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Daily Incremental Eris Pai
cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Daily Incremental Eris Pai
cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local daily_incremental_eris_pai = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then daily_incremental_eris_pai = nil end

  return index, daily_incremental_eris_pai
end

-- Dissect: Daily Incremental Eris Pai
cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.daily_incremental_eris_pai, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Accrued Coupons: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.accrued_coupons = {}

-- Size: Accrued Coupons
cme_globex_streamlined_sbe_v5_9.accrued_coupons.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Accrued Coupons
cme_globex_streamlined_sbe_v5_9.accrued_coupons.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Accrued Coupons
cme_globex_streamlined_sbe_v5_9.accrued_coupons.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local accrued_coupons = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then accrued_coupons = nil end

  return index, accrued_coupons
end

-- Dissect: Accrued Coupons
cme_globex_streamlined_sbe_v5_9.accrued_coupons.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.accrued_coupons, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.accrued_coupons.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.accrued_coupons.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.accrued_coupons.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Npv: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.npv = {}

-- Size: Npv
cme_globex_streamlined_sbe_v5_9.npv.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Npv
cme_globex_streamlined_sbe_v5_9.npv.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Npv
cme_globex_streamlined_sbe_v5_9.npv.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local npv = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then npv = nil end

  return index, npv
end

-- Dissect: Npv
cme_globex_streamlined_sbe_v5_9.npv.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.npv, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.npv.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.npv.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.npv.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Float Npv: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.float_npv = {}

-- Size: Float Npv
cme_globex_streamlined_sbe_v5_9.float_npv.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Float Npv
cme_globex_streamlined_sbe_v5_9.float_npv.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Float Npv
cme_globex_streamlined_sbe_v5_9.float_npv.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local float_npv = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then float_npv = nil end

  return index, float_npv
end

-- Dissect: Float Npv
cme_globex_streamlined_sbe_v5_9.float_npv.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.float_npv, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.float_npv.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.float_npv.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.float_npv.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fixed Npv: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.fixed_npv = {}

-- Size: Fixed Npv
cme_globex_streamlined_sbe_v5_9.fixed_npv.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Fixed Npv
cme_globex_streamlined_sbe_v5_9.fixed_npv.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Fixed Npv
cme_globex_streamlined_sbe_v5_9.fixed_npv.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local fixed_npv = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then fixed_npv = nil end

  return index, fixed_npv
end

-- Dissect: Fixed Npv
cme_globex_streamlined_sbe_v5_9.fixed_npv.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.fixed_npv, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.fixed_npv.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.fixed_npv.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.fixed_npv.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Purchase Rate: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.leg_purchase_rate = {}

-- Size: Leg Purchase Rate
cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Leg Purchase Rate
cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Leg Purchase Rate
cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local leg_purchase_rate = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then leg_purchase_rate = nil end

  return index, leg_purchase_rate
end

-- Dissect: Leg Purchase Rate
cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.leg_purchase_rate, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fair Coupon Pct: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.fair_coupon_pct = {}

-- Size: Fair Coupon Pct
cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Fair Coupon Pct
cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Fair Coupon Pct
cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local fair_coupon_pct = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then fair_coupon_pct = nil end

  return index, fair_coupon_pct
end

-- Dissect: Fair Coupon Pct
cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.fair_coupon_pct, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Coupon Rate Optional: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.coupon_rate_optional = {}

-- Size: Coupon Rate Optional
cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.size =
  cme_globex_streamlined_sbe_v5_9.mantissa_32.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Coupon Rate Optional
cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Coupon Rate Optional
cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa 32: int32
  index, mantissa_32 = cme_globex_streamlined_sbe_v5_9.mantissa_32.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local coupon_rate_optional = mantissa_32 * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa_32 == 2147483647 then coupon_rate_optional = nil end

  return index, coupon_rate_optional
end

-- Dissect: Coupon Rate Optional
cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.coupon_rate_optional, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cal Fut Px Optional: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional = {}

-- Size: Cal Fut Px Optional
cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Cal Fut Px Optional
cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Cal Fut Px Optional
cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local cal_fut_px_optional = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then cal_fut_px_optional = nil end

  return index, cal_fut_px_optional
end

-- Dissect: Cal Fut Px Optional
cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.cal_fut_px_optional, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settl Price Type: SettlPriceType bit set

cme_globex_streamlined_sbe_v5_9.settl_price_type = {}

-- Size: Settl Price Type
cme_globex_streamlined_sbe_v5_9.settl_price_type.size = 1

-- Parse: Settl Price Type
cme_globex_streamlined_sbe_v5_9.settl_price_type.parse = TvbRange.le_uint

-- Display: Settl Price Type
cme_globex_streamlined_sbe_v5_9.settl_price_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Final Daily flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Final Daily"
  end
  -- Is Actual flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Actual"
  end
  -- Is Rounded flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Rounded"
  end
  -- Is Null Value flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Null Value"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Settl Price Type
cme_globex_streamlined_sbe_v5_9.settl_price_type.bits = function(range, value, packet, parent)

  -- Final Daily: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.final_daily, range, value)

  -- Actual: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.actual, range, value)

  -- Rounded: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.rounded, range, value)

  -- Reserved 4 To 7: 4 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.reserved_4_to_7, range, value)

  -- Null Value: 1 Bit
  tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.null_value, range, value)
end

-- Dissect: Settl Price Type
cme_globex_streamlined_sbe_v5_9.settl_price_type.dissect = function(buffer, offset, packet, parent)
  local size = cme_globex_streamlined_sbe_v5_9.settl_price_type.size
  local range = buffer(offset, size)
  local value = cme_globex_streamlined_sbe_v5_9.settl_price_type.parse(range)
  local display = cme_globex_streamlined_sbe_v5_9.settl_price_type.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.settl_price_type, range, display)

  if show.structs then
    cme_globex_streamlined_sbe_v5_9.settl_price_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Md Entry Px Decimal Optional: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional = {}

-- Size: Md Entry Px Decimal Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.size =
  cme_globex_streamlined_sbe_v5_9.mantissa.size + 
  cme_globex_streamlined_sbe_v5_9.exponent_optional.size

-- Display: Md Entry Px Decimal Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Md Entry Px Decimal Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_streamlined_sbe_v5_9.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent Optional: int8
  index, exponent_optional = cme_globex_streamlined_sbe_v5_9.exponent_optional.dissect(buffer, index, packet, parent)

  -- Composite value
  local md_entry_px_decimal_optional = mantissa:tonumber() * 10 ^ exponent_optional

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0xFFFFFFFF, 0x7FFFFFFF) then md_entry_px_decimal_optional = nil end

  return index, md_entry_px_decimal_optional
end

-- Dissect: Md Entry Px Decimal Optional
cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_entry_px_decimal_optional, buffer(offset, 0))
    local index, value = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eris Reference Data Group: Number of entries in Market Data message.

cme_globex_streamlined_sbe_v5_9.eris_reference_data_group = {}

-- Calculate size of: Eris Reference Data Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.md_update_action_char.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.rpt_seq.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.size

  index = index + cme_globex_streamlined_sbe_v5_9.settl_price_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.reference_id_50.size

  index = index + cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.symbol.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_group_26.size

  index = index + cme_globex_streamlined_sbe_v5_9.product_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_type.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_exchange.size

  index = index + cme_globex_streamlined_sbe_v5_9.maturity_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.trade_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.fixed_npv.size

  index = index + cme_globex_streamlined_sbe_v5_9.float_npv.size

  index = index + cme_globex_streamlined_sbe_v5_9.npv.size

  index = index + cme_globex_streamlined_sbe_v5_9.accrued_coupons.size

  index = index + cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_pai.size

  index = index + cme_globex_streamlined_sbe_v5_9.fed_funds_rate.size

  index = index + cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.fixed_payment.size

  index = index + cme_globex_streamlined_sbe_v5_9.floating_payment.size

  index = index + cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.size

  index = index + cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.size

  index = index + cme_globex_streamlined_sbe_v5_9.trading_reference_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.previous_eris_pai.size

  index = index + cme_globex_streamlined_sbe_v5_9.fed_funds_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.accrual_days.size

  index = index + cme_globex_streamlined_sbe_v5_9.nominal.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_credit_rating.size

  index = index + cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.size

  index = index + cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.size

  index = index + cme_globex_streamlined_sbe_v5_9.p_v_01.size

  index = index + cme_globex_streamlined_sbe_v5_9.d_v_01.size

  index = index + cme_globex_streamlined_sbe_v5_9.settlement_npv.size

  index = index + cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.size

  index = index + cme_globex_streamlined_sbe_v5_9.security_description.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.size(buffer, offset + index)

  index = index + cme_globex_streamlined_sbe_v5_9.events_groups.size(buffer, offset + index)

  return index
end

-- Display: Eris Reference Data Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Reference Data Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.fields = function(buffer, offset, packet, parent, eris_reference_data_group_index)
  local index = offset

  -- Implicit Eris Reference Data Group Index
  if eris_reference_data_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_group_index, eris_reference_data_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action Char: CHAR
  index, md_update_action_char = cme_globex_streamlined_sbe_v5_9.md_update_action_char.dissect(buffer, index, packet, parent)

  -- Md Entry Type: CHAR
  index, md_entry_type = cme_globex_streamlined_sbe_v5_9.md_entry_type.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cme_globex_streamlined_sbe_v5_9.rpt_seq.dissect(buffer, index, packet, parent)

  -- Md Entry Px Decimal Optional: Struct of 2 fields
  index, md_entry_px_decimal_optional = cme_globex_streamlined_sbe_v5_9.md_entry_px_decimal_optional.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: uInt8NULL
  index, open_close_settl_flag = cme_globex_streamlined_sbe_v5_9.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 5 fields
  index, settl_price_type = cme_globex_streamlined_sbe_v5_9.settl_price_type.dissect(buffer, index, packet, parent)

  -- Cal Fut Px Optional: Struct of 2 fields
  index, cal_fut_px_optional = cme_globex_streamlined_sbe_v5_9.cal_fut_px_optional.dissect(buffer, index, packet, parent)

  -- Reference Id 50: StringLength50
  index, reference_id_50 = cme_globex_streamlined_sbe_v5_9.reference_id_50.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: uInt64NULL
  index, md_entry_size_optional = cme_globex_streamlined_sbe_v5_9.md_entry_size_optional.dissect(buffer, index, packet, parent)

  -- Symbol: StringLength50
  index, symbol = cme_globex_streamlined_sbe_v5_9.symbol.dissect(buffer, index, packet, parent)

  -- Security Group 26: StringLength26
  index, security_group_26 = cme_globex_streamlined_sbe_v5_9.security_group_26.dissect(buffer, index, packet, parent)

  -- Product Optional: uInt8NULL
  index, product_optional = cme_globex_streamlined_sbe_v5_9.product_optional.dissect(buffer, index, packet, parent)

  -- Security Type: StringLength9
  index, security_type = cme_globex_streamlined_sbe_v5_9.security_type.dissect(buffer, index, packet, parent)

  -- Security Exchange: SecurityExchange
  index, security_exchange = cme_globex_streamlined_sbe_v5_9.security_exchange.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = cme_globex_streamlined_sbe_v5_9.maturity_date.dissect(buffer, index, packet, parent)

  -- Coupon Rate Optional: Struct of 2 fields
  index, coupon_rate_optional = cme_globex_streamlined_sbe_v5_9.coupon_rate_optional.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = cme_globex_streamlined_sbe_v5_9.trade_date.dissect(buffer, index, packet, parent)

  -- Fair Coupon Pct: Struct of 2 fields
  index, fair_coupon_pct = cme_globex_streamlined_sbe_v5_9.fair_coupon_pct.dissect(buffer, index, packet, parent)

  -- Leg Purchase Rate: Struct of 2 fields
  index, leg_purchase_rate = cme_globex_streamlined_sbe_v5_9.leg_purchase_rate.dissect(buffer, index, packet, parent)

  -- Fixed Npv: Struct of 2 fields
  index, fixed_npv = cme_globex_streamlined_sbe_v5_9.fixed_npv.dissect(buffer, index, packet, parent)

  -- Float Npv: Struct of 2 fields
  index, float_npv = cme_globex_streamlined_sbe_v5_9.float_npv.dissect(buffer, index, packet, parent)

  -- Npv: Struct of 2 fields
  index, npv = cme_globex_streamlined_sbe_v5_9.npv.dissect(buffer, index, packet, parent)

  -- Accrued Coupons: Struct of 2 fields
  index, accrued_coupons = cme_globex_streamlined_sbe_v5_9.accrued_coupons.dissect(buffer, index, packet, parent)

  -- Daily Incremental Eris Pai: Struct of 2 fields
  index, daily_incremental_eris_pai = cme_globex_streamlined_sbe_v5_9.daily_incremental_eris_pai.dissect(buffer, index, packet, parent)

  -- Eris Pai: Struct of 2 fields
  index, eris_pai = cme_globex_streamlined_sbe_v5_9.eris_pai.dissect(buffer, index, packet, parent)

  -- Fed Funds Rate: Struct of 2 fields
  index, fed_funds_rate = cme_globex_streamlined_sbe_v5_9.fed_funds_rate.dissect(buffer, index, packet, parent)

  -- Min Price Increment Optional: Struct of 2 fields
  index, min_price_increment_optional = cme_globex_streamlined_sbe_v5_9.min_price_increment_optional.dissect(buffer, index, packet, parent)

  -- Fixed Payment: Struct of 2 fields
  index, fixed_payment = cme_globex_streamlined_sbe_v5_9.fixed_payment.dissect(buffer, index, packet, parent)

  -- Floating Payment: Struct of 2 fields
  index, floating_payment = cme_globex_streamlined_sbe_v5_9.floating_payment.dissect(buffer, index, packet, parent)

  -- Next Fixed Payment Date: LocalMktDate
  index, next_fixed_payment_date = cme_globex_streamlined_sbe_v5_9.next_fixed_payment_date.dissect(buffer, index, packet, parent)

  -- Next Fixed Payment Amount: Struct of 2 fields
  index, next_fixed_payment_amount = cme_globex_streamlined_sbe_v5_9.next_fixed_payment_amount.dissect(buffer, index, packet, parent)

  -- Next Floating Payment Amount: Struct of 2 fields
  index, next_floating_payment_amount = cme_globex_streamlined_sbe_v5_9.next_floating_payment_amount.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_streamlined_sbe_v5_9.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Previous Eris Pai: Struct of 2 fields
  index, previous_eris_pai = cme_globex_streamlined_sbe_v5_9.previous_eris_pai.dissect(buffer, index, packet, parent)

  -- Fed Funds Date: LocalMktDate
  index, fed_funds_date = cme_globex_streamlined_sbe_v5_9.fed_funds_date.dissect(buffer, index, packet, parent)

  -- Accrual Days: uInt32NULL
  index, accrual_days = cme_globex_streamlined_sbe_v5_9.accrual_days.dissect(buffer, index, packet, parent)

  -- Nominal: uInt64NULL
  index, nominal = cme_globex_streamlined_sbe_v5_9.nominal.dissect(buffer, index, packet, parent)

  -- Leg Credit Rating: StringLength6
  index, leg_credit_rating = cme_globex_streamlined_sbe_v5_9.leg_credit_rating.dissect(buffer, index, packet, parent)

  -- Leg Contract Multiplier: Struct of 2 fields
  index, leg_contract_multiplier = cme_globex_streamlined_sbe_v5_9.leg_contract_multiplier.dissect(buffer, index, packet, parent)

  -- Next Floating Payment Date: LocalMktDate
  index, next_floating_payment_date = cme_globex_streamlined_sbe_v5_9.next_floating_payment_date.dissect(buffer, index, packet, parent)

  -- P V 01: Struct of 2 fields
  index, p_v_01 = cme_globex_streamlined_sbe_v5_9.p_v_01.dissect(buffer, index, packet, parent)

  -- D V 01: Struct of 2 fields
  index, d_v_01 = cme_globex_streamlined_sbe_v5_9.d_v_01.dissect(buffer, index, packet, parent)

  -- Settlement Npv: Struct of 2 fields
  index, settlement_npv = cme_globex_streamlined_sbe_v5_9.settlement_npv.dissect(buffer, index, packet, parent)

  -- Final Settlement Futures Price: Struct of 2 fields
  index, final_settlement_futures_price = cme_globex_streamlined_sbe_v5_9.final_settlement_futures_price.dissect(buffer, index, packet, parent)

  -- Security Description: String30
  index, security_description = cme_globex_streamlined_sbe_v5_9.security_description.dissect(buffer, index, packet, parent)

  -- Eris Reference Data Security Alt Id Groups: Struct of 2 fields
  index, eris_reference_data_security_alt_id_groups = cme_globex_streamlined_sbe_v5_9.eris_reference_data_security_alt_id_groups.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Eris Related Instruments Groups: Struct of 2 fields
  index, incremental_refresh_eris_related_instruments_groups = cme_globex_streamlined_sbe_v5_9.incremental_refresh_eris_related_instruments_groups.dissect(buffer, index, packet, parent)

  -- Events Groups: Struct of 2 fields
  index, events_groups = cme_globex_streamlined_sbe_v5_9.events_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eris Reference Data Group
cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.dissect = function(buffer, offset, packet, parent, eris_reference_data_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_group, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.fields(buffer, offset, packet, parent, eris_reference_data_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.fields(buffer, offset, packet, parent, eris_reference_data_group_index)
  end
end

-- ***********************************************************************
-- Eris Reference Data Groups: NoMDEntries Block

cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups = {}

-- Calculate size of: Eris Reference Data Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.group_size.size

  -- Calculate field size from count
  local eris_reference_data_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, eris_reference_data_group_count do
    index = index + cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Eris Reference Data Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eris Reference Data Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_streamlined_sbe_v5_9.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group 8
  local num_in_group_8 = buffer(index - 1, 1):uint()

  -- Repeating: Eris Reference Data Group
  for eris_reference_data_group_index = 1, num_in_group_8 do
    index, eris_reference_data_group = cme_globex_streamlined_sbe_v5_9.eris_reference_data_group.dissect(buffer, index, packet, parent, eris_reference_data_group_index)
  end

  return index
end

-- Dissect: Eris Reference Data Groups
cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.eris_reference_data_groups, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Eris Reference Data And Daily Statistics

cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics = {}

-- Calculate size of: Md Incremental Refresh Eris Reference Data And Daily Statistics
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.transact_time.size

  index = index + cme_globex_streamlined_sbe_v5_9.match_event_indicator.size

  index = index + cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.size

  index = index + cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Eris Reference Data And Daily Statistics
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Eris Reference Data And Daily Statistics
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_streamlined_sbe_v5_9.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 8 fields
  index, match_event_indicator = cme_globex_streamlined_sbe_v5_9.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Batch Total Messages Optional: uInt16NULL
  index, batch_total_messages_optional = cme_globex_streamlined_sbe_v5_9.batch_total_messages_optional.dissect(buffer, index, packet, parent)

  -- Eris Reference Data Groups: Struct of 2 fields
  index, eris_reference_data_groups = cme_globex_streamlined_sbe_v5_9.eris_reference_data_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Eris Reference Data And Daily Statistics
cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.md_incremental_refresh_eris_reference_data_and_daily_statistics, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Logout

cme_globex_streamlined_sbe_v5_9.admin_logout = {}

-- Size: Admin Logout
cme_globex_streamlined_sbe_v5_9.admin_logout.size =
  cme_globex_streamlined_sbe_v5_9.text.size

-- Display: Admin Logout
cme_globex_streamlined_sbe_v5_9.admin_logout.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Admin Logout
cme_globex_streamlined_sbe_v5_9.admin_logout.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text: Text
  index, text = cme_globex_streamlined_sbe_v5_9.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Admin Logout
cme_globex_streamlined_sbe_v5_9.admin_logout.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.admin_logout, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.admin_logout.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.admin_logout.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.admin_logout.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Login

cme_globex_streamlined_sbe_v5_9.admin_login = {}

-- Size: Admin Login
cme_globex_streamlined_sbe_v5_9.admin_login.size =
  cme_globex_streamlined_sbe_v5_9.heart_bt_int.size

-- Display: Admin Login
cme_globex_streamlined_sbe_v5_9.admin_login.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Admin Login
cme_globex_streamlined_sbe_v5_9.admin_login.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Heart Bt Int: Int8
  index, heart_bt_int = cme_globex_streamlined_sbe_v5_9.heart_bt_int.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Admin Login
cme_globex_streamlined_sbe_v5_9.admin_login.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.admin_login, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.admin_login.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.admin_login.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.admin_login.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Heartbeat

cme_globex_streamlined_sbe_v5_9.admin_heartbeat = {}

-- Display: Admin Heartbeat
cme_globex_streamlined_sbe_v5_9.admin_heartbeat.display = function(packet, parent, length)
  return "Admin Heartbeat"
end


-- Dissect: Admin Heartbeat
cme_globex_streamlined_sbe_v5_9.admin_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cme_globex_streamlined_sbe_v5_9.admin_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

cme_globex_streamlined_sbe_v5_9.payload = {}

-- Dispatch: Payload
cme_globex_streamlined_sbe_v5_9.payload.dispatch = {
  [312] = cme_globex_streamlined_sbe_v5_9.admin_heartbeat.dissect,
  [315] = cme_globex_streamlined_sbe_v5_9.admin_login.dissect,
  [316] = cme_globex_streamlined_sbe_v5_9.admin_logout.dissect,
  [333] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_reference_data_and_daily_statistics.dissect,
  [339] = cme_globex_streamlined_sbe_v5_9.md_news_indices.dissect,
  [340] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_340.dissect,
  [345] = cme_globex_streamlined_sbe_v5_9.quote_request.dissect,
  [347] = cme_globex_streamlined_sbe_v5_9.md_instrument_definition_indices.dissect,
  [348] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_indices.dissect,
  [349] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_349.dissect,
  [351] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_351.dissect,
  [353] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_eris_353.dissect,
  [356] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_356.dissect,
  [363] = cme_globex_streamlined_sbe_v5_9.md_instrument_definition_eris.dissect,
  [365] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_trade_blocks_365.dissect,
  [366] = cme_globex_streamlined_sbe_v5_9.md_incremental_refresh_ot_c_366.dissect,
}

-- Dissect: Payload
cme_globex_streamlined_sbe_v5_9.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cme_globex_streamlined_sbe_v5_9.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Simple Binary Header: Template ID and length of message root

cme_globex_streamlined_sbe_v5_9.simple_binary_header = {}

-- Size: Simple Binary Header
cme_globex_streamlined_sbe_v5_9.simple_binary_header.size =
  cme_globex_streamlined_sbe_v5_9.block_length.size + 
  cme_globex_streamlined_sbe_v5_9.template_id.size + 
  cme_globex_streamlined_sbe_v5_9.schema_id.size + 
  cme_globex_streamlined_sbe_v5_9.version.size

-- Display: Simple Binary Header
cme_globex_streamlined_sbe_v5_9.simple_binary_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Binary Header
cme_globex_streamlined_sbe_v5_9.simple_binary_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_streamlined_sbe_v5_9.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = cme_globex_streamlined_sbe_v5_9.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = cme_globex_streamlined_sbe_v5_9.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = cme_globex_streamlined_sbe_v5_9.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Binary Header
cme_globex_streamlined_sbe_v5_9.simple_binary_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.simple_binary_header, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.simple_binary_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.simple_binary_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.simple_binary_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header: Message Size followed by the Simple Binary Header

cme_globex_streamlined_sbe_v5_9.message_header = {}

-- Size: Message Header
cme_globex_streamlined_sbe_v5_9.message_header.size =
  cme_globex_streamlined_sbe_v5_9.message_size.size + 
  cme_globex_streamlined_sbe_v5_9.simple_binary_header.size

-- Display: Message Header
cme_globex_streamlined_sbe_v5_9.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cme_globex_streamlined_sbe_v5_9.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = cme_globex_streamlined_sbe_v5_9.message_size.dissect(buffer, index, packet, parent)

  -- Simple Binary Header: Struct of 4 fields
  index, simple_binary_header = cme_globex_streamlined_sbe_v5_9.simple_binary_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cme_globex_streamlined_sbe_v5_9.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.message_header, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Message: Cme Market Data Message

cme_globex_streamlined_sbe_v5_9.tcp_message = {}

-- Calculate size of: Tcp Message
cme_globex_streamlined_sbe_v5_9.tcp_message.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_streamlined_sbe_v5_9.message_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 6, 2):le_uint()
  index = index + cme_globex_streamlined_sbe_v5_9.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Tcp Message
cme_globex_streamlined_sbe_v5_9.tcp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Message
cme_globex_streamlined_sbe_v5_9.tcp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_streamlined_sbe_v5_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 16 branches
  index = cme_globex_streamlined_sbe_v5_9.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Tcp Message
cme_globex_streamlined_sbe_v5_9.tcp_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.tcp_message, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.tcp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.tcp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.tcp_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Technical Header: Cme Technical Header

cme_globex_streamlined_sbe_v5_9.technical_header = {}

-- Size: Technical Header
cme_globex_streamlined_sbe_v5_9.technical_header.size =
  cme_globex_streamlined_sbe_v5_9.encoding_type.size + 
  cme_globex_streamlined_sbe_v5_9.message_sequence_number.size + 
  cme_globex_streamlined_sbe_v5_9.tcp_sending_time.size

-- Display: Technical Header
cme_globex_streamlined_sbe_v5_9.technical_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Technical Header
cme_globex_streamlined_sbe_v5_9.technical_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encoding Type: 2 Byte Unsigned Fixed Width Integer Static
  index, encoding_type = cme_globex_streamlined_sbe_v5_9.encoding_type.dissect(buffer, index, packet, parent)

  -- Message Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, message_sequence_number = cme_globex_streamlined_sbe_v5_9.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Tcp Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, tcp_sending_time = cme_globex_streamlined_sbe_v5_9.tcp_sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Technical Header
cme_globex_streamlined_sbe_v5_9.technical_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.technical_header, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.technical_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.technical_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.technical_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Frame: One technical header framed Cme Sbe message

cme_globex_streamlined_sbe_v5_9.tcp_frame = {}

-- Display: Tcp Frame
cme_globex_streamlined_sbe_v5_9.tcp_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Frame
cme_globex_streamlined_sbe_v5_9.tcp_frame.fields = function(buffer, offset, packet, parent, size_of_tcp_frame)
  local index = offset

  -- Technical Header: Struct of 3 fields
  index, technical_header = cme_globex_streamlined_sbe_v5_9.technical_header.dissect(buffer, index, packet, parent)

  -- Tcp Message: Struct of 2 fields
  index, tcp_message = cme_globex_streamlined_sbe_v5_9.tcp_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tcp Frame
cme_globex_streamlined_sbe_v5_9.tcp_frame.dissect = function(buffer, offset, packet, parent, size_of_tcp_frame)
  local index = offset + size_of_tcp_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.tcp_frame, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_streamlined_sbe_v5_9.tcp_frame.fields, bounded, offset, packet, parent, size_of_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_streamlined_sbe_v5_9.experts.undecoded, "Tcp Frame does not decode within its "..size_of_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_streamlined_sbe_v5_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Frame reads "..(failure - offset).." of its "..size_of_tcp_frame.." bytes")
    end
    tree.set_len(parent, size_of_tcp_frame)
    local display = cme_globex_streamlined_sbe_v5_9.tcp_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_streamlined_sbe_v5_9.tcp_frame.fields, bounded, offset, packet, parent, size_of_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_streamlined_sbe_v5_9.experts.undecoded, "Tcp Frame does not decode within its "..size_of_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_streamlined_sbe_v5_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Frame reads "..(failure - offset).." of its "..size_of_tcp_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Frame
local tcp_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < 14 + cme_globex_streamlined_sbe_v5_9.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 14, 2):le_uint() + 14

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Tcp Packet: Cme Sbe Tcp Packet

cme_globex_streamlined_sbe_v5_9.tcp_packet = {}

-- Verify required size of Tcp packet
cme_globex_streamlined_sbe_v5_9.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_streamlined_sbe_v5_9.technical_header.size + cme_globex_streamlined_sbe_v5_9.message_header.size
end

-- Dissect Tcp Packet
cme_globex_streamlined_sbe_v5_9.tcp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Tcp Frame
  local end_of_payload = buffer:len()

  -- Tcp Frame: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_frame = tcp_frame_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_frame < 24 then
      parent:add_proto_expert_info(omi_cme_globex_streamlined_sbe_v5_9.experts.message_size_too_small, "Tcp Frame of "..size_of_tcp_frame.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_frame):tvb()
      index = cme_globex_streamlined_sbe_v5_9.tcp_frame.dissect(frame, index, packet, parent, size_of_tcp_frame)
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

-- ***********************************************************************
-- Mdp3 Message: Cme Market Data Message

cme_globex_streamlined_sbe_v5_9.mdp3_message = {}

-- Display: Mdp3 Message
cme_globex_streamlined_sbe_v5_9.mdp3_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mdp3 Message
cme_globex_streamlined_sbe_v5_9.mdp3_message.fields = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_streamlined_sbe_v5_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 16 branches
  index = cme_globex_streamlined_sbe_v5_9.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Mdp3 Message
cme_globex_streamlined_sbe_v5_9.mdp3_message.dissect = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset + size_of_mdp3_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.mdp3_message, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_streamlined_sbe_v5_9.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_streamlined_sbe_v5_9.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_streamlined_sbe_v5_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end
    tree.set_len(parent, size_of_mdp3_message)
    local display = cme_globex_streamlined_sbe_v5_9.mdp3_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_streamlined_sbe_v5_9.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_streamlined_sbe_v5_9.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_streamlined_sbe_v5_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Binary Packet Header: Cme Mdp Packet Header

cme_globex_streamlined_sbe_v5_9.binary_packet_header = {}

-- Size: Binary Packet Header
cme_globex_streamlined_sbe_v5_9.binary_packet_header.size =
  cme_globex_streamlined_sbe_v5_9.packet_sequence_number.size + 
  cme_globex_streamlined_sbe_v5_9.sending_time.size

-- Display: Binary Packet Header
cme_globex_streamlined_sbe_v5_9.binary_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Packet Header
cme_globex_streamlined_sbe_v5_9.binary_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = cme_globex_streamlined_sbe_v5_9.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = cme_globex_streamlined_sbe_v5_9.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Binary Packet Header
cme_globex_streamlined_sbe_v5_9.binary_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9.fields.binary_packet_header, buffer(offset, 0))
    local index = cme_globex_streamlined_sbe_v5_9.binary_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_streamlined_sbe_v5_9.binary_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_streamlined_sbe_v5_9.binary_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Packet: Cme Mdp Packet

cme_globex_streamlined_sbe_v5_9.udp_packet = {}

-- Verify required size of Udp packet
cme_globex_streamlined_sbe_v5_9.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_streamlined_sbe_v5_9.binary_packet_header.size + cme_globex_streamlined_sbe_v5_9.message_header.size
end

-- Dissect Udp Packet
cme_globex_streamlined_sbe_v5_9.udp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Binary Packet Header: Struct of 2 fields
  index, binary_packet_header = cme_globex_streamlined_sbe_v5_9.binary_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Mdp3 Message
  local end_of_payload = buffer:len()

  -- Mdp3 Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_cme_globex_streamlined_sbe_v5_9.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 10 then
      parent:add_proto_expert_info(omi_cme_globex_streamlined_sbe_v5_9.experts.message_size_too_small, "Mdp3 Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Mdp3 Message
    index, mdp3_message = cme_globex_streamlined_sbe_v5_9.mdp3_message.dissect(buffer, index, packet, parent, message_size)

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
function omi_cme_globex_streamlined_sbe_v5_9.init()
end

-- Dissector for Cme Globex Streamlined Sbe 5.9
function omi_cme_globex_streamlined_sbe_v5_9.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cme_globex_streamlined_sbe_v5_9.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9, buffer(), omi_cme_globex_streamlined_sbe_v5_9.description, "("..buffer:len().." Bytes)")
    return cme_globex_streamlined_sbe_v5_9.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_streamlined_sbe_v5_9, buffer(), omi_cme_globex_streamlined_sbe_v5_9.description, "("..buffer:len().." Bytes)")
    return cme_globex_streamlined_sbe_v5_9.tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
cme_globex_streamlined_sbe_v5_9.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 18 then
    return false
  end

  local template_id = buffer(16, 2):le_uint()

  -- Admin Heartbeat
  if template_id == 312 then
    return true
  end

  -- Admin Login
  if template_id == 315 then
    return true
  end

  -- Admin Logout
  if template_id == 316 then
    return true
  end

  -- Md Incremental Refresh Eris Reference Data And Daily Statistics
  if template_id == 333 then
    return true
  end

  -- Md News Indices
  if template_id == 339 then
    return true
  end

  -- Md Incremental Refresh Trade Blocks 340
  if template_id == 340 then
    return true
  end

  -- Quote Request
  if template_id == 345 then
    return true
  end

  -- Md Instrument Definition Indices
  if template_id == 347 then
    return true
  end

  -- Md Incremental Refresh Indices
  if template_id == 348 then
    return true
  end

  -- Md Incremental Refresh Trade Blocks 349
  if template_id == 349 then
    return true
  end

  -- Md Incremental Refresh Eris 351
  if template_id == 351 then
    return true
  end

  -- Md Incremental Refresh Eris 353
  if template_id == 353 then
    return true
  end

  -- Md Incremental Refresh Ot C 356
  if template_id == 356 then
    return true
  end

  -- Md Instrument Definition Eris
  if template_id == 363 then
    return true
  end

  -- Md Incremental Refresh Trade Blocks 365
  if template_id == 365 then
    return true
  end

  -- Md Incremental Refresh Ot C 366
  if template_id == 366 then
    return true
  end

  return false
end

-- Fingerprint of Tcp Packet: would its message dispatch accept this frame?
cme_globex_streamlined_sbe_v5_9.tcp_packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local template_id = buffer(18, 2):le_uint()

  -- Admin Heartbeat
  if template_id == 312 then
    return true
  end

  -- Admin Login
  if template_id == 315 then
    return true
  end

  -- Admin Logout
  if template_id == 316 then
    return true
  end

  -- Md Incremental Refresh Eris Reference Data And Daily Statistics
  if template_id == 333 then
    return true
  end

  -- Md News Indices
  if template_id == 339 then
    return true
  end

  -- Md Incremental Refresh Trade Blocks 340
  if template_id == 340 then
    return true
  end

  -- Quote Request
  if template_id == 345 then
    return true
  end

  -- Md Instrument Definition Indices
  if template_id == 347 then
    return true
  end

  -- Md Incremental Refresh Indices
  if template_id == 348 then
    return true
  end

  -- Md Incremental Refresh Trade Blocks 349
  if template_id == 349 then
    return true
  end

  -- Md Incremental Refresh Eris 351
  if template_id == 351 then
    return true
  end

  -- Md Incremental Refresh Eris 353
  if template_id == 353 then
    return true
  end

  -- Md Incremental Refresh Ot C 356
  if template_id == 356 then
    return true
  end

  -- Md Instrument Definition Eris
  if template_id == 363 then
    return true
  end

  -- Md Incremental Refresh Trade Blocks 365
  if template_id == 365 then
    return true
  end

  -- Md Incremental Refresh Ot C 366
  if template_id == 366 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
cme_globex_streamlined_sbe_v5_9.schema_id.udp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 18 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(18, 2):le_uint()

  if value == 5 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_streamlined_sbe_v5_9.version.udp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 20 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(20, 2):le_uint()

  if value == 9 then
    return true
  end

  return false
end

-- Verify Encoding Type Field
cme_globex_streamlined_sbe_v5_9.encoding_type.tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_uint()

  if value == 51966 then
    return true
  end

  return false
end

-- Verify Schema Id Field
cme_globex_streamlined_sbe_v5_9.schema_id.tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 20 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(20, 2):le_uint()

  if value == 5 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_streamlined_sbe_v5_9.version.tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 22 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(22, 2):le_uint()

  if value == 9 then
    return true
  end

  return false
end

-- Dissector Heuristic for Cme Globex Streamlined Sbe 5.9 (Udp)
local function omi_cme_globex_streamlined_sbe_v5_9_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_streamlined_sbe_v5_9.udp_packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not cme_globex_streamlined_sbe_v5_9.schema_id.udp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_streamlined_sbe_v5_9.version.udp_packet_verify(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not cme_globex_streamlined_sbe_v5_9.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_streamlined_sbe_v5_9
  omi_cme_globex_streamlined_sbe_v5_9.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cme Globex Streamlined Sbe 5.9 (Tcp)
local function omi_cme_globex_streamlined_sbe_v5_9_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_streamlined_sbe_v5_9.tcp_packet.requiredsize(buffer) then return false end

  -- Verify Encoding Type
  if not cme_globex_streamlined_sbe_v5_9.encoding_type.tcp_packet_verify(buffer) then return false end

  -- Verify Schema Id
  if not cme_globex_streamlined_sbe_v5_9.schema_id.tcp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_streamlined_sbe_v5_9.version.tcp_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp tcp packet message dispatch
  if not cme_globex_streamlined_sbe_v5_9.tcp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_streamlined_sbe_v5_9
  omi_cme_globex_streamlined_sbe_v5_9.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Cme Globex Streamlined Sbe 5.9
omi_cme_globex_streamlined_sbe_v5_9:register_heuristic("udp", omi_cme_globex_streamlined_sbe_v5_9_udp_heuristic)
omi_cme_globex_streamlined_sbe_v5_9:register_heuristic("tcp", omi_cme_globex_streamlined_sbe_v5_9_tcp_acceptor_heuristic)

-- Register Cme Globex Streamlined Sbe 5.9 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cme_globex_streamlined_sbe_v5_9)

-- Register Cme Globex Streamlined Sbe 5.9 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cme_globex_streamlined_sbe_v5_9)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: CME Group
--   Version: 5.9
--   Date: Wednesday, April 4, 2018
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
