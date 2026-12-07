-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Ice IceFutures Bgw Sbe 7.0 Protocol
local omi_ice_icefutures_bgw_sbe_v7_0 = Proto("Omi.Ice.IceFutures.Bgw.Sbe.v7.0", "Ice IceFutures Bgw Sbe 7.0")

-- Protocol table
local ice_icefutures_bgw_sbe_v7_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Ice IceFutures Bgw Sbe 7.0 Fields
omi_ice_icefutures_bgw_sbe_v7_0.fields.alloc_handl_inst = ProtoField.new("Alloc Handl Inst", "ice.icefutures.bgw.sbe.v7.0.allochandlinst", ftypes.STRING, nil, nil, nil, "allocHandlInst")
omi_ice_icefutures_bgw_sbe_v7_0.fields.allocation_account = ProtoField.new("Allocation Account", "ice.icefutures.bgw.sbe.v7.0.allocationaccount", ftypes.STRING, nil, nil, nil, "allocationAccount")
omi_ice_icefutures_bgw_sbe_v7_0.fields.aon_allowed = ProtoField.new("Aon Allowed", "ice.icefutures.bgw.sbe.v7.0.aonallowed", ftypes.UINT8, nil, nil, nil, "aonAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.application_name = ProtoField.new("Application Name", "ice.icefutures.bgw.sbe.v7.0.applicationname", ftypes.STRING, nil, nil, nil, "applicationName")
omi_ice_icefutures_bgw_sbe_v7_0.fields.application_vendor = ProtoField.new("Application Vendor", "ice.icefutures.bgw.sbe.v7.0.applicationvendor", ftypes.STRING, nil, nil, nil, "applicationVendor")
omi_ice_icefutures_bgw_sbe_v7_0.fields.application_version = ProtoField.new("Application Version", "ice.icefutures.bgw.sbe.v7.0.applicationversion", ftypes.STRING, nil, nil, nil, "applicationVersion")
omi_ice_icefutures_bgw_sbe_v7_0.fields.base_num_lots = ProtoField.new("Base Num Lots", "ice.icefutures.bgw.sbe.v7.0.basenumlots", ftypes.INT32, nil, nil, nil, "baseNumLots")
omi_ice_icefutures_bgw_sbe_v7_0.fields.begin_seq_no = ProtoField.new("Begin Seq No", "ice.icefutures.bgw.sbe.v7.0.beginseqno", ftypes.UINT32, nil, nil, nil, "beginSeqNo")
omi_ice_icefutures_bgw_sbe_v7_0.fields.bench_mark_price_type = ProtoField.new("Bench Mark Price Type", "ice.icefutures.bgw.sbe.v7.0.benchmarkpricetype", ftypes.UINT8, nil, nil, nil, "benchMarkPriceType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.benchmark_price = ProtoField.new("Benchmark Price", "ice.icefutures.bgw.sbe.v7.0.benchmarkprice", ftypes.DOUBLE, nil, nil, nil, "benchmarkPrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.bid_px = ProtoField.new("Bid Px", "ice.icefutures.bgw.sbe.v7.0.bidpx", ftypes.DOUBLE, nil, nil, nil, "bidPx")
omi_ice_icefutures_bgw_sbe_v7_0.fields.bid_sz = ProtoField.new("Bid Sz", "ice.icefutures.bgw.sbe.v7.0.bidsz", ftypes.DOUBLE, nil, nil, nil, "bidSz")
omi_ice_icefutures_bgw_sbe_v7_0.fields.block_details_block_type = ProtoField.new("Block Details Block Type", "ice.icefutures.bgw.sbe.v7.0.blockdetailsblocktype", ftypes.UINT8, nil, nil, nil, "blockDetailsBlockType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.block_details_min_qty = ProtoField.new("Block Details Min Qty", "ice.icefutures.bgw.sbe.v7.0.blockdetailsminqty", ftypes.DOUBLE, nil, nil, nil, "blockDetailsMinQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.block_details_trade_type = ProtoField.new("Block Details Trade Type", "ice.icefutures.bgw.sbe.v7.0.blockdetailstradetype", ftypes.STRING, nil, nil, nil, "blockDetailsTradeType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.block_length = ProtoField.new("Block Length", "ice.icefutures.bgw.sbe.v7.0.blocklength", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_ice_icefutures_bgw_sbe_v7_0.fields.block_only = ProtoField.new("Block Only", "ice.icefutures.bgw.sbe.v7.0.blockonly", ftypes.UINT8, nil, nil, nil, "blockOnly")
omi_ice_icefutures_bgw_sbe_v7_0.fields.block_tick_value = ProtoField.new("Block Tick Value", "ice.icefutures.bgw.sbe.v7.0.blocktickvalue", ftypes.DOUBLE, nil, nil, nil, "blockTickValue")
omi_ice_icefutures_bgw_sbe_v7_0.fields.bypass_mqr = ProtoField.new("Bypass Mqr", "ice.icefutures.bgw.sbe.v7.0.bypassmqr", ftypes.UINT8, nil, nil, nil, "bypassMQR")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cancel_reason = ProtoField.new("Cancel Reason", "ice.icefutures.bgw.sbe.v7.0.cancelreason", ftypes.UINT8, nil, nil, nil, "cancelReason")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cfi_code = ProtoField.new("Cfi Code", "ice.icefutures.bgw.sbe.v7.0.cficode", ftypes.STRING, nil, nil, nil, "cfiCode")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "ice.icefutures.bgw.sbe.v7.0.clordid", ftypes.INT64, nil, nil, nil, "clOrdID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.clearable = ProtoField.new("Clearable", "ice.icefutures.bgw.sbe.v7.0.clearable", ftypes.UINT8)
omi_ice_icefutures_bgw_sbe_v7_0.fields.cleared_alias = ProtoField.new("Cleared Alias", "ice.icefutures.bgw.sbe.v7.0.clearedalias", ftypes.STRING, nil, nil, nil, "clearedAlias data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cleared_alias_data = ProtoField.new("Cleared Alias Data", "ice.icefutures.bgw.sbe.v7.0.clearedaliasdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.cleared_alias_length = ProtoField.new("Cleared Alias Length", "ice.icefutures.bgw.sbe.v7.0.clearedaliaslength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_account = ProtoField.new("Clearing Account", "ice.icefutures.bgw.sbe.v7.0.clearingaccount", ftypes.STRING, nil, nil, nil, "clearingAccount")
omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_account_optional = ProtoField.new("Clearing Account Optional", "ice.icefutures.bgw.sbe.v7.0.clearingaccountoptional", ftypes.STRING, nil, nil, nil, "clearingAccount")
omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_firm = ProtoField.new("Clearing Firm", "ice.icefutures.bgw.sbe.v7.0.clearingfirm", ftypes.INT32, nil, nil, nil, "clearingFirm")
omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_firm_optional = ProtoField.new("Clearing Firm Optional", "ice.icefutures.bgw.sbe.v7.0.clearingfirmoptional", ftypes.INT32, nil, nil, nil, "clearingFirm")
omi_ice_icefutures_bgw_sbe_v7_0.fields.client_id = ProtoField.new("Client Id", "ice.icefutures.bgw.sbe.v7.0.clientid", ftypes.INT32, nil, nil, nil, "clientID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.client_id_code = ProtoField.new("Client Id Code", "ice.icefutures.bgw.sbe.v7.0.clientidcode", ftypes.INT64, nil, nil, nil, "clientIDCode")
omi_ice_icefutures_bgw_sbe_v7_0.fields.commodity_deriv_indicator = ProtoField.new("Commodity Deriv Indicator", "ice.icefutures.bgw.sbe.v7.0.commodityderivindicator", ftypes.UINT8, nil, nil, nil, "commodityDerivIndicator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "ice.icefutures.bgw.sbe.v7.0.contractmultiplier", ftypes.INT32, nil, nil, nil, "contractMultiplier")
omi_ice_icefutures_bgw_sbe_v7_0.fields.contract_size = ProtoField.new("Contract Size", "ice.icefutures.bgw.sbe.v7.0.contractsize", ftypes.INT32, nil, nil, nil, "contractSize")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_i_d_optional = ProtoField.new("Cross I D Optional", "ice.icefutures.bgw.sbe.v7.0.crossidoptional", ftypes.INT64, nil, nil, nil, "crossID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_id = ProtoField.new("Cross Id", "ice.icefutures.bgw.sbe.v7.0.crossid", ftypes.INT64, nil, nil, nil, "crossID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_type = ProtoField.new("Cross Type", "ice.icefutures.bgw.sbe.v7.0.crosstype", ftypes.STRING, nil, nil, nil, "crossType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_type_optional = ProtoField.new("Cross Type Optional", "ice.icefutures.bgw.sbe.v7.0.crosstypeoptional", ftypes.STRING, nil, nil, nil, "crossType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.crossing_order_futures_allowed = ProtoField.new("Crossing Order Futures Allowed", "ice.icefutures.bgw.sbe.v7.0.crossingorderfuturesallowed", ftypes.UINT8, nil, nil, nil, "crossingOrderFuturesAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.crossing_order_options_allowed = ProtoField.new("Crossing Order Options Allowed", "ice.icefutures.bgw.sbe.v7.0.crossingorderoptionsallowed", ftypes.UINT8, nil, nil, nil, "crossingOrderOptionsAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cum_qty = ProtoField.new("Cum Qty", "ice.icefutures.bgw.sbe.v7.0.cumqty", ftypes.DOUBLE, nil, nil, nil, "cumQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.currency = ProtoField.new("Currency", "ice.icefutures.bgw.sbe.v7.0.currency", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.cust_order_handling_inst = ProtoField.new("Cust Order Handling Inst", "ice.icefutures.bgw.sbe.v7.0.custorderhandlinginst", ftypes.STRING, nil, nil, nil, "custOrderHandlingInst")
omi_ice_icefutures_bgw_sbe_v7_0.fields.customer_account_ref_id = ProtoField.new("Customer Account Ref Id", "ice.icefutures.bgw.sbe.v7.0.customeraccountrefid", ftypes.STRING, nil, nil, nil, "customerAccountRefID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.deal_adjust_indicator = ProtoField.new("Deal Adjust Indicator", "ice.icefutures.bgw.sbe.v7.0.dealadjustindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "dealAdjustIndicator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_end_date_utc = ProtoField.new("Delivery End Date", "ice.icefutures.bgw.sbe.v7.0.deliveryenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "deliveryEndDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_end_date = ProtoField.new("Delivery End Date", "ice.icefutures.bgw.sbe.v7.0.deliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "deliveryEndDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_start_date_utc = ProtoField.new("Delivery Start Date", "ice.icefutures.bgw.sbe.v7.0.deliverystartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "deliveryStartDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_start_date = ProtoField.new("Delivery Start Date", "ice.icefutures.bgw.sbe.v7.0.deliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "deliveryStartDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.denominator = ProtoField.new("Denominator", "ice.icefutures.bgw.sbe.v7.0.denominator", ftypes.INT32)
omi_ice_icefutures_bgw_sbe_v7_0.fields.direct_electronic_access = ProtoField.new("Direct Electronic Access", "ice.icefutures.bgw.sbe.v7.0.directelectronicaccess", ftypes.UINT8, nil, nil, nil, "directElectronicAccess")
omi_ice_icefutures_bgw_sbe_v7_0.fields.encoding_type = ProtoField.new("Encoding Type", "ice.icefutures.bgw.sbe.v7.0.encodingtype", ftypes.UINT16, nil, nil, nil, "encodingType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.end_date = ProtoField.new("End Date", "ice.icefutures.bgw.sbe.v7.0.enddate", ftypes.UINT16, nil, nil, nil, "endDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.end_seq_no = ProtoField.new("End Seq No", "ice.icefutures.bgw.sbe.v7.0.endseqno", ftypes.UINT32, nil, nil, nil, "endSeqNo")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exchange_code = ProtoField.new("Exchange Code", "ice.icefutures.bgw.sbe.v7.0.exchangecode", ftypes.INT32, nil, nil, nil, "exchangeCode")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exchange_silo = ProtoField.new("Exchange Silo", "ice.icefutures.bgw.sbe.v7.0.exchangesilo", ftypes.UINT8, nil, nil, nil, "exchangeSilo")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_i_d_int_64 = ProtoField.new("Exec I D int 64", "ice.icefutures.bgw.sbe.v7.0.execidint64", ftypes.INT64, nil, nil, nil, "execID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_i_d_order_exec_id = ProtoField.new("Exec I D order Exec Id", "ice.icefutures.bgw.sbe.v7.0.execidorderexecid", ftypes.STRING, nil, nil, nil, "ExecutionReport_NewMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_inst = ProtoField.new("Exec Inst", "ice.icefutures.bgw.sbe.v7.0.execinst", ftypes.STRING, nil, nil, nil, "execInst")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "ice.icefutures.bgw.sbe.v7.0.execrefid", ftypes.INT64, nil, nil, nil, "execRefID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_restatement_reason = ProtoField.new("Exec Restatement Reason", "ice.icefutures.bgw.sbe.v7.0.execrestatementreason", ftypes.UINT8, nil, nil, nil, "execRestatementReason")
omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_type = ProtoField.new("Exec Type", "ice.icefutures.bgw.sbe.v7.0.exectype", ftypes.STRING, nil, nil, nil, "execType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_decision = ProtoField.new("Execution Decision", "ice.icefutures.bgw.sbe.v7.0.executiondecision", ftypes.INT64, nil, nil, nil, "executionDecision")
omi_ice_icefutures_bgw_sbe_v7_0.fields.expire_date = ProtoField.new("Expire Date", "ice.icefutures.bgw.sbe.v7.0.expiredate", ftypes.UINT16, nil, nil, nil, "expireDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.flex_allowed = ProtoField.new("Flex Allowed", "ice.icefutures.bgw.sbe.v7.0.flexallowed", ftypes.UINT8, nil, nil, nil, "flexAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.flex_strike_allowed = ProtoField.new("Flex Strike Allowed", "ice.icefutures.bgw.sbe.v7.0.flexstrikeallowed", ftypes.UINT8, nil, nil, nil, "flexStrikeAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.framing_header = ProtoField.new("Framing Header", "ice.icefutures.bgw.sbe.v7.0.framingheader", ftypes.STRING, nil, nil, nil, "SimpleOpenFramingHeaderMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.gap_fill_flag = ProtoField.new("Gap Fill Flag", "ice.icefutures.bgw.sbe.v7.0.gapfillflag", ftypes.UINT8, nil, nil, nil, "gapFillFlag")
omi_ice_icefutures_bgw_sbe_v7_0.fields.give_up_clearing_firm = ProtoField.new("Give Up Clearing Firm", "ice.icefutures.bgw.sbe.v7.0.giveupclearingfirm", ftypes.INT32, nil, nil, nil, "giveUpClearingFirm")
omi_ice_icefutures_bgw_sbe_v7_0.fields.granularity = ProtoField.new("Granularity", "ice.icefutures.bgw.sbe.v7.0.granularity", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.group_size_encoding = ProtoField.new("Group Size Encoding", "ice.icefutures.bgw.sbe.v7.0.groupsizeencoding", ftypes.STRING, nil, nil, nil, "GroupSizeEncoding")
omi_ice_icefutures_bgw_sbe_v7_0.fields.gt_allowed = ProtoField.new("Gt Allowed", "ice.icefutures.bgw.sbe.v7.0.gtallowed", ftypes.UINT8, nil, nil, nil, "gtAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.header_flags = ProtoField.new("Header Flags", "ice.icefutures.bgw.sbe.v7.0.headerflags", ftypes.STRING, nil, nil, nil, "Uint8 bit set carrying possDupe and possResend indicators")
omi_ice_icefutures_bgw_sbe_v7_0.fields.heart_beat_interval = ProtoField.new("Heart Beat Interval", "ice.icefutures.bgw.sbe.v7.0.heartbeatinterval", ftypes.UINT16, nil, nil, nil, "heartBeatInterval")
omi_ice_icefutures_bgw_sbe_v7_0.fields.hedge_market_id = ProtoField.new("Hedge Market Id", "ice.icefutures.bgw.sbe.v7.0.hedgemarketid", ftypes.INT32, nil, nil, nil, "hedgeMarketID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.hedge_only = ProtoField.new("Hedge Only", "ice.icefutures.bgw.sbe.v7.0.hedgeonly", ftypes.UINT8, nil, nil, nil, "hedgeOnly")
omi_ice_icefutures_bgw_sbe_v7_0.fields.hedge_product_id = ProtoField.new("Hedge Product Id", "ice.icefutures.bgw.sbe.v7.0.hedgeproductid", ftypes.INT32, nil, nil, nil, "hedgeProductID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.home_exchange = ProtoField.new("Home Exchange", "ice.icefutures.bgw.sbe.v7.0.homeexchange", ftypes.STRING, nil, nil, nil, "homeExchange data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.home_exchange_data = ProtoField.new("Home Exchange Data", "ice.icefutures.bgw.sbe.v7.0.homeexchangedata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.home_exchange_length = ProtoField.new("Home Exchange Length", "ice.icefutures.bgw.sbe.v7.0.homeexchangelength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_alias = ProtoField.new("Hub Alias", "ice.icefutures.bgw.sbe.v7.0.hubalias", ftypes.STRING, nil, nil, nil, "hubAlias data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_alias_data = ProtoField.new("Hub Alias Data", "ice.icefutures.bgw.sbe.v7.0.hubaliasdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_alias_length = ProtoField.new("Hub Alias Length", "ice.icefutures.bgw.sbe.v7.0.hubaliaslength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_id = ProtoField.new("Hub Id", "ice.icefutures.bgw.sbe.v7.0.hubid", ftypes.INT32, nil, nil, nil, "hubID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_name = ProtoField.new("Hub Name", "ice.icefutures.bgw.sbe.v7.0.hubname", ftypes.STRING, nil, nil, nil, "hubName data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_name_data = ProtoField.new("Hub Name Data", "ice.icefutures.bgw.sbe.v7.0.hubnamedata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_name_length = ProtoField.new("Hub Name Length", "ice.icefutures.bgw.sbe.v7.0.hubnamelength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_report_message_no_users_group = ProtoField.new("I P Report Message No Users Group", "ice.icefutures.bgw.sbe.v7.0.ipreportmessagenousersgroup", ftypes.STRING, nil, nil, nil, "noUsers")
omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_report_message_no_users_groups = ProtoField.new("I P Report Message No Users Groups", "ice.icefutures.bgw.sbe.v7.0.ipreportmessagenousersgroups", ftypes.STRING, nil, nil, nil, "noUsers Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_request_message_no_users_group = ProtoField.new("I P Request Message No Users Group", "ice.icefutures.bgw.sbe.v7.0.iprequestmessagenousersgroup", ftypes.STRING, nil, nil, nil, "noUsers")
omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_request_message_no_users_groups = ProtoField.new("I P Request Message No Users Groups", "ice.icefutures.bgw.sbe.v7.0.iprequestmessagenousersgroups", ftypes.STRING, nil, nil, nil, "noUsers Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.implied_type = ProtoField.new("Implied Type", "ice.icefutures.bgw.sbe.v7.0.impliedtype", ftypes.STRING, nil, nil, nil, "impliedType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.increment_price = ProtoField.new("Increment Price", "ice.icefutures.bgw.sbe.v7.0.incrementprice", ftypes.DOUBLE, nil, nil, nil, "incrementPrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.increment_qty = ProtoField.new("Increment Qty", "ice.icefutures.bgw.sbe.v7.0.incrementqty", ftypes.DOUBLE, nil, nil, nil, "incrementQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.initial_margin = ProtoField.new("Initial Margin", "ice.icefutures.bgw.sbe.v7.0.initialmargin", ftypes.INT32, nil, nil, nil, "initialMargin")
omi_ice_icefutures_bgw_sbe_v7_0.fields.investment_decision = ProtoField.new("Investment Decision", "ice.icefutures.bgw.sbe.v7.0.investmentdecision", ftypes.INT64, nil, nil, nil, "investmentDecision")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_address = ProtoField.new("Ip Address", "ice.icefutures.bgw.sbe.v7.0.ipaddress", ftypes.STRING, nil, nil, nil, "ipAddress")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_session_token = ProtoField.new("Ip Session Token", "ice.icefutures.bgw.sbe.v7.0.ipsessiontoken", ftypes.STRING, nil, nil, nil, "ipSessionToken")
omi_ice_icefutures_bgw_sbe_v7_0.fields.is_dividend_adjusted = ProtoField.new("Is Dividend Adjusted", "ice.icefutures.bgw.sbe.v7.0.isdividendadjusted", ftypes.UINT8, nil, nil, nil, "isDividendAdjusted")
omi_ice_icefutures_bgw_sbe_v7_0.fields.last_par_px = ProtoField.new("Last Par Px", "ice.icefutures.bgw.sbe.v7.0.lastparpx", ftypes.DOUBLE, nil, nil, nil, "lastParPx")
omi_ice_icefutures_bgw_sbe_v7_0.fields.last_px = ProtoField.new("Last Px", "ice.icefutures.bgw.sbe.v7.0.lastpx", ftypes.DOUBLE, nil, nil, nil, "lastPx")
omi_ice_icefutures_bgw_sbe_v7_0.fields.last_shares = ProtoField.new("Last Shares", "ice.icefutures.bgw.sbe.v7.0.lastshares", ftypes.DOUBLE, nil, nil, nil, "lastShares")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leaves_qty = ProtoField.new("Leaves Qty", "ice.icefutures.bgw.sbe.v7.0.leavesqty", ftypes.DOUBLE, nil, nil, nil, "leavesQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_deals_suppressed = ProtoField.new("Leg Deals Suppressed", "ice.icefutures.bgw.sbe.v7.0.legdealssuppressed", ftypes.UINT8, nil, nil, nil, "legDealsSuppressed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_memo_field = ProtoField.new("Leg Memo Field", "ice.icefutures.bgw.sbe.v7.0.legmemofield", ftypes.STRING, nil, nil, nil, "legMemoField")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_opt_attribute = ProtoField.new("Leg Opt Attribute", "ice.icefutures.bgw.sbe.v7.0.legoptattribute", ftypes.INT32, nil, nil, nil, "legOptAttribute")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_option_delta = ProtoField.new("Leg Option Delta", "ice.icefutures.bgw.sbe.v7.0.legoptiondelta", ftypes.INT32, nil, nil, nil, "Required if legSecurityType is FUT or CS")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_price = ProtoField.new("Leg Price", "ice.icefutures.bgw.sbe.v7.0.legprice", ftypes.DOUBLE, nil, nil, nil, "Required if legSecurityType is FUT")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_qty = ProtoField.new("Leg Qty", "ice.icefutures.bgw.sbe.v7.0.legqty", ftypes.DOUBLE, nil, nil, nil, "legQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_price_denominator = ProtoField.new("Leg Ratio Price Denominator", "ice.icefutures.bgw.sbe.v7.0.legratiopricedenominator", ftypes.INT16, nil, nil, nil, "legRatioPriceDenominator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_price_numerator = ProtoField.new("Leg Ratio Price Numerator", "ice.icefutures.bgw.sbe.v7.0.legratiopricenumerator", ftypes.INT16, nil, nil, nil, "legRatioPriceNumerator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_denominator = ProtoField.new("Leg Ratio Qty Denominator", "ice.icefutures.bgw.sbe.v7.0.legratioqtydenominator", ftypes.INT16, nil, nil, nil, "legRatioQtyDenominator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_denominator_optional = ProtoField.new("Leg Ratio Qty Denominator Optional", "ice.icefutures.bgw.sbe.v7.0.legratioqtydenominatoroptional", ftypes.INT16, nil, nil, nil, "Required if legSecurityType is OPT or FUT")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_numerator = ProtoField.new("Leg Ratio Qty Numerator", "ice.icefutures.bgw.sbe.v7.0.legratioqtynumerator", ftypes.INT16, nil, nil, nil, "legRatioQtyNumerator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_numerator_optional = ProtoField.new("Leg Ratio Qty Numerator Optional", "ice.icefutures.bgw.sbe.v7.0.legratioqtynumeratoroptional", ftypes.INT16, nil, nil, nil, "Required if legSecurityType is OPT or FUT")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_id = ProtoField.new("Leg Security Id", "ice.icefutures.bgw.sbe.v7.0.legsecurityid", ftypes.STRING, nil, nil, nil, "legSecurityID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_id_source = ProtoField.new("Leg Security Id Source", "ice.icefutures.bgw.sbe.v7.0.legsecurityidsource", ftypes.INT8, nil, nil, nil, "legSecurityIDSource")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_sub_type = ProtoField.new("Leg Security Sub Type", "ice.icefutures.bgw.sbe.v7.0.legsecuritysubtype", ftypes.INT16, nil, nil, nil, "legSecuritySubType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_type = ProtoField.new("Leg Security Type", "ice.icefutures.bgw.sbe.v7.0.legsecuritytype", ftypes.UINT8, nil, nil, nil, "legSecurityType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_side = ProtoField.new("Leg Side", "ice.icefutures.bgw.sbe.v7.0.legside", ftypes.UINT8, nil, nil, nil, "legSide")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_symbol = ProtoField.new("Leg Symbol", "ice.icefutures.bgw.sbe.v7.0.legsymbol", ftypes.INT32, nil, nil, nil, "legSymbol")
omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_symbol_optional = ProtoField.new("Leg Symbol Optional", "ice.icefutures.bgw.sbe.v7.0.legsymboloptional", ftypes.INT32, nil, nil, nil, "legSymbol")
omi_ice_icefutures_bgw_sbe_v7_0.fields.link_exec_id = ProtoField.new("Link Exec Id", "ice.icefutures.bgw.sbe.v7.0.linkexecid", ftypes.INT64, nil, nil, nil, "linkExecID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "ice.icefutures.bgw.sbe.v7.0.liquidityindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "liquidityIndicator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.liquidity_provision = ProtoField.new("Liquidity Provision", "ice.icefutures.bgw.sbe.v7.0.liquidityprovision", ftypes.UINT8, nil, nil, nil, "liquidityProvision")
omi_ice_icefutures_bgw_sbe_v7_0.fields.list_seq_no = ProtoField.new("List Seq No", "ice.icefutures.bgw.sbe.v7.0.listseqno", ftypes.INT32, nil, nil, nil, "listSeqNo")
omi_ice_icefutures_bgw_sbe_v7_0.fields.lot_size = ProtoField.new("Lot Size", "ice.icefutures.bgw.sbe.v7.0.lotsize", ftypes.INT32, nil, nil, nil, "lotSize")
omi_ice_icefutures_bgw_sbe_v7_0.fields.lot_size_multiplier = ProtoField.new("Lot Size Multiplier", "ice.icefutures.bgw.sbe.v7.0.lotsizemultiplier", ftypes.DOUBLE, nil, nil, nil, "lotSizeMultiplier")
omi_ice_icefutures_bgw_sbe_v7_0.fields.lot_size_multiplier_optional = ProtoField.new("Lot Size Multiplier Optional", "ice.icefutures.bgw.sbe.v7.0.lotsizemultiplieroptional", ftypes.DOUBLE, nil, nil, nil, "lotSizeMultiplier")
omi_ice_icefutures_bgw_sbe_v7_0.fields.manual_order_indicator = ProtoField.new("Manual Order Indicator", "ice.icefutures.bgw.sbe.v7.0.manualorderindicator", ftypes.UINT8, nil, nil, nil, "manualOrderIndicator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.market_transparency_type = ProtoField.new("Market Transparency Type", "ice.icefutures.bgw.sbe.v7.0.markettransparencytype", ftypes.UINT8, nil, nil, nil, "marketTransparencyType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.market_type_i_d_optional = ProtoField.new("Market Type I D Optional", "ice.icefutures.bgw.sbe.v7.0.markettypeidoptional", ftypes.INT32, nil, nil, nil, "marketTypeID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.market_type_id = ProtoField.new("Market Type Id", "ice.icefutures.bgw.sbe.v7.0.markettypeid", ftypes.INT32, nil, nil, nil, "marketTypeID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "ice.icefutures.bgw.sbe.v7.0.masscancelrejectreason", ftypes.UINT8, nil, nil, nil, "massCancelRejectReason")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_cancel_request_type = ProtoField.new("Mass Cancel Request Type", "ice.icefutures.bgw.sbe.v7.0.masscancelrequesttype", ftypes.UINT8, nil, nil, nil, "massCancelRequestType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_cancel_response = ProtoField.new("Mass Cancel Response", "ice.icefutures.bgw.sbe.v7.0.masscancelresponse", ftypes.UINT8, nil, nil, nil, "massCancelResponse")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message_no_quote_sets_group = ProtoField.new("Mass Quote Report Message No Quote Sets Group", "ice.icefutures.bgw.sbe.v7.0.massquotereportmessagenoquotesetsgroup", ftypes.STRING, nil, nil, nil, "noQuoteSets")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message_no_quote_sets_groups = ProtoField.new("Mass Quote Report Message No Quote Sets Groups", "ice.icefutures.bgw.sbe.v7.0.massquotereportmessagenoquotesetsgroups", ftypes.STRING, nil, nil, nil, "noQuoteSets Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message_no_quote_sets_group = ProtoField.new("Mass Quote Request Message No Quote Sets Group", "ice.icefutures.bgw.sbe.v7.0.massquoterequestmessagenoquotesetsgroup", ftypes.STRING, nil, nil, nil, "noQuoteSets")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message_no_quote_sets_groups = ProtoField.new("Mass Quote Request Message No Quote Sets Groups", "ice.icefutures.bgw.sbe.v7.0.massquoterequestmessagenoquotesetsgroups", ftypes.STRING, nil, nil, nil, "noQuoteSets Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quotes_allowed = ProtoField.new("Mass Quotes Allowed", "ice.icefutures.bgw.sbe.v7.0.massquotesallowed", ftypes.UINT8, nil, nil, nil, "massQuotesAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.maturity_date = ProtoField.new("Maturity Date", "ice.icefutures.bgw.sbe.v7.0.maturitydate", ftypes.UINT16, nil, nil, nil, "maturityDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.max_price = ProtoField.new("Max Price", "ice.icefutures.bgw.sbe.v7.0.maxprice", ftypes.DOUBLE, nil, nil, nil, "maxPrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.max_show = ProtoField.new("Max Show", "ice.icefutures.bgw.sbe.v7.0.maxshow", ftypes.DOUBLE, nil, nil, nil, "maxShow")
omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time_utc = ProtoField.new("Me Acceptance Time", "ice.icefutures.bgw.sbe.v7.0.meacceptancetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "meAcceptanceTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time = ProtoField.new("Me Acceptance Time", "ice.icefutures.bgw.sbe.v7.0.meacceptancetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "meAcceptanceTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time_optional_utc = ProtoField.new("Me Acceptance Time Optional", "ice.icefutures.bgw.sbe.v7.0.meacceptancetimeoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "meAcceptanceTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time_optional = ProtoField.new("Me Acceptance Time Optional", "ice.icefutures.bgw.sbe.v7.0.meacceptancetimeoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "meAcceptanceTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.memo = ProtoField.new("Memo", "ice.icefutures.bgw.sbe.v7.0.memo", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.message_length = ProtoField.new("Message Length", "ice.icefutures.bgw.sbe.v7.0.messagelength", ftypes.UINT16, nil, nil, nil, "messageLength")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mifid_id = ProtoField.new("Mifid Id", "ice.icefutures.bgw.sbe.v7.0.mifidid", ftypes.INT64, nil, nil, nil, "mifidID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mifid_regulated_market = ProtoField.new("Mifid Regulated Market", "ice.icefutures.bgw.sbe.v7.0.mifidregulatedmarket", ftypes.UINT8, nil, nil, nil, "mifidRegulatedMarket")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mifid_regulated_market_optional = ProtoField.new("Mifid Regulated Market Optional", "ice.icefutures.bgw.sbe.v7.0.mifidregulatedmarketoptional", ftypes.UINT8, nil, nil, nil, "mifidRegulatedMarket")
omi_ice_icefutures_bgw_sbe_v7_0.fields.min_price = ProtoField.new("Min Price", "ice.icefutures.bgw.sbe.v7.0.minprice", ftypes.DOUBLE, nil, nil, nil, "minPrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_legs_group = ProtoField.new("New Order Cross Request Message No Legs Group", "ice.icefutures.bgw.sbe.v7.0.newordercrossrequestmessagenolegsgroup", ftypes.STRING, nil, nil, nil, "noLegs")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_legs_groups = ProtoField.new("New Order Cross Request Message No Legs Groups", "ice.icefutures.bgw.sbe.v7.0.newordercrossrequestmessagenolegsgroups", ftypes.STRING, nil, nil, nil, "noLegs Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_sides_group = ProtoField.new("New Order Cross Request Message No Sides Group", "ice.icefutures.bgw.sbe.v7.0.newordercrossrequestmessagenosidesgroup", ftypes.STRING, nil, nil, nil, "noSides")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_sides_groups = ProtoField.new("New Order Cross Request Message No Sides Groups", "ice.icefutures.bgw.sbe.v7.0.newordercrossrequestmessagenosidesgroups", ftypes.STRING, nil, nil, nil, "noSides Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_seq_no = ProtoField.new("New Seq No", "ice.icefutures.bgw.sbe.v7.0.newseqno", ftypes.UINT32, nil, nil, nil, "newSeqNo")
omi_ice_icefutures_bgw_sbe_v7_0.fields.no_leg_executions = ProtoField.new("No Leg Executions", "ice.icefutures.bgw.sbe.v7.0.nolegexecutions", ftypes.INT16, nil, nil, nil, "noLegExecutions")
omi_ice_icefutures_bgw_sbe_v7_0.fields.no_rpts = ProtoField.new("No Rpts", "ice.icefutures.bgw.sbe.v7.0.norpts", ftypes.INT32, nil, nil, nil, "noRpts")
omi_ice_icefutures_bgw_sbe_v7_0.fields.non_commoditized_market = ProtoField.new("Non Commoditized Market", "ice.icefutures.bgw.sbe.v7.0.noncommoditizedmarket", ftypes.UINT8, nil, nil, nil, "nonCommoditizedMarket")
omi_ice_icefutures_bgw_sbe_v7_0.fields.num_in_group = ProtoField.new("Num In Group", "ice.icefutures.bgw.sbe.v7.0.numingroup", ftypes.UINT16, nil, nil, nil, "numInGroup")
omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_cycles = ProtoField.new("Num Of Cycles", "ice.icefutures.bgw.sbe.v7.0.numofcycles", ftypes.INT16, nil, nil, nil, "numOfCycles")
omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_cycles_optional = ProtoField.new("Num Of Cycles Optional", "ice.icefutures.bgw.sbe.v7.0.numofcyclesoptional", ftypes.INT16, nil, nil, nil, "numOfCycles")
omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_decimal_price = ProtoField.new("Num Of Decimal Price", "ice.icefutures.bgw.sbe.v7.0.numofdecimalprice", ftypes.INT8, nil, nil, nil, "numOfDecimalPrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_decimal_qty = ProtoField.new("Num Of Decimal Qty", "ice.icefutures.bgw.sbe.v7.0.numofdecimalqty", ftypes.INT8, nil, nil, nil, "numOfDecimalQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_decimal_strike_price = ProtoField.new("Num Of Decimal Strike Price", "ice.icefutures.bgw.sbe.v7.0.numofdecimalstrikeprice", ftypes.INT8, nil, nil, nil, "numOfDecimalStrikePrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_lots = ProtoField.new("Num Of Lots", "ice.icefutures.bgw.sbe.v7.0.numoflots", ftypes.INT64, nil, nil, nil, "numOfLots")
omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_price = ProtoField.new("Off Exchange Increment Price", "ice.icefutures.bgw.sbe.v7.0.offexchangeincrementprice", ftypes.DOUBLE, nil, nil, nil, "offExchangeIncrementPrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_price_optional = ProtoField.new("Off Exchange Increment Price Optional", "ice.icefutures.bgw.sbe.v7.0.offexchangeincrementpriceoptional", ftypes.DOUBLE, nil, nil, nil, "offExchangeIncrementPrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_qty = ProtoField.new("Off Exchange Increment Qty", "ice.icefutures.bgw.sbe.v7.0.offexchangeincrementqty", ftypes.DOUBLE, nil, nil, nil, "offExchangeIncrementQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_qty_optional = ProtoField.new("Off Exchange Increment Qty Optional", "ice.icefutures.bgw.sbe.v7.0.offexchangeincrementqtyoptional", ftypes.DOUBLE, nil, nil, nil, "offExchangeIncrementQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.offer_px = ProtoField.new("Offer Px", "ice.icefutures.bgw.sbe.v7.0.offerpx", ftypes.DOUBLE, nil, nil, nil, "offerPx")
omi_ice_icefutures_bgw_sbe_v7_0.fields.offer_sz = ProtoField.new("Offer Sz", "ice.icefutures.bgw.sbe.v7.0.offersz", ftypes.DOUBLE, nil, nil, nil, "offerSz")
omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_comp_id = ProtoField.new("On Behalf Of Comp Id", "ice.icefutures.bgw.sbe.v7.0.onbehalfofcompid", ftypes.STRING, nil, nil, nil, "onBehalfOfCompId")
omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_location_i_d_optional = ProtoField.new("On Behalf Of Location I D Optional", "ice.icefutures.bgw.sbe.v7.0.onbehalfoflocationidoptional", ftypes.STRING, nil, nil, nil, "onBehalfOfLocationID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_location_id = ProtoField.new("On Behalf Of Location Id", "ice.icefutures.bgw.sbe.v7.0.onbehalfoflocationid", ftypes.STRING, nil, nil, nil, "onBehalfOfLocationID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_sub_i_d_optional = ProtoField.new("On Behalf Of Sub I D Optional", "ice.icefutures.bgw.sbe.v7.0.onbehalfofsubidoptional", ftypes.STRING, nil, nil, nil, "onBehalfOfSubID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_sub_id = ProtoField.new("On Behalf Of Sub Id", "ice.icefutures.bgw.sbe.v7.0.onbehalfofsubid", ftypes.STRING, nil, nil, nil, "onBehalfOfSubID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.options_allowed = ProtoField.new("Options Allowed", "ice.icefutures.bgw.sbe.v7.0.optionsallowed", ftypes.UINT8, nil, nil, nil, "optionsAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ord_type = ProtoField.new("Ord Type", "ice.icefutures.bgw.sbe.v7.0.ordtype", ftypes.UINT8, nil, nil, nil, "ordType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ord_type_optional = ProtoField.new("Ord Type Optional", "ice.icefutures.bgw.sbe.v7.0.ordtypeoptional", ftypes.UINT8, nil, nil, nil, "ordType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_id = ProtoField.new("Order Id", "ice.icefutures.bgw.sbe.v7.0.orderid", ftypes.INT64, nil, nil, nil, "orderID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_modification_flags = ProtoField.new("Order Modification Flags", "ice.icefutures.bgw.sbe.v7.0.ordermodificationflags", ftypes.STRING, nil, nil, nil, "OrderFlags bit set")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_qty = ProtoField.new("Order Qty", "ice.icefutures.bgw.sbe.v7.0.orderqty", ftypes.DOUBLE, nil, nil, nil, "orderQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_qty_optional = ProtoField.new("Order Qty Optional", "ice.icefutures.bgw.sbe.v7.0.orderqtyoptional", ftypes.DOUBLE, nil, nil, nil, "orderQty")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_state = ProtoField.new("Order State", "ice.icefutures.bgw.sbe.v7.0.orderstate", ftypes.UINT8, nil, nil, nil, "orderState")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_status = ProtoField.new("Order Status", "ice.icefutures.bgw.sbe.v7.0.orderstatus", ftypes.UINT8, nil, nil, nil, "orderStatus")
omi_ice_icefutures_bgw_sbe_v7_0.fields.orig_cl_ord_i_d_optional = ProtoField.new("Orig Cl Ord I D Optional", "ice.icefutures.bgw.sbe.v7.0.origclordidoptional", ftypes.INT64, nil, nil, nil, "origClOrdID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "ice.icefutures.bgw.sbe.v7.0.origclordid", ftypes.INT64, nil, nil, nil, "origClOrdID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.orig_order_id = ProtoField.new("Orig Order Id", "ice.icefutures.bgw.sbe.v7.0.origorderid", ftypes.STRING, nil, nil, nil, "ExecutionReport_NewMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.original_creation_timestamp = ProtoField.new("Original Creation Timestamp", "ice.icefutures.bgw.sbe.v7.0.originalcreationtimestamp", ftypes.UINT64, nil, nil, nil, "originalCreationTimestamp")
omi_ice_icefutures_bgw_sbe_v7_0.fields.original_system_id = ProtoField.new("Original System Id", "ice.icefutures.bgw.sbe.v7.0.originalsystemid", ftypes.INT64, nil, nil, nil, "originalSystemID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.originator_user_id = ProtoField.new("Originator User Id", "ice.icefutures.bgw.sbe.v7.0.originatoruserid", ftypes.STRING, nil, nil, nil, "originatorUserID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.override_block_min = ProtoField.new("Override Block Min", "ice.icefutures.bgw.sbe.v7.0.overrideblockmin", ftypes.UINT8, nil, nil, nil, "overrideBlockMin")
omi_ice_icefutures_bgw_sbe_v7_0.fields.physical_code = ProtoField.new("Physical Code", "ice.icefutures.bgw.sbe.v7.0.physicalcode", ftypes.STRING, nil, nil, nil, "physicalCode data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.physical_code_data = ProtoField.new("Physical Code Data", "ice.icefutures.bgw.sbe.v7.0.physicalcodedata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.physical_code_length = ProtoField.new("Physical Code Length", "ice.icefutures.bgw.sbe.v7.0.physicalcodelength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.port = ProtoField.new("Port", "ice.icefutures.bgw.sbe.v7.0.port", ftypes.INT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.position_effect = ProtoField.new("Position Effect", "ice.icefutures.bgw.sbe.v7.0.positioneffect", ftypes.STRING, nil, nil, nil, "positionEffect")
omi_ice_icefutures_bgw_sbe_v7_0.fields.poss_dupe = ProtoField.new("Poss Dupe", "ice.icefutures.bgw.sbe.v7.0.possdupe", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "possDupe")
omi_ice_icefutures_bgw_sbe_v7_0.fields.poss_resend = ProtoField.new("Poss Resend", "ice.icefutures.bgw.sbe.v7.0.possresend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "possResend")
omi_ice_icefutures_bgw_sbe_v7_0.fields.price = ProtoField.new("Price", "ice.icefutures.bgw.sbe.v7.0.price", ftypes.DOUBLE)
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_denomination = ProtoField.new("Price Denomination", "ice.icefutures.bgw.sbe.v7.0.pricedenomination", ftypes.STRING, nil, nil, nil, "priceDenomination data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_denomination_data = ProtoField.new("Price Denomination Data", "ice.icefutures.bgw.sbe.v7.0.pricedenominationdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_denomination_length = ProtoField.new("Price Denomination Length", "ice.icefutures.bgw.sbe.v7.0.pricedenominationlength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_optional = ProtoField.new("Price Optional", "ice.icefutures.bgw.sbe.v7.0.priceoptional", ftypes.DOUBLE, nil, nil, nil, "price")
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_type = ProtoField.new("Price Type", "ice.icefutures.bgw.sbe.v7.0.pricetype", ftypes.UINT8, nil, nil, nil, "priceType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_unit = ProtoField.new("Price Unit", "ice.icefutures.bgw.sbe.v7.0.priceunit", ftypes.STRING, nil, nil, nil, "priceUnit data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_unit_data = ProtoField.new("Price Unit Data", "ice.icefutures.bgw.sbe.v7.0.priceunitdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.price_unit_length = ProtoField.new("Price Unit Length", "ice.icefutures.bgw.sbe.v7.0.priceunitlength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_desc = ProtoField.new("Product Desc", "ice.icefutures.bgw.sbe.v7.0.productdesc", ftypes.STRING, nil, nil, nil, "productDesc data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_desc_data = ProtoField.new("Product Desc Data", "ice.icefutures.bgw.sbe.v7.0.productdescdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_desc_length = ProtoField.new("Product Desc Length", "ice.icefutures.bgw.sbe.v7.0.productdesclength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_group = ProtoField.new("Product Group", "ice.icefutures.bgw.sbe.v7.0.productgroup", ftypes.STRING, nil, nil, nil, "productGroup data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_group_data = ProtoField.new("Product Group Data", "ice.icefutures.bgw.sbe.v7.0.productgroupdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_group_length = ProtoField.new("Product Group Length", "ice.icefutures.bgw.sbe.v7.0.productgrouplength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_i_d_optional = ProtoField.new("Product I D Optional", "ice.icefutures.bgw.sbe.v7.0.productidoptional", ftypes.INT32, nil, nil, nil, "productID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_id = ProtoField.new("Product Id", "ice.icefutures.bgw.sbe.v7.0.productid", ftypes.INT32, nil, nil, nil, "productID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_name = ProtoField.new("Product Name", "ice.icefutures.bgw.sbe.v7.0.productname", ftypes.STRING, nil, nil, nil, "productName data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_name_data = ProtoField.new("Product Name Data", "ice.icefutures.bgw.sbe.v7.0.productnamedata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_name_length = ProtoField.new("Product Name Length", "ice.icefutures.bgw.sbe.v7.0.productnamelength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.product_type = ProtoField.new("Product Type", "ice.icefutures.bgw.sbe.v7.0.producttype", ftypes.STRING, nil, nil, nil, "productType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.put_or_call = ProtoField.new("Put Or Call", "ice.icefutures.bgw.sbe.v7.0.putorcall", ftypes.UINT8, nil, nil, nil, "putOrCall")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_ack_status = ProtoField.new("Quote Ack Status", "ice.icefutures.bgw.sbe.v7.0.quoteackstatus", ftypes.UINT16, nil, nil, nil, "quoteAckStatus")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message_no_quote_entries_group = ProtoField.new("Quote Cancel Request Message No Quote Entries Group", "ice.icefutures.bgw.sbe.v7.0.quotecancelrequestmessagenoquoteentriesgroup", ftypes.STRING, nil, nil, nil, "noQuoteEntries")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message_no_quote_entries_groups = ProtoField.new("Quote Cancel Request Message No Quote Entries Groups", "ice.icefutures.bgw.sbe.v7.0.quotecancelrequestmessagenoquoteentriesgroups", ftypes.STRING, nil, nil, nil, "noQuoteEntries Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_type = ProtoField.new("Quote Cancel Type", "ice.icefutures.bgw.sbe.v7.0.quotecanceltype", ftypes.UINT8, nil, nil, nil, "quoteCancelType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_exchange_code = ProtoField.new("Quote Entry Exchange Code", "ice.icefutures.bgw.sbe.v7.0.quoteentryexchangecode", ftypes.INT32, nil, nil, nil, "quoteEntryExchangeCode")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_id = ProtoField.new("Quote Entry Id", "ice.icefutures.bgw.sbe.v7.0.quoteentryid", ftypes.INT32, nil, nil, nil, "quoteEntryID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_reject_reason = ProtoField.new("Quote Entry Reject Reason", "ice.icefutures.bgw.sbe.v7.0.quoteentryrejectreason", ftypes.UINT8, nil, nil, nil, "quoteEntryRejectReason")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_reject_reason_text = ProtoField.new("Quote Entry Reject Reason Text", "ice.icefutures.bgw.sbe.v7.0.quoteentryrejectreasontext", ftypes.STRING, nil, nil, nil, "quoteEntryRejectReasonText")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_id = ProtoField.new("Quote Id", "ice.icefutures.bgw.sbe.v7.0.quoteid", ftypes.INT64, nil, nil, nil, "quoteID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_reject_reason = ProtoField.new("Quote Reject Reason", "ice.icefutures.bgw.sbe.v7.0.quoterejectreason", ftypes.UINT8, nil, nil, nil, "quoteRejectReason")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_set_id = ProtoField.new("Quote Set Id", "ice.icefutures.bgw.sbe.v7.0.quotesetid", ftypes.INT32, nil, nil, nil, "quoteSetID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.raw_data = ProtoField.new("Raw Data", "ice.icefutures.bgw.sbe.v7.0.rawdata", ftypes.STRING, nil, nil, nil, "rawData")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ref_sequence_id = ProtoField.new("Ref Sequence Id", "ice.icefutures.bgw.sbe.v7.0.refsequenceid", ftypes.UINT32, nil, nil, nil, "refSequenceId")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ref_sprd_product_id = ProtoField.new("Ref Sprd Product Id", "ice.icefutures.bgw.sbe.v7.0.refsprdproductid", ftypes.INT32, nil, nil, nil, "refSprdProductID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.reject_reason = ProtoField.new("Reject Reason", "ice.icefutures.bgw.sbe.v7.0.rejectreason", ftypes.UINT8, nil, nil, nil, "rejectReason")
omi_ice_icefutures_bgw_sbe_v7_0.fields.reject_response_to = ProtoField.new("Reject Response To", "ice.icefutures.bgw.sbe.v7.0.rejectresponseto", ftypes.UINT8, nil, nil, nil, "rejectResponseTo")
omi_ice_icefutures_bgw_sbe_v7_0.fields.reserved_3_to_8 = ProtoField.new("Reserved 3 To 8", "ice.icefutures.bgw.sbe.v7.0.reserved3to8", ftypes.UINT8, nil, base.DEC, 0xFC, "6 reserved bits")
omi_ice_icefutures_bgw_sbe_v7_0.fields.reserved_bits = ProtoField.new("Reserved Bits", "ice.icefutures.bgw.sbe.v7.0.reservedbits", ftypes.UINT8, nil, base.DEC, 0xFC, "Bits reserved for future use")
omi_ice_icefutures_bgw_sbe_v7_0.fields.rfc_status = ProtoField.new("Rfc Status", "ice.icefutures.bgw.sbe.v7.0.rfcstatus", ftypes.UINT8, nil, nil, nil, "rfcStatus")
omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_futures_allowed = ProtoField.new("Rfq Futures Allowed", "ice.icefutures.bgw.sbe.v7.0.rfqfuturesallowed", ftypes.UINT8, nil, nil, nil, "rfqFuturesAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_options_allowed = ProtoField.new("Rfq Options Allowed", "ice.icefutures.bgw.sbe.v7.0.rfqoptionsallowed", ftypes.UINT8, nil, nil, nil, "rfqOptionsAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_req_id = ProtoField.new("Rfq Req Id", "ice.icefutures.bgw.sbe.v7.0.rfqreqid", ftypes.INT64, nil, nil, nil, "rfqReqID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_system_id = ProtoField.new("Rfq System Id", "ice.icefutures.bgw.sbe.v7.0.rfqsystemid", ftypes.INT64, nil, nil, nil, "rfqSystemID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.risk_protection_reset = ProtoField.new("Risk Protection Reset", "ice.icefutures.bgw.sbe.v7.0.riskprotectionreset", ftypes.UINT8, nil, nil, nil, "riskProtectionReset")
omi_ice_icefutures_bgw_sbe_v7_0.fields.schema_id = ProtoField.new("Schema Id", "ice.icefutures.bgw.sbe.v7.0.schemaid", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.screen_last_trade_date = ProtoField.new("Screen Last Trade Date", "ice.icefutures.bgw.sbe.v7.0.screenlasttradedate", ftypes.UINT16, nil, nil, nil, "screenLastTradeDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.screen_tick_value = ProtoField.new("Screen Tick Value", "ice.icefutures.bgw.sbe.v7.0.screentickvalue", ftypes.DOUBLE, nil, nil, nil, "screenTickValue")
omi_ice_icefutures_bgw_sbe_v7_0.fields.secondary_exec_id = ProtoField.new("Secondary Exec Id", "ice.icefutures.bgw.sbe.v7.0.secondaryexecid", ftypes.INT64, nil, nil, nil, "secondaryExecID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_alt_id = ProtoField.new("Security Alt Id", "ice.icefutures.bgw.sbe.v7.0.securityaltid", ftypes.STRING, nil, nil, nil, "ISIN of equity related market if securityAltIDSource is 4 or as required by MiFID if securityAltIDSource is U4")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_alt_id_source = ProtoField.new("Security Alt Id Source", "ice.icefutures.bgw.sbe.v7.0.securityaltidsource", ftypes.STRING, nil, nil, nil, "securityAltIDSource")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_block_details_group = ProtoField.new("Security Definition Report Message No Block Details Group", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportmessagenoblockdetailsgroup", ftypes.STRING, nil, nil, nil, "noBlockDetails")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_block_details_groups = ProtoField.new("Security Definition Report Message No Block Details Groups", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportmessagenoblockdetailsgroups", ftypes.STRING, nil, nil, nil, "noBlockDetails Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_security_alt_i_d_group = ProtoField.new("Security Definition Report Message No Security Alt I D Group", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportmessagenosecurityaltidgroup", ftypes.STRING, nil, nil, nil, "noSecurityAltID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_security_alt_i_d_groups = ProtoField.new("Security Definition Report Message No Security Alt I D Groups", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportmessagenosecurityaltidgroups", ftypes.STRING, nil, nil, nil, "noSecurityAltID Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_block_details_group = ProtoField.new("Security Definition Report Strategy Message No Block Details Group", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenoblockdetailsgroup", ftypes.STRING, nil, nil, nil, "noBlockDetails")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_block_details_groups = ProtoField.new("Security Definition Report Strategy Message No Block Details Groups", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenoblockdetailsgroups", ftypes.STRING, nil, nil, nil, "noBlockDetails Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_legs_group = ProtoField.new("Security Definition Report Strategy Message No Legs Group", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenolegsgroup", ftypes.STRING, nil, nil, nil, "noLegs")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_legs_groups = ProtoField.new("Security Definition Report Strategy Message No Legs Groups", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenolegsgroups", ftypes.STRING, nil, nil, nil, "noLegs Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_security_alt_i_d_group = ProtoField.new("Security Definition Report Strategy Message No Security Alt I D Group", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenosecurityaltidgroup", ftypes.STRING, nil, nil, nil, "noSecurityAltID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_security_alt_i_d_groups = ProtoField.new("Security Definition Report Strategy Message No Security Alt I D Groups", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenosecurityaltidgroups", ftypes.STRING, nil, nil, nil, "noSecurityAltID Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message_no_legs_group = ProtoField.new("Security Definition Request Create Strategy Message No Legs Group", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionrequestcreatestrategymessagenolegsgroup", ftypes.STRING, nil, nil, nil, "noLegs")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message_no_legs_groups = ProtoField.new("Security Definition Request Create Strategy Message No Legs Groups", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionrequestcreatestrategymessagenolegsgroups", ftypes.STRING, nil, nil, nil, "noLegs Block")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_desc = ProtoField.new("Security Desc", "ice.icefutures.bgw.sbe.v7.0.securitydesc", ftypes.STRING, nil, nil, nil, "securityDesc data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_desc_data = ProtoField.new("Security Desc Data", "ice.icefutures.bgw.sbe.v7.0.securitydescdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_desc_length = ProtoField.new("Security Desc Length", "ice.icefutures.bgw.sbe.v7.0.securitydesclength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_exchange = ProtoField.new("Security Exchange", "ice.icefutures.bgw.sbe.v7.0.securityexchange", ftypes.STRING, nil, nil, nil, "securityExchange data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_exchange_data = ProtoField.new("Security Exchange Data", "ice.icefutures.bgw.sbe.v7.0.securityexchangedata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_exchange_length = ProtoField.new("Security Exchange Length", "ice.icefutures.bgw.sbe.v7.0.securityexchangelength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_id = ProtoField.new("Security Id", "ice.icefutures.bgw.sbe.v7.0.securityid", ftypes.STRING, nil, nil, nil, "securityID data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_id_data = ProtoField.new("Security Id Data", "ice.icefutures.bgw.sbe.v7.0.securityiddata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_id_length = ProtoField.new("Security Id Length", "ice.icefutures.bgw.sbe.v7.0.securityidlength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_req_id = ProtoField.new("Security Req Id", "ice.icefutures.bgw.sbe.v7.0.securityreqid", ftypes.INT32, nil, nil, nil, "securityReqID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_request_type = ProtoField.new("Security Request Type", "ice.icefutures.bgw.sbe.v7.0.securityrequesttype", ftypes.UINT8, nil, nil, nil, "securityRequestType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_response_id = ProtoField.new("Security Response Id", "ice.icefutures.bgw.sbe.v7.0.securityresponseid", ftypes.INT32, nil, nil, nil, "securityResponseID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_response_type = ProtoField.new("Security Response Type", "ice.icefutures.bgw.sbe.v7.0.securityresponsetype", ftypes.UINT8, nil, nil, nil, "securityResponseType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_sub_type = ProtoField.new("Security Sub Type", "ice.icefutures.bgw.sbe.v7.0.securitysubtype", ftypes.INT16, nil, nil, nil, "securitySubType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_sub_type_optional = ProtoField.new("Security Sub Type Optional", "ice.icefutures.bgw.sbe.v7.0.securitysubtypeoptional", ftypes.INT16, nil, nil, nil, "securitySubType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_trading_status = ProtoField.new("Security Trading Status", "ice.icefutures.bgw.sbe.v7.0.securitytradingstatus", ftypes.UINT8, nil, nil, nil, "securityTradingStatus")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_type = ProtoField.new("Security Type", "ice.icefutures.bgw.sbe.v7.0.securitytype", ftypes.UINT8, nil, nil, nil, "securityType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_type_optional = ProtoField.new("Security Type Optional", "ice.icefutures.bgw.sbe.v7.0.securitytypeoptional", ftypes.UINT8, nil, nil, nil, "securityType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.self_block_allowed = ProtoField.new("Self Block Allowed", "ice.icefutures.bgw.sbe.v7.0.selfblockallowed", ftypes.UINT8, nil, nil, nil, "selfBlockAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.self_match_prevention_id = ProtoField.new("Self Match Prevention Id", "ice.icefutures.bgw.sbe.v7.0.selfmatchpreventionid", ftypes.INT64, nil, nil, nil, "selfMatchPreventionID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.self_match_prevention_instruction = ProtoField.new("Self Match Prevention Instruction", "ice.icefutures.bgw.sbe.v7.0.selfmatchpreventioninstruction", ftypes.STRING, nil, nil, nil, "selfMatchPreventionInstruction")
omi_ice_icefutures_bgw_sbe_v7_0.fields.send_time_utc = ProtoField.new("Send Time", "ice.icefutures.bgw.sbe.v7.0.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC timestamp of when the message was sent, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_ice_icefutures_bgw_sbe_v7_0.fields.send_time = ProtoField.new("Send Time", "ice.icefutures.bgw.sbe.v7.0.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC timestamp of when the message was sent, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_ice_icefutures_bgw_sbe_v7_0.fields.sequence_id = ProtoField.new("Sequence Id", "ice.icefutures.bgw.sbe.v7.0.sequenceid", ftypes.UINT32, nil, nil, nil, "Outbound sequence number assigned per Bgw session, reset to 1 at the start of each trading session")
omi_ice_icefutures_bgw_sbe_v7_0.fields.settl_method = ProtoField.new("Settl Method", "ice.icefutures.bgw.sbe.v7.0.settlmethod", ftypes.STRING, nil, nil, nil, "settlMethod")
omi_ice_icefutures_bgw_sbe_v7_0.fields.severity_level = ProtoField.new("Severity Level", "ice.icefutures.bgw.sbe.v7.0.severitylevel", ftypes.UINT8, nil, nil, nil, "severityLevel")
omi_ice_icefutures_bgw_sbe_v7_0.fields.side = ProtoField.new("Side", "ice.icefutures.bgw.sbe.v7.0.side", ftypes.UINT8)
omi_ice_icefutures_bgw_sbe_v7_0.fields.side_optional = ProtoField.new("Side Optional", "ice.icefutures.bgw.sbe.v7.0.sideoptional", ftypes.UINT8, nil, nil, nil, "side")
omi_ice_icefutures_bgw_sbe_v7_0.fields.start_date = ProtoField.new("Start Date", "ice.icefutures.bgw.sbe.v7.0.startdate", ftypes.UINT16, nil, nil, nil, "startDate")
omi_ice_icefutures_bgw_sbe_v7_0.fields.status = ProtoField.new("Status", "ice.icefutures.bgw.sbe.v7.0.status", ftypes.UINT8)
omi_ice_icefutures_bgw_sbe_v7_0.fields.stop_elected = ProtoField.new("Stop Elected", "ice.icefutures.bgw.sbe.v7.0.stopelected", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "stopElected")
omi_ice_icefutures_bgw_sbe_v7_0.fields.stop_limit_price_changed = ProtoField.new("Stop Limit Price Changed", "ice.icefutures.bgw.sbe.v7.0.stoplimitpricechanged", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "stopLimitPriceChanged")
omi_ice_icefutures_bgw_sbe_v7_0.fields.stop_px = ProtoField.new("Stop Px", "ice.icefutures.bgw.sbe.v7.0.stoppx", ftypes.DOUBLE, nil, nil, nil, "stopPx")
omi_ice_icefutures_bgw_sbe_v7_0.fields.stops_allowed = ProtoField.new("Stops Allowed", "ice.icefutures.bgw.sbe.v7.0.stopsallowed", ftypes.UINT8, nil, nil, nil, "stopsAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.strategy_security_id = ProtoField.new("Strategy Security Id", "ice.icefutures.bgw.sbe.v7.0.strategysecurityid", ftypes.STRING, nil, nil, nil, "strategySecurityID data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.strategy_security_id_data = ProtoField.new("Strategy Security Id Data", "ice.icefutures.bgw.sbe.v7.0.strategysecurityiddata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.strategy_security_id_length = ProtoField.new("Strategy Security Id Length", "ice.icefutures.bgw.sbe.v7.0.strategysecurityidlength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.strike_exercise_style = ProtoField.new("Strike Exercise Style", "ice.icefutures.bgw.sbe.v7.0.strikeexercisestyle", ftypes.UINT8, nil, nil, nil, "strikeExerciseStyle")
omi_ice_icefutures_bgw_sbe_v7_0.fields.strike_price = ProtoField.new("Strike Price", "ice.icefutures.bgw.sbe.v7.0.strikeprice", ftypes.DOUBLE, nil, nil, nil, "strikePrice")
omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_id = ProtoField.new("Strip Id", "ice.icefutures.bgw.sbe.v7.0.stripid", ftypes.INT32, nil, nil, nil, "stripID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_name = ProtoField.new("Strip Name", "ice.icefutures.bgw.sbe.v7.0.stripname", ftypes.STRING, nil, nil, nil, "stripName data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_name_data = ProtoField.new("Strip Name Data", "ice.icefutures.bgw.sbe.v7.0.stripnamedata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_name_length = ProtoField.new("Strip Name Length", "ice.icefutures.bgw.sbe.v7.0.stripnamelength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_type = ProtoField.new("Strip Type", "ice.icefutures.bgw.sbe.v7.0.striptype", ftypes.INT16, nil, nil, nil, "stripType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.success = ProtoField.new("Success", "ice.icefutures.bgw.sbe.v7.0.success", ftypes.UINT8)
omi_ice_icefutures_bgw_sbe_v7_0.fields.supported_schema_version = ProtoField.new("Supported Schema Version", "ice.icefutures.bgw.sbe.v7.0.supportedschemaversion", ftypes.STRING, nil, nil, nil, "supportedSchemaVersion")
omi_ice_icefutures_bgw_sbe_v7_0.fields.symbol = ProtoField.new("Symbol", "ice.icefutures.bgw.sbe.v7.0.symbol", ftypes.INT32)
omi_ice_icefutures_bgw_sbe_v7_0.fields.symbol_optional = ProtoField.new("Symbol Optional", "ice.icefutures.bgw.sbe.v7.0.symboloptional", ftypes.INT32, nil, nil, nil, "symbol")
omi_ice_icefutures_bgw_sbe_v7_0.fields.system_id = ProtoField.new("System Id", "ice.icefutures.bgw.sbe.v7.0.systemid", ftypes.INT64, nil, nil, nil, "systemID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.system_sequence_id = ProtoField.new("System Sequence Id", "ice.icefutures.bgw.sbe.v7.0.systemsequenceid", ftypes.INT32, nil, nil, nil, "systemSequenceID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.template_id = ProtoField.new("Template Id", "ice.icefutures.bgw.sbe.v7.0.templateid", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.test_market_indicator = ProtoField.new("Test Market Indicator", "ice.icefutures.bgw.sbe.v7.0.testmarketindicator", ftypes.UINT8, nil, nil, nil, "testMarketIndicator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.test_market_indicator_optional = ProtoField.new("Test Market Indicator Optional", "ice.icefutures.bgw.sbe.v7.0.testmarketindicatoroptional", ftypes.UINT8, nil, nil, nil, "testMarketIndicator")
omi_ice_icefutures_bgw_sbe_v7_0.fields.text = ProtoField.new("Text", "ice.icefutures.bgw.sbe.v7.0.text", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.text_data = ProtoField.new("Text Data", "ice.icefutures.bgw.sbe.v7.0.textdata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.text_length = ProtoField.new("Text Length", "ice.icefutures.bgw.sbe.v7.0.textlength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.text_var_string_16_null = ProtoField.new("Text var String 16 Null", "ice.icefutures.bgw.sbe.v7.0.textvarstring16null", ftypes.STRING, nil, nil, nil, "text data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.tick_value = ProtoField.new("Tick Value", "ice.icefutures.bgw.sbe.v7.0.tickvalue", ftypes.DOUBLE, nil, nil, nil, "tickValue")
omi_ice_icefutures_bgw_sbe_v7_0.fields.time_in_force = ProtoField.new("Time In Force", "ice.icefutures.bgw.sbe.v7.0.timeinforce", ftypes.UINT8, nil, nil, nil, "timeInForce")
omi_ice_icefutures_bgw_sbe_v7_0.fields.time_in_force_optional = ProtoField.new("Time In Force Optional", "ice.icefutures.bgw.sbe.v7.0.timeinforceoptional", ftypes.UINT8, nil, nil, nil, "timeInForce")
omi_ice_icefutures_bgw_sbe_v7_0.fields.time_priority_utc = ProtoField.new("Time Priority", "ice.icefutures.bgw.sbe.v7.0.timepriority.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "timePriority")
omi_ice_icefutures_bgw_sbe_v7_0.fields.time_priority = ProtoField.new("Time Priority", "ice.icefutures.bgw.sbe.v7.0.timepriority", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "timePriority")
omi_ice_icefutures_bgw_sbe_v7_0.fields.trade_flags = ProtoField.new("Trade Flags", "ice.icefutures.bgw.sbe.v7.0.tradeflags", ftypes.STRING, nil, nil, nil, "TradeFlags bit set")
omi_ice_icefutures_bgw_sbe_v7_0.fields.trade_type = ProtoField.new("Trade Type", "ice.icefutures.bgw.sbe.v7.0.tradetype", ftypes.STRING, nil, nil, nil, "tradeType")
omi_ice_icefutures_bgw_sbe_v7_0.fields.trading_capacity = ProtoField.new("Trading Capacity", "ice.icefutures.bgw.sbe.v7.0.tradingcapacity", ftypes.UINT8, nil, nil, nil, "tradingCapacity")
omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_details = ProtoField.new("Transact Details", "ice.icefutures.bgw.sbe.v7.0.transactdetails", ftypes.STRING, nil, nil, nil, "transactDetails")
omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_utc = ProtoField.new("Transact Time", "ice.icefutures.bgw.sbe.v7.0.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "transactTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time = ProtoField.new("Transact Time", "ice.icefutures.bgw.sbe.v7.0.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "transactTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_optional_utc = ProtoField.new("Transact Time Optional", "ice.icefutures.bgw.sbe.v7.0.transacttimeoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "transactTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_optional = ProtoField.new("Transact Time Optional", "ice.icefutures.bgw.sbe.v7.0.transacttimeoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "transactTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_utc_timestamp_utc = ProtoField.new("Transact Time Utc Timestamp", "ice.icefutures.bgw.sbe.v7.0.transacttimeutctimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "transactTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_utc_timestamp = ProtoField.new("Transact Time Utc Timestamp", "ice.icefutures.bgw.sbe.v7.0.transacttimeutctimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "transactTime")
omi_ice_icefutures_bgw_sbe_v7_0.fields.uds_futures_allowed = ProtoField.new("Uds Futures Allowed", "ice.icefutures.bgw.sbe.v7.0.udsfuturesallowed", ftypes.UINT8, nil, nil, nil, "udsFuturesAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.uds_options_allowed = ProtoField.new("Uds Options Allowed", "ice.icefutures.bgw.sbe.v7.0.udsoptionsallowed", ftypes.UINT8, nil, nil, nil, "udsOptionsAllowed")
omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_product = ProtoField.new("Underlying Product", "ice.icefutures.bgw.sbe.v7.0.underlyingproduct", ftypes.INT32, nil, nil, nil, "underlyingProduct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_security_id = ProtoField.new("Underlying Security Id", "ice.icefutures.bgw.sbe.v7.0.underlyingsecurityid", ftypes.INT32, nil, nil, nil, "underlyingSecurityID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_strategy_symbol = ProtoField.new("Underlying Strategy Symbol", "ice.icefutures.bgw.sbe.v7.0.underlyingstrategysymbol", ftypes.INT32, nil, nil, nil, "underlyingStrategySymbol")
omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "ice.icefutures.bgw.sbe.v7.0.underlyingsymbol", ftypes.INT32, nil, nil, nil, "underlyingSymbol")
omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_symbol_optional = ProtoField.new("Underlying Symbol Optional", "ice.icefutures.bgw.sbe.v7.0.underlyingsymboloptional", ftypes.INT32, nil, nil, nil, "underlyingSymbol")
omi_ice_icefutures_bgw_sbe_v7_0.fields.unit_of_measure = ProtoField.new("Unit Of Measure", "ice.icefutures.bgw.sbe.v7.0.unitofmeasure", ftypes.STRING, nil, nil, nil, "unitOfMeasure data struct")
omi_ice_icefutures_bgw_sbe_v7_0.fields.unit_of_measure_data = ProtoField.new("Unit Of Measure Data", "ice.icefutures.bgw.sbe.v7.0.unitofmeasuredata", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.unit_of_measure_length = ProtoField.new("Unit Of Measure Length", "ice.icefutures.bgw.sbe.v7.0.unitofmeasurelength", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.user_id = ProtoField.new("User Id", "ice.icefutures.bgw.sbe.v7.0.userid", ftypes.STRING, nil, nil, nil, "userID")
omi_ice_icefutures_bgw_sbe_v7_0.fields.version = ProtoField.new("Version", "ice.icefutures.bgw.sbe.v7.0.version", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.waiver_indicator = ProtoField.new("Waiver Indicator", "ice.icefutures.bgw.sbe.v7.0.waiverindicator", ftypes.UINT8, nil, nil, nil, "waiverIndicator")

-- Ice IceFutures Bgw Sbe 7.0 Framing
omi_ice_icefutures_bgw_sbe_v7_0.fields.message_header = ProtoField.new("Message Header", "ice.icefutures.bgw.sbe.v7.0.messageheader", ftypes.STRING, nil, nil, nil, "Ice Binary Order Gateway Sbe message header")
omi_ice_icefutures_bgw_sbe_v7_0.fields.packet = ProtoField.new("Packet", "ice.icefutures.bgw.sbe.v7.0.packet", ftypes.STRING, nil, nil, nil, "Simple Open Frame Packet")
omi_ice_icefutures_bgw_sbe_v7_0.fields.simple_open_frame = ProtoField.new("Simple Open Frame", "ice.icefutures.bgw.sbe.v7.0.simpleopenframe", ftypes.STRING)
omi_ice_icefutures_bgw_sbe_v7_0.fields.simple_open_framing_header = ProtoField.new("Simple Open Framing Header", "ice.icefutures.bgw.sbe.v7.0.simpleopenframingheader", ftypes.STRING)

-- Ice IceFutures Bgw 7.0 Application Messages
omi_ice_icefutures_bgw_sbe_v7_0.fields.cancel_replace_request_message = ProtoField.new("Cancel Replace Request Message", "ice.icefutures.bgw.sbe.v7.0.cancelreplacerequestmessage", ftypes.STRING, nil, nil, nil, "CancelReplaceRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.cancel_request_message = ProtoField.new("Cancel Request Message", "ice.icefutures.bgw.sbe.v7.0.cancelrequestmessage", ftypes.STRING, nil, nil, nil, "CancelRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_cancel_message = ProtoField.new("Execution Report Cancel Message", "ice.icefutures.bgw.sbe.v7.0.executionreportcancelmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_CancelMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_modify_message = ProtoField.new("Execution Report Modify Message", "ice.icefutures.bgw.sbe.v7.0.executionreportmodifymessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_ModifyMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_new_message = ProtoField.new("Execution Report New Message", "ice.icefutures.bgw.sbe.v7.0.executionreportnewmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_NewMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_reject_message = ProtoField.new("Execution Report Reject Message", "ice.icefutures.bgw.sbe.v7.0.executionreportrejectmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_RejectMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_snapshot_message = ProtoField.new("Execution Report Snapshot Message", "ice.icefutures.bgw.sbe.v7.0.executionreportsnapshotmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_SnapshotMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_trade_message = ProtoField.new("Execution Report Trade Message", "ice.icefutures.bgw.sbe.v7.0.executionreporttrademessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_TradeMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_report_message = ProtoField.new("Ip Report Message", "ice.icefutures.bgw.sbe.v7.0.ipreportmessage", ftypes.STRING, nil, nil, nil, "IPReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_request_message = ProtoField.new("Ip Request Message", "ice.icefutures.bgw.sbe.v7.0.iprequestmessage", ftypes.STRING, nil, nil, nil, "IPRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message = ProtoField.new("Mass Quote Report Message", "ice.icefutures.bgw.sbe.v7.0.massquotereportmessage", ftypes.STRING, nil, nil, nil, "MassQuoteReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message = ProtoField.new("Mass Quote Request Message", "ice.icefutures.bgw.sbe.v7.0.massquoterequestmessage", ftypes.STRING, nil, nil, nil, "MassQuoteRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_report_message = ProtoField.new("New Order Cross Report Message", "ice.icefutures.bgw.sbe.v7.0.newordercrossreportmessage", ftypes.STRING, nil, nil, nil, "NewOrderCrossReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message = ProtoField.new("New Order Cross Request Message", "ice.icefutures.bgw.sbe.v7.0.newordercrossrequestmessage", ftypes.STRING, nil, nil, nil, "NewOrderCrossRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_request_message = ProtoField.new("New Order Request Message", "ice.icefutures.bgw.sbe.v7.0.neworderrequestmessage", ftypes.STRING, nil, nil, nil, "NewOrderRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.news_message = ProtoField.new("News Message", "ice.icefutures.bgw.sbe.v7.0.newsmessage", ftypes.STRING, nil, nil, nil, "NewsMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_mass_cancel_report_message = ProtoField.new("Order Mass Cancel Report Message", "ice.icefutures.bgw.sbe.v7.0.ordermasscancelreportmessage", ftypes.STRING, nil, nil, nil, "OrderMassCancelReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.order_mass_cancel_request_message = ProtoField.new("Order Mass Cancel Request Message", "ice.icefutures.bgw.sbe.v7.0.ordermasscancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderMassCancelRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message = ProtoField.new("Quote Cancel Request Message", "ice.icefutures.bgw.sbe.v7.0.quotecancelrequestmessage", ftypes.STRING, nil, nil, nil, "QuoteCancelRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_report_message = ProtoField.new("Quote Report Message", "ice.icefutures.bgw.sbe.v7.0.quotereportmessage", ftypes.STRING, nil, nil, nil, "QuoteReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_request_message = ProtoField.new("Quote Request Message", "ice.icefutures.bgw.sbe.v7.0.quoterequestmessage", ftypes.STRING, nil, nil, nil, "QuoteRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_reject_message = ProtoField.new("Security Definition Reject Message", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionrejectmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionRejectMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message = ProtoField.new("Security Definition Report Message", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_product_message = ProtoField.new("Security Definition Report Product Message", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportproductmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionReport_ProductMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message = ProtoField.new("Security Definition Report Strategy Message", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionReport_StrategyMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_flex_message = ProtoField.new("Security Definition Request Create Flex Message", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionrequestcreateflexmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionRequest_CreateFlexMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message = ProtoField.new("Security Definition Request Create Strategy Message", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionrequestcreatestrategymessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionRequest_CreateStrategyMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_message = ProtoField.new("Security Definition Request Message", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "SecurityDefinitionRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.simple_open_framing_header_message = ProtoField.new("Simple Open Framing Header Message", "ice.icefutures.bgw.sbe.v7.0.simpleopenframingheadermessage", ftypes.STRING, nil, nil, nil, "SimpleOpenFramingHeaderMessage")

-- Ice IceFutures Bgw 7.0 Session Messages
omi_ice_icefutures_bgw_sbe_v7_0.fields.error_message = ProtoField.new("Error Message", "ice.icefutures.bgw.sbe.v7.0.errormessage", ftypes.STRING, nil, nil, nil, "ErrorMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.heart_beat_message = ProtoField.new("Heart Beat Message", "ice.icefutures.bgw.sbe.v7.0.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "HeartBeatMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.logon_report_message = ProtoField.new("Logon Report Message", "ice.icefutures.bgw.sbe.v7.0.logonreportmessage", ftypes.STRING, nil, nil, nil, "LogonReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.logon_request_message = ProtoField.new("Logon Request Message", "ice.icefutures.bgw.sbe.v7.0.logonrequestmessage", ftypes.STRING, nil, nil, nil, "LogonRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.logout_report_message = ProtoField.new("Logout Report Message", "ice.icefutures.bgw.sbe.v7.0.logoutreportmessage", ftypes.STRING, nil, nil, nil, "LogoutReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.logout_request_message = ProtoField.new("Logout Request Message", "ice.icefutures.bgw.sbe.v7.0.logoutrequestmessage", ftypes.STRING, nil, nil, nil, "LogoutRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.resend_report_message = ProtoField.new("Resend Report Message", "ice.icefutures.bgw.sbe.v7.0.resendreportmessage", ftypes.STRING, nil, nil, nil, "ResendReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.resend_request_message = ProtoField.new("Resend Request Message", "ice.icefutures.bgw.sbe.v7.0.resendrequestmessage", ftypes.STRING, nil, nil, nil, "ResendRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.sequence_reset_message = ProtoField.new("Sequence Reset Message", "ice.icefutures.bgw.sbe.v7.0.sequenceresetmessage", ftypes.STRING, nil, nil, nil, "SequenceResetMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logon_report_message = ProtoField.new("Trader Logon Report Message", "ice.icefutures.bgw.sbe.v7.0.traderlogonreportmessage", ftypes.STRING, nil, nil, nil, "TraderLogonReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logon_request_message = ProtoField.new("Trader Logon Request Message", "ice.icefutures.bgw.sbe.v7.0.traderlogonrequestmessage", ftypes.STRING, nil, nil, nil, "TraderLogonRequestMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logout_report_message = ProtoField.new("Trader Logout Report Message", "ice.icefutures.bgw.sbe.v7.0.traderlogoutreportmessage", ftypes.STRING, nil, nil, nil, "TraderLogoutReportMessage")
omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logout_request_message = ProtoField.new("Trader Logout Request Message", "ice.icefutures.bgw.sbe.v7.0.traderlogoutrequestmessage", ftypes.STRING, nil, nil, nil, "TraderLogoutRequestMessage")

-- Ice IceFutures Bgw Sbe 7.0 Generated Fields
omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_report_message_no_users_group_index = ProtoField.new("I P Report Message No Users Group Index", "ice.icefutures.bgw.sbe.v7.0.ipreportmessagenousersgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_request_message_no_users_group_index = ProtoField.new("I P Request Message No Users Group Index", "ice.icefutures.bgw.sbe.v7.0.iprequestmessagenousersgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message_no_quote_sets_group_index = ProtoField.new("Mass Quote Report Message No Quote Sets Group Index", "ice.icefutures.bgw.sbe.v7.0.massquotereportmessagenoquotesetsgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message_no_quote_sets_group_index = ProtoField.new("Mass Quote Request Message No Quote Sets Group Index", "ice.icefutures.bgw.sbe.v7.0.massquoterequestmessagenoquotesetsgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_legs_group_index = ProtoField.new("New Order Cross Request Message No Legs Group Index", "ice.icefutures.bgw.sbe.v7.0.newordercrossrequestmessagenolegsgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_sides_group_index = ProtoField.new("New Order Cross Request Message No Sides Group Index", "ice.icefutures.bgw.sbe.v7.0.newordercrossrequestmessagenosidesgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message_no_quote_entries_group_index = ProtoField.new("Quote Cancel Request Message No Quote Entries Group Index", "ice.icefutures.bgw.sbe.v7.0.quotecancelrequestmessagenoquoteentriesgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_block_details_group_index = ProtoField.new("Security Definition Report Message No Block Details Group Index", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportmessagenoblockdetailsgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_security_alt_i_d_group_index = ProtoField.new("Security Definition Report Message No Security Alt I D Group Index", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportmessagenosecurityaltidgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_block_details_group_index = ProtoField.new("Security Definition Report Strategy Message No Block Details Group Index", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenoblockdetailsgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_legs_group_index = ProtoField.new("Security Definition Report Strategy Message No Legs Group Index", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenolegsgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_security_alt_i_d_group_index = ProtoField.new("Security Definition Report Strategy Message No Security Alt I D Group Index", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionreportstrategymessagenosecurityaltidgroupindex", ftypes.UINT16)
omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message_no_legs_group_index = ProtoField.new("Security Definition Request Create Strategy Message No Legs Group Index", "ice.icefutures.bgw.sbe.v7.0.securitydefinitionrequestcreatestrategymessagenolegsgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_ice_icefutures_bgw_sbe_v7_0.experts.undecoded = ProtoExpert.new("ice.icefutures.bgw.sbe.v7.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_ice_icefutures_bgw_sbe_v7_0.experts.trailing_bytes = ProtoExpert.new("ice.icefutures.bgw.sbe.v7.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_ice_icefutures_bgw_sbe_v7_0.experts.message_length_too_small = ProtoExpert.new("ice.icefutures.bgw.sbe.v7.0.messagelengthtoosmall", "Message Length too small to reach the end of its Simple Open Framing Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Ice IceFutures Bgw Sbe 7.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
ice_icefutures_bgw_sbe_v7_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Ice IceFutures Bgw Sbe 7.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.session_messages = true
show.repeating_groups = true
show.headers = true
show.indexes = true

-- Register Ice IceFutures Bgw Sbe 7.0 Show Options
omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_ice_icefutures_bgw_sbe_v7_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_ice_icefutures_bgw_sbe_v7_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_application_messages then
    show.application_messages = omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_application_messages
  end
  if show.headers ~= omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_headers then
    show.headers = omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_headers
  end
  if show.repeating_groups ~= omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_session_messages then
    show.session_messages = omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_session_messages
  end
  if show.structs ~= omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_structs then
    show.structs = omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_structs
  end
  if show.indexes ~= omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_indexes then
    show.indexes = omi_ice_icefutures_bgw_sbe_v7_0.prefs.show_indexes
  end
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format ~= omi_ice_icefutures_bgw_sbe_v7_0.prefs.timestamp_format then
    ice_icefutures_bgw_sbe_v7_0.timestamp_format = omi_ice_icefutures_bgw_sbe_v7_0.prefs.timestamp_format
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
-- Ice IceFutures Bgw Sbe 7.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Alloc Handl Inst

ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst = {}

-- Size: Alloc Handl Inst
ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.size = 1

-- Display: Alloc Handl Inst
ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Alloc Handl Inst: No Value"
  end

  if value == "A" then
    return "Alloc Handl Inst: Apt (A)"
  end
  if value == "G" then
    return "Alloc Handl Inst: G (G)"
  end
  if value == 0 then
    return "Alloc Handl Inst: No Value"
  end

  return "Alloc Handl Inst: Unknown("..value..")"
end

-- Dissect: Alloc Handl Inst
ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Alloc Handl Inst: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.alloc_handl_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Allocation Account

ice_icefutures_bgw_sbe_v7_0.allocation_account = {}

-- Size: Allocation Account
ice_icefutures_bgw_sbe_v7_0.allocation_account.size = 20

-- Display: Allocation Account
ice_icefutures_bgw_sbe_v7_0.allocation_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Allocation Account: No Value"
  end

  return "Allocation Account: "..value
end

-- Dissect: Allocation Account
ice_icefutures_bgw_sbe_v7_0.allocation_account.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.allocation_account.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.allocation_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Allocation Account: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.allocation_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aon Allowed

ice_icefutures_bgw_sbe_v7_0.aon_allowed = {}

-- Size: Aon Allowed
ice_icefutures_bgw_sbe_v7_0.aon_allowed.size = 1

-- Parse: Aon Allowed
ice_icefutures_bgw_sbe_v7_0.aon_allowed.parse = TvbRange.uint

-- Display: Aon Allowed
ice_icefutures_bgw_sbe_v7_0.aon_allowed.display = function(value)
  if value == 0 then
    return "Aon Allowed: False (0)"
  end
  if value == 1 then
    return "Aon Allowed: True (1)"
  end
  if value == 255 then
    return "Aon Allowed: No Value"
  end

  return "Aon Allowed: Unknown("..value..")"
end

-- Dissect: Aon Allowed
ice_icefutures_bgw_sbe_v7_0.aon_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.aon_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.aon_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.aon_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.aon_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Application Name

ice_icefutures_bgw_sbe_v7_0.application_name = {}

-- Size: Application Name
ice_icefutures_bgw_sbe_v7_0.application_name.size = 30

-- Display: Application Name
ice_icefutures_bgw_sbe_v7_0.application_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Application Name: No Value"
  end

  return "Application Name: "..value
end

-- Dissect: Application Name
ice_icefutures_bgw_sbe_v7_0.application_name.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.application_name.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.application_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.application_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Application Vendor

ice_icefutures_bgw_sbe_v7_0.application_vendor = {}

-- Size: Application Vendor
ice_icefutures_bgw_sbe_v7_0.application_vendor.size = 30

-- Display: Application Vendor
ice_icefutures_bgw_sbe_v7_0.application_vendor.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Application Vendor: No Value"
  end

  return "Application Vendor: "..value
end

-- Dissect: Application Vendor
ice_icefutures_bgw_sbe_v7_0.application_vendor.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.application_vendor.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.application_vendor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.application_vendor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Application Version

ice_icefutures_bgw_sbe_v7_0.application_version = {}

-- Size: Application Version
ice_icefutures_bgw_sbe_v7_0.application_version.size = 50

-- Display: Application Version
ice_icefutures_bgw_sbe_v7_0.application_version.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Application Version: No Value"
  end

  return "Application Version: "..value
end

-- Dissect: Application Version
ice_icefutures_bgw_sbe_v7_0.application_version.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.application_version.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.application_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.application_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Base Num Lots

ice_icefutures_bgw_sbe_v7_0.base_num_lots = {}

-- Size: Base Num Lots
ice_icefutures_bgw_sbe_v7_0.base_num_lots.size = 4

-- Parse: Base Num Lots
ice_icefutures_bgw_sbe_v7_0.base_num_lots.parse = TvbRange.le_int

-- Display: Base Num Lots
ice_icefutures_bgw_sbe_v7_0.base_num_lots.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Base Num Lots: No Value"
  end

  return "Base Num Lots: "..value
end

-- Dissect: Base Num Lots
ice_icefutures_bgw_sbe_v7_0.base_num_lots.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.base_num_lots.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.base_num_lots.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.base_num_lots.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.base_num_lots, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Begin Seq No

ice_icefutures_bgw_sbe_v7_0.begin_seq_no = {}

-- Size: Begin Seq No
ice_icefutures_bgw_sbe_v7_0.begin_seq_no.size = 4

-- Parse: Begin Seq No
ice_icefutures_bgw_sbe_v7_0.begin_seq_no.parse = TvbRange.le_uint

-- Display: Begin Seq No
ice_icefutures_bgw_sbe_v7_0.begin_seq_no.display = function(value)
  return "Begin Seq No: "..value
end

-- Dissect: Begin Seq No
ice_icefutures_bgw_sbe_v7_0.begin_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.begin_seq_no.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.begin_seq_no.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.begin_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.begin_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bench Mark Price Type

ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type = {}

-- Size: Bench Mark Price Type
ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.size = 1

-- Parse: Bench Mark Price Type
ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.parse = TvbRange.uint

-- Display: Bench Mark Price Type
ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.display = function(value)
  if value == 3 then
    return "Bench Mark Price Type: Fixed Amount (3)"
  end
  if value == 255 then
    return "Bench Mark Price Type: No Value"
  end

  return "Bench Mark Price Type: Unknown("..value..")"
end

-- Dissect: Bench Mark Price Type
ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.bench_mark_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark Price

ice_icefutures_bgw_sbe_v7_0.benchmark_price = {}

-- Size: Benchmark Price
ice_icefutures_bgw_sbe_v7_0.benchmark_price.size = 8

-- Parse: Benchmark Price
ice_icefutures_bgw_sbe_v7_0.benchmark_price.parse = TvbRange.le_int64

-- Display: Benchmark Price
ice_icefutures_bgw_sbe_v7_0.benchmark_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Benchmark Price: No Value"
  end

  return "Benchmark Price: "..value
end

-- Translate: Benchmark Price
ice_icefutures_bgw_sbe_v7_0.benchmark_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Benchmark Price
ice_icefutures_bgw_sbe_v7_0.benchmark_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.benchmark_price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.benchmark_price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.benchmark_price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.benchmark_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.benchmark_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px

ice_icefutures_bgw_sbe_v7_0.bid_px = {}

-- Size: Bid Px
ice_icefutures_bgw_sbe_v7_0.bid_px.size = 8

-- Parse: Bid Px
ice_icefutures_bgw_sbe_v7_0.bid_px.parse = TvbRange.le_int64

-- Display: Bid Px
ice_icefutures_bgw_sbe_v7_0.bid_px.display = function(value)
  return "Bid Px: "..value
end

-- Translate: Bid Px
ice_icefutures_bgw_sbe_v7_0.bid_px.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Bid Px
ice_icefutures_bgw_sbe_v7_0.bid_px.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.bid_px.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.bid_px.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.bid_px.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.bid_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.bid_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Sz

ice_icefutures_bgw_sbe_v7_0.bid_sz = {}

-- Size: Bid Sz
ice_icefutures_bgw_sbe_v7_0.bid_sz.size = 8

-- Parse: Bid Sz
ice_icefutures_bgw_sbe_v7_0.bid_sz.parse = TvbRange.le_int64

-- Display: Bid Sz
ice_icefutures_bgw_sbe_v7_0.bid_sz.display = function(value)
  return "Bid Sz: "..value
end

-- Translate: Bid Sz
ice_icefutures_bgw_sbe_v7_0.bid_sz.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Bid Sz
ice_icefutures_bgw_sbe_v7_0.bid_sz.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.bid_sz.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.bid_sz.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.bid_sz.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.bid_sz.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.bid_sz, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Details Block Type

ice_icefutures_bgw_sbe_v7_0.block_details_block_type = {}

-- Size: Block Details Block Type
ice_icefutures_bgw_sbe_v7_0.block_details_block_type.size = 1

-- Parse: Block Details Block Type
ice_icefutures_bgw_sbe_v7_0.block_details_block_type.parse = TvbRange.uint

-- Display: Block Details Block Type
ice_icefutures_bgw_sbe_v7_0.block_details_block_type.labels = {
  [0] = "Block Details Block Type: Regular (0)",
  [1] = "Block Details Block Type: Pnc (1)",
  [2] = "Block Details Block Type: Dp (2)",
  [3] = "Block Details Block Type: Lis (3)",
}

ice_icefutures_bgw_sbe_v7_0.block_details_block_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.block_details_block_type.labels[value] or "Block Details Block Type: Unknown("..value..")"
end

-- Dissect: Block Details Block Type
ice_icefutures_bgw_sbe_v7_0.block_details_block_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.block_details_block_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.block_details_block_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.block_details_block_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.block_details_block_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Details Min Qty

ice_icefutures_bgw_sbe_v7_0.block_details_min_qty = {}

-- Size: Block Details Min Qty
ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.size = 8

-- Parse: Block Details Min Qty
ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.parse = TvbRange.le_int64

-- Display: Block Details Min Qty
ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.display = function(value)
  return "Block Details Min Qty: "..value
end

-- Translate: Block Details Min Qty
ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Block Details Min Qty
ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.block_details_min_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Details Trade Type

ice_icefutures_bgw_sbe_v7_0.block_details_trade_type = {}

-- Size: Block Details Trade Type
ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.size = 3

-- Display: Block Details Trade Type
ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Block Details Trade Type: No Value"
  end

  return "Block Details Trade Type: "..value
end

-- Dissect: Block Details Trade Type
ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Block Details Trade Type: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.block_details_trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

ice_icefutures_bgw_sbe_v7_0.block_length = {}

-- Size: Block Length
ice_icefutures_bgw_sbe_v7_0.block_length.size = 2

-- Parse: Block Length
ice_icefutures_bgw_sbe_v7_0.block_length.parse = TvbRange.le_uint

-- Display: Block Length
ice_icefutures_bgw_sbe_v7_0.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
ice_icefutures_bgw_sbe_v7_0.block_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.block_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.block_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Only

ice_icefutures_bgw_sbe_v7_0.block_only = {}

-- Size: Block Only
ice_icefutures_bgw_sbe_v7_0.block_only.size = 1

-- Parse: Block Only
ice_icefutures_bgw_sbe_v7_0.block_only.parse = TvbRange.uint

-- Display: Block Only
ice_icefutures_bgw_sbe_v7_0.block_only.display = function(value)
  if value == 0 then
    return "Block Only: False (0)"
  end
  if value == 1 then
    return "Block Only: True (1)"
  end
  if value == 255 then
    return "Block Only: No Value"
  end

  return "Block Only: Unknown("..value..")"
end

-- Dissect: Block Only
ice_icefutures_bgw_sbe_v7_0.block_only.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.block_only.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.block_only.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.block_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.block_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Tick Value

ice_icefutures_bgw_sbe_v7_0.block_tick_value = {}

-- Size: Block Tick Value
ice_icefutures_bgw_sbe_v7_0.block_tick_value.size = 8

-- Parse: Block Tick Value
ice_icefutures_bgw_sbe_v7_0.block_tick_value.parse = TvbRange.le_int64

-- Display: Block Tick Value
ice_icefutures_bgw_sbe_v7_0.block_tick_value.display = function(value)
  return "Block Tick Value: "..value
end

-- Translate: Block Tick Value
ice_icefutures_bgw_sbe_v7_0.block_tick_value.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Block Tick Value
ice_icefutures_bgw_sbe_v7_0.block_tick_value.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.block_tick_value.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.block_tick_value.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.block_tick_value.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.block_tick_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.block_tick_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bypass Mqr

ice_icefutures_bgw_sbe_v7_0.bypass_mqr = {}

-- Size: Bypass Mqr
ice_icefutures_bgw_sbe_v7_0.bypass_mqr.size = 1

-- Parse: Bypass Mqr
ice_icefutures_bgw_sbe_v7_0.bypass_mqr.parse = TvbRange.uint

-- Display: Bypass Mqr
ice_icefutures_bgw_sbe_v7_0.bypass_mqr.display = function(value)
  if value == 0 then
    return "Bypass Mqr: False (0)"
  end
  if value == 1 then
    return "Bypass Mqr: True (1)"
  end
  if value == 255 then
    return "Bypass Mqr: No Value"
  end

  return "Bypass Mqr: Unknown("..value..")"
end

-- Dissect: Bypass Mqr
ice_icefutures_bgw_sbe_v7_0.bypass_mqr.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.bypass_mqr.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.bypass_mqr.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.bypass_mqr.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.bypass_mqr, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason

ice_icefutures_bgw_sbe_v7_0.cancel_reason = {}

-- Size: Cancel Reason
ice_icefutures_bgw_sbe_v7_0.cancel_reason.size = 1

-- Parse: Cancel Reason
ice_icefutures_bgw_sbe_v7_0.cancel_reason.parse = TvbRange.uint

-- Display: Cancel Reason
ice_icefutures_bgw_sbe_v7_0.cancel_reason.display = function(value)
  if value == 0 then
    return "Cancel Reason: Canceled By User (0)"
  end
  if value == 7 then
    return "Cancel Reason: Canceled By System (7)"
  end
  if value == 10 then
    return "Cancel Reason: Canceled For Reasonability Limits (10)"
  end
  if value == 11 then
    return "Cancel Reason: Canceled At Market Close (11)"
  end
  if value == 13 then
    return "Cancel Reason: Canceled For Ipl (13)"
  end
  if value == 27 then
    return "Cancel Reason: Canceled For Ioc (27)"
  end
  if value == 28 then
    return "Cancel Reason: Canceled For Fok (28)"
  end
  if value == 31 then
    return "Cancel Reason: Canceled For Market (31)"
  end
  if value == 255 then
    return "Cancel Reason: No Value"
  end

  return "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
ice_icefutures_bgw_sbe_v7_0.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cancel_reason.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.cancel_reason.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi Code

ice_icefutures_bgw_sbe_v7_0.cfi_code = {}

-- Size: Cfi Code
ice_icefutures_bgw_sbe_v7_0.cfi_code.size = 12

-- Display: Cfi Code
ice_icefutures_bgw_sbe_v7_0.cfi_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Code: No Value"
  end

  return "Cfi Code: "..value
end

-- Dissect: Cfi Code
ice_icefutures_bgw_sbe_v7_0.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cfi_code.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.cfi_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cfi_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id

ice_icefutures_bgw_sbe_v7_0.cl_ord_id = {}

-- Size: Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size = 8

-- Parse: Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.cl_ord_id.parse = TvbRange.le_int64

-- Display: Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.cl_ord_id.display = function(value)
  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearable

ice_icefutures_bgw_sbe_v7_0.clearable = {}

-- Size: Clearable
ice_icefutures_bgw_sbe_v7_0.clearable.size = 1

-- Parse: Clearable
ice_icefutures_bgw_sbe_v7_0.clearable.parse = TvbRange.uint

-- Display: Clearable
ice_icefutures_bgw_sbe_v7_0.clearable.labels = {
  [0] = "Clearable: False (0)",
  [1] = "Clearable: True (1)",
}

ice_icefutures_bgw_sbe_v7_0.clearable.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.clearable.labels[value] or "Clearable: Unknown("..value..")"
end

-- Dissect: Clearable
ice_icefutures_bgw_sbe_v7_0.clearable.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.clearable.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.clearable.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.clearable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.clearable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cleared Alias Data

ice_icefutures_bgw_sbe_v7_0.cleared_alias_data = {}

-- Display: Cleared Alias Data
ice_icefutures_bgw_sbe_v7_0.cleared_alias_data.display = function(value)
  return "Cleared Alias Data: "..value
end

-- Dissect runtime sized field: Cleared Alias Data
ice_icefutures_bgw_sbe_v7_0.cleared_alias_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.cleared_alias_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cleared_alias_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Cleared Alias Length

ice_icefutures_bgw_sbe_v7_0.cleared_alias_length = {}

-- Size: Cleared Alias Length
ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.size = 2

-- Parse: Cleared Alias Length
ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.parse = TvbRange.le_uint

-- Display: Cleared Alias Length
ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.display = function(value)
  return "Cleared Alias Length: "..value
end

-- Dissect: Cleared Alias Length
ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cleared_alias_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Account

ice_icefutures_bgw_sbe_v7_0.clearing_account = {}

-- Size: Clearing Account
ice_icefutures_bgw_sbe_v7_0.clearing_account.size = 14

-- Display: Clearing Account
ice_icefutures_bgw_sbe_v7_0.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
ice_icefutures_bgw_sbe_v7_0.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.clearing_account.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.clearing_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Account Optional: clearingAccount

ice_icefutures_bgw_sbe_v7_0.clearing_account_optional = {}

-- Size: Clearing Account Optional
ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.size = 14

-- Display: Clearing Account Optional
ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account Optional: No Value"
  end

  return "Clearing Account Optional: "..value
end

-- Dissect: Clearing Account Optional
ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account Optional: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_account_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Firm

ice_icefutures_bgw_sbe_v7_0.clearing_firm = {}

-- Size: Clearing Firm
ice_icefutures_bgw_sbe_v7_0.clearing_firm.size = 4

-- Parse: Clearing Firm
ice_icefutures_bgw_sbe_v7_0.clearing_firm.parse = TvbRange.le_int

-- Display: Clearing Firm
ice_icefutures_bgw_sbe_v7_0.clearing_firm.display = function(value)
  return "Clearing Firm: "..value
end

-- Dissect: Clearing Firm
ice_icefutures_bgw_sbe_v7_0.clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.clearing_firm.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.clearing_firm.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.clearing_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Firm Optional: clearingFirm

ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional = {}

-- Size: Clearing Firm Optional
ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.size = 4

-- Parse: Clearing Firm Optional
ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.parse = TvbRange.le_int

-- Display: Clearing Firm Optional
ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Clearing Firm Optional: No Value"
  end

  return "Clearing Firm Optional: "..value
end

-- Dissect: Clearing Firm Optional
ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.clearing_firm_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id

ice_icefutures_bgw_sbe_v7_0.client_id = {}

-- Size: Client Id
ice_icefutures_bgw_sbe_v7_0.client_id.size = 4

-- Parse: Client Id
ice_icefutures_bgw_sbe_v7_0.client_id.parse = TvbRange.le_int

-- Display: Client Id
ice_icefutures_bgw_sbe_v7_0.client_id.display = function(value)
  return "Client Id: "..value
end

-- Dissect: Client Id
ice_icefutures_bgw_sbe_v7_0.client_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.client_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.client_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Id Code

ice_icefutures_bgw_sbe_v7_0.client_id_code = {}

-- Size: Client Id Code
ice_icefutures_bgw_sbe_v7_0.client_id_code.size = 8

-- Parse: Client Id Code
ice_icefutures_bgw_sbe_v7_0.client_id_code.parse = TvbRange.le_int64

-- Display: Client Id Code
ice_icefutures_bgw_sbe_v7_0.client_id_code.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Client Id Code: No Value"
  end

  return "Client Id Code: "..value
end

-- Dissect: Client Id Code
ice_icefutures_bgw_sbe_v7_0.client_id_code.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.client_id_code.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.client_id_code.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.client_id_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.client_id_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Commodity Deriv Indicator

ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator = {}

-- Size: Commodity Deriv Indicator
ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size = 1

-- Parse: Commodity Deriv Indicator
ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.parse = TvbRange.uint

-- Display: Commodity Deriv Indicator
ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.display = function(value)
  if value == 0 then
    return "Commodity Deriv Indicator: False (0)"
  end
  if value == 1 then
    return "Commodity Deriv Indicator: True (1)"
  end
  if value == 255 then
    return "Commodity Deriv Indicator: No Value"
  end

  return "Commodity Deriv Indicator: Unknown("..value..")"
end

-- Dissect: Commodity Deriv Indicator
ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.commodity_deriv_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Multiplier

ice_icefutures_bgw_sbe_v7_0.contract_multiplier = {}

-- Size: Contract Multiplier
ice_icefutures_bgw_sbe_v7_0.contract_multiplier.size = 4

-- Parse: Contract Multiplier
ice_icefutures_bgw_sbe_v7_0.contract_multiplier.parse = TvbRange.le_int

-- Display: Contract Multiplier
ice_icefutures_bgw_sbe_v7_0.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Dissect: Contract Multiplier
ice_icefutures_bgw_sbe_v7_0.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.contract_multiplier.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.contract_multiplier.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size

ice_icefutures_bgw_sbe_v7_0.contract_size = {}

-- Size: Contract Size
ice_icefutures_bgw_sbe_v7_0.contract_size.size = 4

-- Parse: Contract Size
ice_icefutures_bgw_sbe_v7_0.contract_size.parse = TvbRange.le_int

-- Display: Contract Size
ice_icefutures_bgw_sbe_v7_0.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
ice_icefutures_bgw_sbe_v7_0.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.contract_size.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.contract_size.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross I D Optional: crossID

ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional = {}

-- Size: Cross I D Optional
ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.size = 8

-- Parse: Cross I D Optional
ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.parse = TvbRange.le_int64

-- Display: Cross I D Optional
ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Cross I D Optional: No Value"
  end

  return "Cross I D Optional: "..value
end

-- Dissect: Cross I D Optional
ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_i_d_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id

ice_icefutures_bgw_sbe_v7_0.cross_id = {}

-- Size: Cross Id
ice_icefutures_bgw_sbe_v7_0.cross_id.size = 8

-- Parse: Cross Id
ice_icefutures_bgw_sbe_v7_0.cross_id.parse = TvbRange.le_int64

-- Display: Cross Id
ice_icefutures_bgw_sbe_v7_0.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
ice_icefutures_bgw_sbe_v7_0.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cross_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.cross_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type

ice_icefutures_bgw_sbe_v7_0.cross_type = {}

-- Size: Cross Type
ice_icefutures_bgw_sbe_v7_0.cross_type.size = 1

-- Display: Cross Type
ice_icefutures_bgw_sbe_v7_0.cross_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Type: No Value"
  end

  if value == "1" then
    return "Cross Type: Aon (1)"
  end
  if value == "2" then
    return "Cross Type: Ioc (2)"
  end

  return "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
ice_icefutures_bgw_sbe_v7_0.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cross_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type Optional: crossType

ice_icefutures_bgw_sbe_v7_0.cross_type_optional = {}

-- Size: Cross Type Optional
ice_icefutures_bgw_sbe_v7_0.cross_type_optional.size = 1

-- Display: Cross Type Optional
ice_icefutures_bgw_sbe_v7_0.cross_type_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Type Optional: No Value"
  end

  if value == "1" then
    return "Cross Type Optional: Aon (1)"
  end
  if value == "2" then
    return "Cross Type Optional: Ioc (2)"
  end
  if value == 0 then
    return "Cross Type Optional: No Value"
  end

  return "Cross Type Optional: Unknown("..value..")"
end

-- Dissect: Cross Type Optional
ice_icefutures_bgw_sbe_v7_0.cross_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cross_type_optional.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.cross_type_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Type Optional: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cross_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Order Futures Allowed

ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed = {}

-- Size: Crossing Order Futures Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.size = 1

-- Parse: Crossing Order Futures Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.parse = TvbRange.uint

-- Display: Crossing Order Futures Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.display = function(value)
  if value == 0 then
    return "Crossing Order Futures Allowed: False (0)"
  end
  if value == 1 then
    return "Crossing Order Futures Allowed: True (1)"
  end
  if value == 255 then
    return "Crossing Order Futures Allowed: No Value"
  end

  return "Crossing Order Futures Allowed: Unknown("..value..")"
end

-- Dissect: Crossing Order Futures Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.crossing_order_futures_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Order Options Allowed

ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed = {}

-- Size: Crossing Order Options Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.size = 1

-- Parse: Crossing Order Options Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.parse = TvbRange.uint

-- Display: Crossing Order Options Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.display = function(value)
  if value == 0 then
    return "Crossing Order Options Allowed: False (0)"
  end
  if value == 1 then
    return "Crossing Order Options Allowed: True (1)"
  end
  if value == 255 then
    return "Crossing Order Options Allowed: No Value"
  end

  return "Crossing Order Options Allowed: Unknown("..value..")"
end

-- Dissect: Crossing Order Options Allowed
ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.crossing_order_options_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Qty

ice_icefutures_bgw_sbe_v7_0.cum_qty = {}

-- Size: Cum Qty
ice_icefutures_bgw_sbe_v7_0.cum_qty.size = 8

-- Parse: Cum Qty
ice_icefutures_bgw_sbe_v7_0.cum_qty.parse = TvbRange.le_int64

-- Display: Cum Qty
ice_icefutures_bgw_sbe_v7_0.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Translate: Cum Qty
ice_icefutures_bgw_sbe_v7_0.cum_qty.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Cum Qty
ice_icefutures_bgw_sbe_v7_0.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cum_qty.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.cum_qty.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.cum_qty.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cum_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency

ice_icefutures_bgw_sbe_v7_0.currency = {}

-- Size: Currency
ice_icefutures_bgw_sbe_v7_0.currency.size = 12

-- Display: Currency
ice_icefutures_bgw_sbe_v7_0.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
ice_icefutures_bgw_sbe_v7_0.currency.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.currency.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Currency: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Order Handling Inst

ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst = {}

-- Size: Cust Order Handling Inst
ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.size = 1

-- Display: Cust Order Handling Inst
ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cust Order Handling Inst: No Value"
  end

  if value == "C" then
    return "Cust Order Handling Inst: C (C)"
  end
  if value == "D" then
    return "Cust Order Handling Inst: D (D)"
  end
  if value == "G" then
    return "Cust Order Handling Inst: G (G)"
  end
  if value == "H" then
    return "Cust Order Handling Inst: H (H)"
  end
  if value == "W" then
    return "Cust Order Handling Inst: W (W)"
  end
  if value == "Y" then
    return "Cust Order Handling Inst: Y (Y)"
  end
  if value == 0 then
    return "Cust Order Handling Inst: No Value"
  end

  return "Cust Order Handling Inst: Unknown("..value..")"
end

-- Dissect: Cust Order Handling Inst
ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cust Order Handling Inst: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cust_order_handling_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Account Ref Id

ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id = {}

-- Size: Customer Account Ref Id
ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.size = 12

-- Display: Customer Account Ref Id
ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Customer Account Ref Id: No Value"
  end

  return "Customer Account Ref Id: "..value
end

-- Dissect: Customer Account Ref Id
ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Customer Account Ref Id: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.customer_account_ref_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery End Date

ice_icefutures_bgw_sbe_v7_0.delivery_end_date = {}

-- Size: Delivery End Date
ice_icefutures_bgw_sbe_v7_0.delivery_end_date.size = 8

-- Parse: Delivery End Date
ice_icefutures_bgw_sbe_v7_0.delivery_end_date.parse = TvbRange.le_uint64

-- Dissect: Delivery End Date
ice_icefutures_bgw_sbe_v7_0.delivery_end_date.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.delivery_end_date.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.delivery_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_end_date
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_end_date_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Delivery End Date: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Delivery Start Date

ice_icefutures_bgw_sbe_v7_0.delivery_start_date = {}

-- Size: Delivery Start Date
ice_icefutures_bgw_sbe_v7_0.delivery_start_date.size = 8

-- Parse: Delivery Start Date
ice_icefutures_bgw_sbe_v7_0.delivery_start_date.parse = TvbRange.le_uint64

-- Dissect: Delivery Start Date
ice_icefutures_bgw_sbe_v7_0.delivery_start_date.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.delivery_start_date.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.delivery_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_start_date
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.delivery_start_date_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Delivery Start Date: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Denominator

ice_icefutures_bgw_sbe_v7_0.denominator = {}

-- Size: Denominator
ice_icefutures_bgw_sbe_v7_0.denominator.size = 4

-- Parse: Denominator
ice_icefutures_bgw_sbe_v7_0.denominator.parse = TvbRange.le_int

-- Display: Denominator
ice_icefutures_bgw_sbe_v7_0.denominator.display = function(value)
  return "Denominator: "..value
end

-- Dissect: Denominator
ice_icefutures_bgw_sbe_v7_0.denominator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.denominator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.denominator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Direct Electronic Access

ice_icefutures_bgw_sbe_v7_0.direct_electronic_access = {}

-- Size: Direct Electronic Access
ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size = 1

-- Parse: Direct Electronic Access
ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.parse = TvbRange.uint

-- Display: Direct Electronic Access
ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.display = function(value)
  if value == 0 then
    return "Direct Electronic Access: False (0)"
  end
  if value == 1 then
    return "Direct Electronic Access: True (1)"
  end
  if value == 255 then
    return "Direct Electronic Access: No Value"
  end

  return "Direct Electronic Access: Unknown("..value..")"
end

-- Dissect: Direct Electronic Access
ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.direct_electronic_access, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoding Type

ice_icefutures_bgw_sbe_v7_0.encoding_type = {}

-- Size: Encoding Type
ice_icefutures_bgw_sbe_v7_0.encoding_type.size = 2

-- Parse: Encoding Type
ice_icefutures_bgw_sbe_v7_0.encoding_type.parse = TvbRange.le_uint

-- Display: Encoding Type
ice_icefutures_bgw_sbe_v7_0.encoding_type.display = function(value)
  return "Encoding Type: "..value
end

-- Dissect: Encoding Type
ice_icefutures_bgw_sbe_v7_0.encoding_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.encoding_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.encoding_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.encoding_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.encoding_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Date

ice_icefutures_bgw_sbe_v7_0.end_date = {}

-- Size: End Date
ice_icefutures_bgw_sbe_v7_0.end_date.size = 2

-- Parse: End Date
ice_icefutures_bgw_sbe_v7_0.end_date.parse = TvbRange.le_uint

-- Display: End Date
ice_icefutures_bgw_sbe_v7_0.end_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "End Date: No Value"
  end

  return string.format("End Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: End Date
ice_icefutures_bgw_sbe_v7_0.end_date.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.end_date.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.end_date.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.end_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.end_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Seq No

ice_icefutures_bgw_sbe_v7_0.end_seq_no = {}

-- Size: End Seq No
ice_icefutures_bgw_sbe_v7_0.end_seq_no.size = 4

-- Parse: End Seq No
ice_icefutures_bgw_sbe_v7_0.end_seq_no.parse = TvbRange.le_uint

-- Display: End Seq No
ice_icefutures_bgw_sbe_v7_0.end_seq_no.display = function(value)
  return "End Seq No: "..value
end

-- Dissect: End Seq No
ice_icefutures_bgw_sbe_v7_0.end_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.end_seq_no.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.end_seq_no.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.end_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.end_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Code

ice_icefutures_bgw_sbe_v7_0.exchange_code = {}

-- Size: Exchange Code
ice_icefutures_bgw_sbe_v7_0.exchange_code.size = 4

-- Parse: Exchange Code
ice_icefutures_bgw_sbe_v7_0.exchange_code.parse = TvbRange.le_int

-- Display: Exchange Code
ice_icefutures_bgw_sbe_v7_0.exchange_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Exchange Code: No Value"
  end

  return "Exchange Code: "..value
end

-- Dissect: Exchange Code
ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.exchange_code.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.exchange_code.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exchange_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Silo

ice_icefutures_bgw_sbe_v7_0.exchange_silo = {}

-- Size: Exchange Silo
ice_icefutures_bgw_sbe_v7_0.exchange_silo.size = 1

-- Parse: Exchange Silo
ice_icefutures_bgw_sbe_v7_0.exchange_silo.parse = TvbRange.uint

-- Display: Exchange Silo
ice_icefutures_bgw_sbe_v7_0.exchange_silo.labels = {
  [0] = "Exchange Silo: Ice (0)",
  [1] = "Exchange Silo: Endex (1)",
  [2] = "Exchange Silo: Liffe (2)",
}

ice_icefutures_bgw_sbe_v7_0.exchange_silo.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.exchange_silo.labels[value] or "Exchange Silo: Unknown("..value..")"
end

-- Dissect: Exchange Silo
ice_icefutures_bgw_sbe_v7_0.exchange_silo.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.exchange_silo.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.exchange_silo.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.exchange_silo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exchange_silo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec I D int 64: execID

ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64 = {}

-- Size: Exec I D int 64
ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.size = 8

-- Parse: Exec I D int 64
ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.parse = TvbRange.le_int64

-- Display: Exec I D int 64
ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.display = function(value)
  return "Exec I D int 64: "..value
end

-- Dissect: Exec I D int 64
ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_i_d_int_64, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Inst

ice_icefutures_bgw_sbe_v7_0.exec_inst = {}

-- Size: Exec Inst
ice_icefutures_bgw_sbe_v7_0.exec_inst.size = 1

-- Display: Exec Inst
ice_icefutures_bgw_sbe_v7_0.exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Inst: No Value"
  end

  if value == "G" then
    return "Exec Inst: Aon (G)"
  end
  if value == "P" then
    return "Exec Inst: Pnc (P)"
  end
  if value == "D" then
    return "Exec Inst: Dp (D)"
  end
  if value == 0 then
    return "Exec Inst: No Value"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
ice_icefutures_bgw_sbe_v7_0.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Exec Inst: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Ref Id

ice_icefutures_bgw_sbe_v7_0.exec_ref_id = {}

-- Size: Exec Ref Id
ice_icefutures_bgw_sbe_v7_0.exec_ref_id.size = 8

-- Parse: Exec Ref Id
ice_icefutures_bgw_sbe_v7_0.exec_ref_id.parse = TvbRange.le_int64

-- Display: Exec Ref Id
ice_icefutures_bgw_sbe_v7_0.exec_ref_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Exec Ref Id: No Value"
  end

  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
ice_icefutures_bgw_sbe_v7_0.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.exec_ref_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.exec_ref_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Restatement Reason

ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason = {}

-- Size: Exec Restatement Reason
ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.size = 1

-- Parse: Exec Restatement Reason
ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.parse = TvbRange.uint

-- Display: Exec Restatement Reason
ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.display = function(value)
  if value == 3 then
    return "Exec Restatement Reason: Repriced (3)"
  end
  if value == 99 then
    return "Exec Restatement Reason: Other (99)"
  end
  if value == 255 then
    return "Exec Restatement Reason: No Value"
  end

  return "Exec Restatement Reason: Unknown("..value..")"
end

-- Dissect: Exec Restatement Reason
ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_restatement_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Type

ice_icefutures_bgw_sbe_v7_0.exec_type = {}

-- Size: Exec Type
ice_icefutures_bgw_sbe_v7_0.exec_type.size = 1

-- Display: Exec Type
ice_icefutures_bgw_sbe_v7_0.exec_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Type: No Value"
  end

  if value == "0" then
    return "Exec Type: New (0)"
  end
  if value == "1" then
    return "Exec Type: Partial Fill (1)"
  end
  if value == "2" then
    return "Exec Type: Fill (2)"
  end
  if value == "4" then
    return "Exec Type: Cancelled (4)"
  end
  if value == "5" then
    return "Exec Type: Replaced (5)"
  end
  if value == "8" then
    return "Exec Type: Rejected (8)"
  end
  if value == "D" then
    return "Exec Type: Restated (D)"
  end
  if value == "G" then
    return "Exec Type: Trade Correct (G)"
  end
  if value == "H" then
    return "Exec Type: Trade Cancel (H)"
  end

  return "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
ice_icefutures_bgw_sbe_v7_0.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.exec_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Decision

ice_icefutures_bgw_sbe_v7_0.execution_decision = {}

-- Size: Execution Decision
ice_icefutures_bgw_sbe_v7_0.execution_decision.size = 8

-- Parse: Execution Decision
ice_icefutures_bgw_sbe_v7_0.execution_decision.parse = TvbRange.le_int64

-- Display: Execution Decision
ice_icefutures_bgw_sbe_v7_0.execution_decision.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Execution Decision: No Value"
  end

  return "Execution Decision: "..value
end

-- Dissect: Execution Decision
ice_icefutures_bgw_sbe_v7_0.execution_decision.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.execution_decision.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.execution_decision.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.execution_decision.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_decision, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expire Date

ice_icefutures_bgw_sbe_v7_0.expire_date = {}

-- Size: Expire Date
ice_icefutures_bgw_sbe_v7_0.expire_date.size = 2

-- Parse: Expire Date
ice_icefutures_bgw_sbe_v7_0.expire_date.parse = TvbRange.le_uint

-- Display: Expire Date
ice_icefutures_bgw_sbe_v7_0.expire_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Expire Date: No Value"
  end

  return string.format("Expire Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Expire Date
ice_icefutures_bgw_sbe_v7_0.expire_date.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.expire_date.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.expire_date.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.expire_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.expire_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Flex Allowed

ice_icefutures_bgw_sbe_v7_0.flex_allowed = {}

-- Size: Flex Allowed
ice_icefutures_bgw_sbe_v7_0.flex_allowed.size = 1

-- Parse: Flex Allowed
ice_icefutures_bgw_sbe_v7_0.flex_allowed.parse = TvbRange.uint

-- Display: Flex Allowed
ice_icefutures_bgw_sbe_v7_0.flex_allowed.display = function(value)
  if value == 0 then
    return "Flex Allowed: False (0)"
  end
  if value == 1 then
    return "Flex Allowed: True (1)"
  end
  if value == 255 then
    return "Flex Allowed: No Value"
  end

  return "Flex Allowed: Unknown("..value..")"
end

-- Dissect: Flex Allowed
ice_icefutures_bgw_sbe_v7_0.flex_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.flex_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.flex_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.flex_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.flex_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Flex Strike Allowed

ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed = {}

-- Size: Flex Strike Allowed
ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.size = 1

-- Parse: Flex Strike Allowed
ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.parse = TvbRange.uint

-- Display: Flex Strike Allowed
ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.display = function(value)
  if value == 0 then
    return "Flex Strike Allowed: False (0)"
  end
  if value == 1 then
    return "Flex Strike Allowed: True (1)"
  end
  if value == 255 then
    return "Flex Strike Allowed: No Value"
  end

  return "Flex Strike Allowed: Unknown("..value..")"
end

-- Dissect: Flex Strike Allowed
ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.flex_strike_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Fill Flag

ice_icefutures_bgw_sbe_v7_0.gap_fill_flag = {}

-- Size: Gap Fill Flag
ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.size = 1

-- Parse: Gap Fill Flag
ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.parse = TvbRange.uint

-- Display: Gap Fill Flag
ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.display = function(value)
  if value == 0 then
    return "Gap Fill Flag: False (0)"
  end
  if value == 1 then
    return "Gap Fill Flag: True (1)"
  end
  if value == 255 then
    return "Gap Fill Flag: No Value"
  end

  return "Gap Fill Flag: Unknown("..value..")"
end

-- Dissect: Gap Fill Flag
ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.gap_fill_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give Up Clearing Firm

ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm = {}

-- Size: Give Up Clearing Firm
ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.size = 4

-- Parse: Give Up Clearing Firm
ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.parse = TvbRange.le_int

-- Display: Give Up Clearing Firm
ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Give Up Clearing Firm: No Value"
  end

  return "Give Up Clearing Firm: "..value
end

-- Dissect: Give Up Clearing Firm
ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.give_up_clearing_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Granularity

ice_icefutures_bgw_sbe_v7_0.granularity = {}

-- Size: Granularity
ice_icefutures_bgw_sbe_v7_0.granularity.size = 12

-- Display: Granularity
ice_icefutures_bgw_sbe_v7_0.granularity.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Granularity: No Value"
  end

  return "Granularity: "..value
end

-- Dissect: Granularity
ice_icefutures_bgw_sbe_v7_0.granularity.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.granularity.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.granularity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.granularity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gt Allowed

ice_icefutures_bgw_sbe_v7_0.gt_allowed = {}

-- Size: Gt Allowed
ice_icefutures_bgw_sbe_v7_0.gt_allowed.size = 1

-- Parse: Gt Allowed
ice_icefutures_bgw_sbe_v7_0.gt_allowed.parse = TvbRange.uint

-- Display: Gt Allowed
ice_icefutures_bgw_sbe_v7_0.gt_allowed.display = function(value)
  if value == 0 then
    return "Gt Allowed: False (0)"
  end
  if value == 1 then
    return "Gt Allowed: True (1)"
  end
  if value == 255 then
    return "Gt Allowed: No Value"
  end

  return "Gt Allowed: Unknown("..value..")"
end

-- Dissect: Gt Allowed
ice_icefutures_bgw_sbe_v7_0.gt_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.gt_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.gt_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.gt_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.gt_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Beat Interval

ice_icefutures_bgw_sbe_v7_0.heart_beat_interval = {}

-- Size: Heart Beat Interval
ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.size = 2

-- Parse: Heart Beat Interval
ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.parse = TvbRange.le_uint

-- Display: Heart Beat Interval
ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Heart Beat Interval: No Value"
  end

  return "Heart Beat Interval: "..value
end

-- Dissect: Heart Beat Interval
ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.heart_beat_interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hedge Market Id

ice_icefutures_bgw_sbe_v7_0.hedge_market_id = {}

-- Size: Hedge Market Id
ice_icefutures_bgw_sbe_v7_0.hedge_market_id.size = 4

-- Parse: Hedge Market Id
ice_icefutures_bgw_sbe_v7_0.hedge_market_id.parse = TvbRange.le_int

-- Display: Hedge Market Id
ice_icefutures_bgw_sbe_v7_0.hedge_market_id.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Hedge Market Id: No Value"
  end

  return "Hedge Market Id: "..value
end

-- Dissect: Hedge Market Id
ice_icefutures_bgw_sbe_v7_0.hedge_market_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.hedge_market_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.hedge_market_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.hedge_market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hedge_market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hedge Only

ice_icefutures_bgw_sbe_v7_0.hedge_only = {}

-- Size: Hedge Only
ice_icefutures_bgw_sbe_v7_0.hedge_only.size = 1

-- Parse: Hedge Only
ice_icefutures_bgw_sbe_v7_0.hedge_only.parse = TvbRange.uint

-- Display: Hedge Only
ice_icefutures_bgw_sbe_v7_0.hedge_only.display = function(value)
  if value == 0 then
    return "Hedge Only: False (0)"
  end
  if value == 1 then
    return "Hedge Only: True (1)"
  end
  if value == 255 then
    return "Hedge Only: No Value"
  end

  return "Hedge Only: Unknown("..value..")"
end

-- Dissect: Hedge Only
ice_icefutures_bgw_sbe_v7_0.hedge_only.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.hedge_only.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.hedge_only.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.hedge_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hedge_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hedge Product Id

ice_icefutures_bgw_sbe_v7_0.hedge_product_id = {}

-- Size: Hedge Product Id
ice_icefutures_bgw_sbe_v7_0.hedge_product_id.size = 4

-- Parse: Hedge Product Id
ice_icefutures_bgw_sbe_v7_0.hedge_product_id.parse = TvbRange.le_int

-- Display: Hedge Product Id
ice_icefutures_bgw_sbe_v7_0.hedge_product_id.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Hedge Product Id: No Value"
  end

  return "Hedge Product Id: "..value
end

-- Dissect: Hedge Product Id
ice_icefutures_bgw_sbe_v7_0.hedge_product_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.hedge_product_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.hedge_product_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.hedge_product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hedge_product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Home Exchange Data

ice_icefutures_bgw_sbe_v7_0.home_exchange_data = {}

-- Display: Home Exchange Data
ice_icefutures_bgw_sbe_v7_0.home_exchange_data.display = function(value)
  return "Home Exchange Data: "..value
end

-- Dissect runtime sized field: Home Exchange Data
ice_icefutures_bgw_sbe_v7_0.home_exchange_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.home_exchange_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.home_exchange_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Home Exchange Length

ice_icefutures_bgw_sbe_v7_0.home_exchange_length = {}

-- Size: Home Exchange Length
ice_icefutures_bgw_sbe_v7_0.home_exchange_length.size = 2

-- Parse: Home Exchange Length
ice_icefutures_bgw_sbe_v7_0.home_exchange_length.parse = TvbRange.le_uint

-- Display: Home Exchange Length
ice_icefutures_bgw_sbe_v7_0.home_exchange_length.display = function(value)
  return "Home Exchange Length: "..value
end

-- Dissect: Home Exchange Length
ice_icefutures_bgw_sbe_v7_0.home_exchange_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.home_exchange_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.home_exchange_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.home_exchange_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.home_exchange_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hub Alias Data

ice_icefutures_bgw_sbe_v7_0.hub_alias_data = {}

-- Display: Hub Alias Data
ice_icefutures_bgw_sbe_v7_0.hub_alias_data.display = function(value)
  return "Hub Alias Data: "..value
end

-- Dissect runtime sized field: Hub Alias Data
ice_icefutures_bgw_sbe_v7_0.hub_alias_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.hub_alias_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_alias_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Hub Alias Length

ice_icefutures_bgw_sbe_v7_0.hub_alias_length = {}

-- Size: Hub Alias Length
ice_icefutures_bgw_sbe_v7_0.hub_alias_length.size = 2

-- Parse: Hub Alias Length
ice_icefutures_bgw_sbe_v7_0.hub_alias_length.parse = TvbRange.le_uint

-- Display: Hub Alias Length
ice_icefutures_bgw_sbe_v7_0.hub_alias_length.display = function(value)
  return "Hub Alias Length: "..value
end

-- Dissect: Hub Alias Length
ice_icefutures_bgw_sbe_v7_0.hub_alias_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.hub_alias_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.hub_alias_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.hub_alias_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_alias_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hub Id

ice_icefutures_bgw_sbe_v7_0.hub_id = {}

-- Size: Hub Id
ice_icefutures_bgw_sbe_v7_0.hub_id.size = 4

-- Parse: Hub Id
ice_icefutures_bgw_sbe_v7_0.hub_id.parse = TvbRange.le_int

-- Display: Hub Id
ice_icefutures_bgw_sbe_v7_0.hub_id.display = function(value)
  return "Hub Id: "..value
end

-- Dissect: Hub Id
ice_icefutures_bgw_sbe_v7_0.hub_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.hub_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.hub_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.hub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hub Name Data

ice_icefutures_bgw_sbe_v7_0.hub_name_data = {}

-- Display: Hub Name Data
ice_icefutures_bgw_sbe_v7_0.hub_name_data.display = function(value)
  return "Hub Name Data: "..value
end

-- Dissect runtime sized field: Hub Name Data
ice_icefutures_bgw_sbe_v7_0.hub_name_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.hub_name_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_name_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Hub Name Length

ice_icefutures_bgw_sbe_v7_0.hub_name_length = {}

-- Size: Hub Name Length
ice_icefutures_bgw_sbe_v7_0.hub_name_length.size = 2

-- Parse: Hub Name Length
ice_icefutures_bgw_sbe_v7_0.hub_name_length.parse = TvbRange.le_uint

-- Display: Hub Name Length
ice_icefutures_bgw_sbe_v7_0.hub_name_length.display = function(value)
  return "Hub Name Length: "..value
end

-- Dissect: Hub Name Length
ice_icefutures_bgw_sbe_v7_0.hub_name_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.hub_name_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.hub_name_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.hub_name_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_name_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Implied Type

ice_icefutures_bgw_sbe_v7_0.implied_type = {}

-- Size: Implied Type
ice_icefutures_bgw_sbe_v7_0.implied_type.size = 1

-- Display: Implied Type
ice_icefutures_bgw_sbe_v7_0.implied_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Implied Type: No Value"
  end

  return "Implied Type: "..value
end

-- Dissect: Implied Type
ice_icefutures_bgw_sbe_v7_0.implied_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.implied_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.implied_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Implied Type: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.implied_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Increment Price

ice_icefutures_bgw_sbe_v7_0.increment_price = {}

-- Size: Increment Price
ice_icefutures_bgw_sbe_v7_0.increment_price.size = 8

-- Parse: Increment Price
ice_icefutures_bgw_sbe_v7_0.increment_price.parse = TvbRange.le_int64

-- Display: Increment Price
ice_icefutures_bgw_sbe_v7_0.increment_price.display = function(value)
  return "Increment Price: "..value
end

-- Translate: Increment Price
ice_icefutures_bgw_sbe_v7_0.increment_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Increment Price
ice_icefutures_bgw_sbe_v7_0.increment_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.increment_price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.increment_price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.increment_price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.increment_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.increment_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Increment Qty

ice_icefutures_bgw_sbe_v7_0.increment_qty = {}

-- Size: Increment Qty
ice_icefutures_bgw_sbe_v7_0.increment_qty.size = 8

-- Parse: Increment Qty
ice_icefutures_bgw_sbe_v7_0.increment_qty.parse = TvbRange.le_int64

-- Display: Increment Qty
ice_icefutures_bgw_sbe_v7_0.increment_qty.display = function(value)
  return "Increment Qty: "..value
end

-- Translate: Increment Qty
ice_icefutures_bgw_sbe_v7_0.increment_qty.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Increment Qty
ice_icefutures_bgw_sbe_v7_0.increment_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.increment_qty.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.increment_qty.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.increment_qty.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.increment_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.increment_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Initial Margin

ice_icefutures_bgw_sbe_v7_0.initial_margin = {}

-- Size: Initial Margin
ice_icefutures_bgw_sbe_v7_0.initial_margin.size = 4

-- Parse: Initial Margin
ice_icefutures_bgw_sbe_v7_0.initial_margin.parse = TvbRange.le_int

-- Display: Initial Margin
ice_icefutures_bgw_sbe_v7_0.initial_margin.display = function(value)
  return "Initial Margin: "..value
end

-- Dissect: Initial Margin
ice_icefutures_bgw_sbe_v7_0.initial_margin.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.initial_margin.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.initial_margin.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.initial_margin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.initial_margin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investment Decision

ice_icefutures_bgw_sbe_v7_0.investment_decision = {}

-- Size: Investment Decision
ice_icefutures_bgw_sbe_v7_0.investment_decision.size = 8

-- Parse: Investment Decision
ice_icefutures_bgw_sbe_v7_0.investment_decision.parse = TvbRange.le_int64

-- Display: Investment Decision
ice_icefutures_bgw_sbe_v7_0.investment_decision.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Investment Decision: No Value"
  end

  return "Investment Decision: "..value
end

-- Dissect: Investment Decision
ice_icefutures_bgw_sbe_v7_0.investment_decision.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.investment_decision.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.investment_decision.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.investment_decision.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.investment_decision, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ip Address

ice_icefutures_bgw_sbe_v7_0.ip_address = {}

-- Size: Ip Address
ice_icefutures_bgw_sbe_v7_0.ip_address.size = 15

-- Display: Ip Address
ice_icefutures_bgw_sbe_v7_0.ip_address.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ip Address: No Value"
  end

  return "Ip Address: "..value
end

-- Dissect: Ip Address
ice_icefutures_bgw_sbe_v7_0.ip_address.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.ip_address.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.ip_address.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ip Address: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_address, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ip Session Token

ice_icefutures_bgw_sbe_v7_0.ip_session_token = {}

-- Size: Ip Session Token
ice_icefutures_bgw_sbe_v7_0.ip_session_token.size = 50

-- Display: Ip Session Token
ice_icefutures_bgw_sbe_v7_0.ip_session_token.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ip Session Token: No Value"
  end

  return "Ip Session Token: "..value
end

-- Dissect: Ip Session Token
ice_icefutures_bgw_sbe_v7_0.ip_session_token.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.ip_session_token.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.ip_session_token.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ip Session Token: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_session_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Dividend Adjusted

ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted = {}

-- Size: Is Dividend Adjusted
ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.size = 1

-- Parse: Is Dividend Adjusted
ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.parse = TvbRange.uint

-- Display: Is Dividend Adjusted
ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.display = function(value)
  if value == 0 then
    return "Is Dividend Adjusted: False (0)"
  end
  if value == 1 then
    return "Is Dividend Adjusted: True (1)"
  end
  if value == 255 then
    return "Is Dividend Adjusted: No Value"
  end

  return "Is Dividend Adjusted: Unknown("..value..")"
end

-- Dissect: Is Dividend Adjusted
ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.is_dividend_adjusted, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Par Px

ice_icefutures_bgw_sbe_v7_0.last_par_px = {}

-- Size: Last Par Px
ice_icefutures_bgw_sbe_v7_0.last_par_px.size = 8

-- Parse: Last Par Px
ice_icefutures_bgw_sbe_v7_0.last_par_px.parse = TvbRange.le_int64

-- Display: Last Par Px
ice_icefutures_bgw_sbe_v7_0.last_par_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Par Px: No Value"
  end

  return "Last Par Px: "..value
end

-- Translate: Last Par Px
ice_icefutures_bgw_sbe_v7_0.last_par_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Last Par Px
ice_icefutures_bgw_sbe_v7_0.last_par_px.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.last_par_px.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.last_par_px.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.last_par_px.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.last_par_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.last_par_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px

ice_icefutures_bgw_sbe_v7_0.last_px = {}

-- Size: Last Px
ice_icefutures_bgw_sbe_v7_0.last_px.size = 8

-- Parse: Last Px
ice_icefutures_bgw_sbe_v7_0.last_px.parse = TvbRange.le_int64

-- Display: Last Px
ice_icefutures_bgw_sbe_v7_0.last_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Px: No Value"
  end

  return "Last Px: "..value
end

-- Translate: Last Px
ice_icefutures_bgw_sbe_v7_0.last_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Last Px
ice_icefutures_bgw_sbe_v7_0.last_px.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.last_px.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.last_px.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.last_px.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.last_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Shares

ice_icefutures_bgw_sbe_v7_0.last_shares = {}

-- Size: Last Shares
ice_icefutures_bgw_sbe_v7_0.last_shares.size = 8

-- Parse: Last Shares
ice_icefutures_bgw_sbe_v7_0.last_shares.parse = TvbRange.le_int64

-- Display: Last Shares
ice_icefutures_bgw_sbe_v7_0.last_shares.display = function(value)
  return "Last Shares: "..value
end

-- Translate: Last Shares
ice_icefutures_bgw_sbe_v7_0.last_shares.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Last Shares
ice_icefutures_bgw_sbe_v7_0.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.last_shares.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.last_shares.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.last_shares.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.last_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Qty

ice_icefutures_bgw_sbe_v7_0.leaves_qty = {}

-- Size: Leaves Qty
ice_icefutures_bgw_sbe_v7_0.leaves_qty.size = 8

-- Parse: Leaves Qty
ice_icefutures_bgw_sbe_v7_0.leaves_qty.parse = TvbRange.le_int64

-- Display: Leaves Qty
ice_icefutures_bgw_sbe_v7_0.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Translate: Leaves Qty
ice_icefutures_bgw_sbe_v7_0.leaves_qty.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Leaves Qty
ice_icefutures_bgw_sbe_v7_0.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leaves_qty.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.leaves_qty.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.leaves_qty.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Deals Suppressed

ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed = {}

-- Size: Leg Deals Suppressed
ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.size = 1

-- Parse: Leg Deals Suppressed
ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.parse = TvbRange.uint

-- Display: Leg Deals Suppressed
ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.labels = {
  [0] = "Leg Deals Suppressed: False (0)",
  [1] = "Leg Deals Suppressed: True (1)",
}

ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.labels[value] or "Leg Deals Suppressed: Unknown("..value..")"
end

-- Dissect: Leg Deals Suppressed
ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_deals_suppressed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Memo Field

ice_icefutures_bgw_sbe_v7_0.leg_memo_field = {}

-- Size: Leg Memo Field
ice_icefutures_bgw_sbe_v7_0.leg_memo_field.size = 12

-- Display: Leg Memo Field
ice_icefutures_bgw_sbe_v7_0.leg_memo_field.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Memo Field: No Value"
  end

  return "Leg Memo Field: "..value
end

-- Dissect: Leg Memo Field
ice_icefutures_bgw_sbe_v7_0.leg_memo_field.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_memo_field.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.leg_memo_field.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Memo Field: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_memo_field, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Opt Attribute

ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute = {}

-- Size: Leg Opt Attribute
ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.size = 4

-- Parse: Leg Opt Attribute
ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.parse = TvbRange.le_int

-- Display: Leg Opt Attribute
ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Leg Opt Attribute: No Value"
  end

  return "Leg Opt Attribute: "..value
end

-- Dissect: Leg Opt Attribute
ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_opt_attribute, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Option Delta: Required if legSecurityType is FUT or CS

ice_icefutures_bgw_sbe_v7_0.leg_option_delta = {}

-- Size: Leg Option Delta
ice_icefutures_bgw_sbe_v7_0.leg_option_delta.size = 4

-- Parse: Leg Option Delta
ice_icefutures_bgw_sbe_v7_0.leg_option_delta.parse = TvbRange.le_int

-- Display: Leg Option Delta
ice_icefutures_bgw_sbe_v7_0.leg_option_delta.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Leg Option Delta: No Value"
  end

  return "Leg Option Delta: "..value
end

-- Dissect: Leg Option Delta
ice_icefutures_bgw_sbe_v7_0.leg_option_delta.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_option_delta.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_option_delta.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_option_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_option_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Price: Required if legSecurityType is FUT

ice_icefutures_bgw_sbe_v7_0.leg_price = {}

-- Size: Leg Price
ice_icefutures_bgw_sbe_v7_0.leg_price.size = 8

-- Parse: Leg Price
ice_icefutures_bgw_sbe_v7_0.leg_price.parse = TvbRange.le_int64

-- Display: Leg Price
ice_icefutures_bgw_sbe_v7_0.leg_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Leg Price: No Value"
  end

  return "Leg Price: "..value
end

-- Translate: Leg Price
ice_icefutures_bgw_sbe_v7_0.leg_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Leg Price
ice_icefutures_bgw_sbe_v7_0.leg_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.leg_price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Qty

ice_icefutures_bgw_sbe_v7_0.leg_qty = {}

-- Size: Leg Qty
ice_icefutures_bgw_sbe_v7_0.leg_qty.size = 8

-- Parse: Leg Qty
ice_icefutures_bgw_sbe_v7_0.leg_qty.parse = TvbRange.le_int64

-- Display: Leg Qty
ice_icefutures_bgw_sbe_v7_0.leg_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Leg Qty: No Value"
  end

  return "Leg Qty: "..value
end

-- Translate: Leg Qty
ice_icefutures_bgw_sbe_v7_0.leg_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Leg Qty
ice_icefutures_bgw_sbe_v7_0.leg_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_qty.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.leg_qty.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_qty.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Price Denominator

ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator = {}

-- Size: Leg Ratio Price Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.size = 2

-- Parse: Leg Ratio Price Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.parse = TvbRange.le_int

-- Display: Leg Ratio Price Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.display = function(value)
  return "Leg Ratio Price Denominator: "..value
end

-- Dissect: Leg Ratio Price Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Price Numerator

ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator = {}

-- Size: Leg Ratio Price Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.size = 2

-- Parse: Leg Ratio Price Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.parse = TvbRange.le_int

-- Display: Leg Ratio Price Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.display = function(value)
  return "Leg Ratio Price Numerator: "..value
end

-- Dissect: Leg Ratio Price Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_price_numerator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty Denominator

ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator = {}

-- Size: Leg Ratio Qty Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.size = 2

-- Parse: Leg Ratio Qty Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.parse = TvbRange.le_int

-- Display: Leg Ratio Qty Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.display = function(value)
  return "Leg Ratio Qty Denominator: "..value
end

-- Dissect: Leg Ratio Qty Denominator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty Denominator Optional: Required if legSecurityType is OPT or FUT

ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional = {}

-- Size: Leg Ratio Qty Denominator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.size = 2

-- Parse: Leg Ratio Qty Denominator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.parse = TvbRange.le_int

-- Display: Leg Ratio Qty Denominator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.display = function(value)
  -- Check if field has value
  if value == -32768 then
    return "Leg Ratio Qty Denominator Optional: No Value"
  end

  return "Leg Ratio Qty Denominator Optional: "..value
end

-- Dissect: Leg Ratio Qty Denominator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_denominator_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty Numerator

ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator = {}

-- Size: Leg Ratio Qty Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.size = 2

-- Parse: Leg Ratio Qty Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.parse = TvbRange.le_int

-- Display: Leg Ratio Qty Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.display = function(value)
  return "Leg Ratio Qty Numerator: "..value
end

-- Dissect: Leg Ratio Qty Numerator
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_numerator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty Numerator Optional: Required if legSecurityType is OPT or FUT

ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional = {}

-- Size: Leg Ratio Qty Numerator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.size = 2

-- Parse: Leg Ratio Qty Numerator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.parse = TvbRange.le_int

-- Display: Leg Ratio Qty Numerator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.display = function(value)
  -- Check if field has value
  if value == -32768 then
    return "Leg Ratio Qty Numerator Optional: No Value"
  end

  return "Leg Ratio Qty Numerator Optional: "..value
end

-- Dissect: Leg Ratio Qty Numerator Optional
ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_ratio_qty_numerator_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id

ice_icefutures_bgw_sbe_v7_0.leg_security_id = {}

-- Size: Leg Security Id
ice_icefutures_bgw_sbe_v7_0.leg_security_id.size = 75

-- Display: Leg Security Id
ice_icefutures_bgw_sbe_v7_0.leg_security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Security Id: No Value"
  end

  return "Leg Security Id: "..value
end

-- Dissect: Leg Security Id
ice_icefutures_bgw_sbe_v7_0.leg_security_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_security_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.leg_security_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Security Id: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id Source

ice_icefutures_bgw_sbe_v7_0.leg_security_id_source = {}

-- Size: Leg Security Id Source
ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.size = 1

-- Parse: Leg Security Id Source
ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.parse = TvbRange.int

-- Display: Leg Security Id Source
ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.display = function(value)
  -- Check if field has value
  if value == -128 then
    return "Leg Security Id Source: No Value"
  end

  return "Leg Security Id Source: "..value
end

-- Dissect: Leg Security Id Source
ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Sub Type

ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type = {}

-- Size: Leg Security Sub Type
ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.size = 2

-- Parse: Leg Security Sub Type
ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.parse = TvbRange.le_int

-- Display: Leg Security Sub Type
ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.display = function(value)
  -- Check if field has value
  if value == -32768 then
    return "Leg Security Sub Type: No Value"
  end

  return "Leg Security Sub Type: "..value
end

-- Dissect: Leg Security Sub Type
ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Type

ice_icefutures_bgw_sbe_v7_0.leg_security_type = {}

-- Size: Leg Security Type
ice_icefutures_bgw_sbe_v7_0.leg_security_type.size = 1

-- Parse: Leg Security Type
ice_icefutures_bgw_sbe_v7_0.leg_security_type.parse = TvbRange.uint

-- Display: Leg Security Type
ice_icefutures_bgw_sbe_v7_0.leg_security_type.labels = {
  [1] = "Leg Security Type: Fut (1)",
  [2] = "Leg Security Type: Opt (2)",
  [3] = "Leg Security Type: Common Stock (3)",
  [4] = "Leg Security Type: Mleg (4)",
}

ice_icefutures_bgw_sbe_v7_0.leg_security_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.leg_security_type.labels[value] or "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
ice_icefutures_bgw_sbe_v7_0.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_security_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_security_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side

ice_icefutures_bgw_sbe_v7_0.leg_side = {}

-- Size: Leg Side
ice_icefutures_bgw_sbe_v7_0.leg_side.size = 1

-- Parse: Leg Side
ice_icefutures_bgw_sbe_v7_0.leg_side.parse = TvbRange.uint

-- Display: Leg Side
ice_icefutures_bgw_sbe_v7_0.leg_side.labels = {
  [1] = "Leg Side: Buy (1)",
  [2] = "Leg Side: Sell (2)",
}

ice_icefutures_bgw_sbe_v7_0.leg_side.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
ice_icefutures_bgw_sbe_v7_0.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_side.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_side.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol

ice_icefutures_bgw_sbe_v7_0.leg_symbol = {}

-- Size: Leg Symbol
ice_icefutures_bgw_sbe_v7_0.leg_symbol.size = 4

-- Parse: Leg Symbol
ice_icefutures_bgw_sbe_v7_0.leg_symbol.parse = TvbRange.le_int

-- Display: Leg Symbol
ice_icefutures_bgw_sbe_v7_0.leg_symbol.display = function(value)
  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
ice_icefutures_bgw_sbe_v7_0.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_symbol.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_symbol.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol Optional: legSymbol

ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional = {}

-- Size: Leg Symbol Optional
ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.size = 4

-- Parse: Leg Symbol Optional
ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.parse = TvbRange.le_int

-- Display: Leg Symbol Optional
ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Leg Symbol Optional: No Value"
  end

  return "Leg Symbol Optional: "..value
end

-- Dissect: Leg Symbol Optional
ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.leg_symbol_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Link Exec Id

ice_icefutures_bgw_sbe_v7_0.link_exec_id = {}

-- Size: Link Exec Id
ice_icefutures_bgw_sbe_v7_0.link_exec_id.size = 8

-- Parse: Link Exec Id
ice_icefutures_bgw_sbe_v7_0.link_exec_id.parse = TvbRange.le_int64

-- Display: Link Exec Id
ice_icefutures_bgw_sbe_v7_0.link_exec_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Link Exec Id: No Value"
  end

  return "Link Exec Id: "..value
end

-- Dissect: Link Exec Id
ice_icefutures_bgw_sbe_v7_0.link_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.link_exec_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.link_exec_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.link_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.link_exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Provision

ice_icefutures_bgw_sbe_v7_0.liquidity_provision = {}

-- Size: Liquidity Provision
ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size = 1

-- Parse: Liquidity Provision
ice_icefutures_bgw_sbe_v7_0.liquidity_provision.parse = TvbRange.uint

-- Display: Liquidity Provision
ice_icefutures_bgw_sbe_v7_0.liquidity_provision.display = function(value)
  if value == 0 then
    return "Liquidity Provision: False (0)"
  end
  if value == 1 then
    return "Liquidity Provision: True (1)"
  end
  if value == 255 then
    return "Liquidity Provision: No Value"
  end

  return "Liquidity Provision: Unknown("..value..")"
end

-- Dissect: Liquidity Provision
ice_icefutures_bgw_sbe_v7_0.liquidity_provision.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.liquidity_provision, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Seq No

ice_icefutures_bgw_sbe_v7_0.list_seq_no = {}

-- Size: List Seq No
ice_icefutures_bgw_sbe_v7_0.list_seq_no.size = 4

-- Parse: List Seq No
ice_icefutures_bgw_sbe_v7_0.list_seq_no.parse = TvbRange.le_int

-- Display: List Seq No
ice_icefutures_bgw_sbe_v7_0.list_seq_no.display = function(value)
  return "List Seq No: "..value
end

-- Dissect: List Seq No
ice_icefutures_bgw_sbe_v7_0.list_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.list_seq_no.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.list_seq_no.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.list_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.list_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size

ice_icefutures_bgw_sbe_v7_0.lot_size = {}

-- Size: Lot Size
ice_icefutures_bgw_sbe_v7_0.lot_size.size = 4

-- Parse: Lot Size
ice_icefutures_bgw_sbe_v7_0.lot_size.parse = TvbRange.le_int

-- Display: Lot Size
ice_icefutures_bgw_sbe_v7_0.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
ice_icefutures_bgw_sbe_v7_0.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.lot_size.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.lot_size.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size Multiplier

ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier = {}

-- Size: Lot Size Multiplier
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.size = 8

-- Parse: Lot Size Multiplier
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.parse = TvbRange.le_int64

-- Display: Lot Size Multiplier
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.display = function(value)
  return "Lot Size Multiplier: "..value
end

-- Translate: Lot Size Multiplier
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Lot Size Multiplier
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.lot_size_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size Multiplier Optional: lotSizeMultiplier

ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional = {}

-- Size: Lot Size Multiplier Optional
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.size = 8

-- Parse: Lot Size Multiplier Optional
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.parse = TvbRange.le_int64

-- Display: Lot Size Multiplier Optional
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Lot Size Multiplier Optional: No Value"
  end

  return "Lot Size Multiplier Optional: "..value
end

-- Translate: Lot Size Multiplier Optional
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Lot Size Multiplier Optional
ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.lot_size_multiplier_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Manual Order Indicator

ice_icefutures_bgw_sbe_v7_0.manual_order_indicator = {}

-- Size: Manual Order Indicator
ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.size = 1

-- Parse: Manual Order Indicator
ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.parse = TvbRange.uint

-- Display: Manual Order Indicator
ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.display = function(value)
  if value == 0 then
    return "Manual Order Indicator: False (0)"
  end
  if value == 1 then
    return "Manual Order Indicator: True (1)"
  end
  if value == 255 then
    return "Manual Order Indicator: No Value"
  end

  return "Manual Order Indicator: Unknown("..value..")"
end

-- Dissect: Manual Order Indicator
ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.manual_order_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Transparency Type

ice_icefutures_bgw_sbe_v7_0.market_transparency_type = {}

-- Size: Market Transparency Type
ice_icefutures_bgw_sbe_v7_0.market_transparency_type.size = 1

-- Parse: Market Transparency Type
ice_icefutures_bgw_sbe_v7_0.market_transparency_type.parse = TvbRange.uint

-- Display: Market Transparency Type
ice_icefutures_bgw_sbe_v7_0.market_transparency_type.display = function(value)
  if value == 0 then
    return "Market Transparency Type: False (0)"
  end
  if value == 1 then
    return "Market Transparency Type: True (1)"
  end
  if value == 255 then
    return "Market Transparency Type: No Value"
  end

  return "Market Transparency Type: Unknown("..value..")"
end

-- Dissect: Market Transparency Type
ice_icefutures_bgw_sbe_v7_0.market_transparency_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.market_transparency_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.market_transparency_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.market_transparency_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.market_transparency_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Type I D Optional: marketTypeID

ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional = {}

-- Size: Market Type I D Optional
ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.size = 4

-- Parse: Market Type I D Optional
ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.parse = TvbRange.le_int

-- Display: Market Type I D Optional
ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Market Type I D Optional: No Value"
  end

  return "Market Type I D Optional: "..value
end

-- Dissect: Market Type I D Optional
ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.market_type_i_d_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Type Id

ice_icefutures_bgw_sbe_v7_0.market_type_id = {}

-- Size: Market Type Id
ice_icefutures_bgw_sbe_v7_0.market_type_id.size = 4

-- Parse: Market Type Id
ice_icefutures_bgw_sbe_v7_0.market_type_id.parse = TvbRange.le_int

-- Display: Market Type Id
ice_icefutures_bgw_sbe_v7_0.market_type_id.display = function(value)
  return "Market Type Id: "..value
end

-- Dissect: Market Type Id
ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.market_type_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.market_type_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.market_type_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.market_type_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Reject Reason

ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.size = 1

-- Parse: Mass Cancel Reject Reason
ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.parse = TvbRange.uint

-- Display: Mass Cancel Reject Reason
ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.display = function(value)
  if value == 0 then
    return "Mass Cancel Reject Reason: Unsupported (0)"
  end
  if value == 6 then
    return "Mass Cancel Reject Reason: Invalid Trading Session (6)"
  end
  if value == 7 then
    return "Mass Cancel Reject Reason: Invalid Market (7)"
  end
  if value == 99 then
    return "Mass Cancel Reject Reason: Other (99)"
  end
  if value == 255 then
    return "Mass Cancel Reject Reason: No Value"
  end

  return "Mass Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Reject Reason
ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Request Type

ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type = {}

-- Size: Mass Cancel Request Type
ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.size = 1

-- Parse: Mass Cancel Request Type
ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.parse = TvbRange.uint

-- Display: Mass Cancel Request Type
ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.labels = {
  [6] = "Mass Cancel Request Type: Cancel For Trading Session (6)",
  [10] = "Mass Cancel Request Type: Cancel All For Trader (10)",
}

ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.labels[value] or "Mass Cancel Request Type: Unknown("..value..")"
end

-- Dissect: Mass Cancel Request Type
ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_cancel_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Response

ice_icefutures_bgw_sbe_v7_0.mass_cancel_response = {}

-- Size: Mass Cancel Response
ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.size = 1

-- Parse: Mass Cancel Response
ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.parse = TvbRange.uint

-- Display: Mass Cancel Response
ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.labels = {
  [0] = "Mass Cancel Response: Rejected (0)",
  [6] = "Mass Cancel Response: Cancel For Trading Session (6)",
  [10] = "Mass Cancel Response: Cancel All For Trader (10)",
}

ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.labels[value] or "Mass Cancel Response: Unknown("..value..")"
end

-- Dissect: Mass Cancel Response
ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_cancel_response, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Quotes Allowed

ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed = {}

-- Size: Mass Quotes Allowed
ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.size = 1

-- Parse: Mass Quotes Allowed
ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.parse = TvbRange.uint

-- Display: Mass Quotes Allowed
ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.display = function(value)
  if value == 0 then
    return "Mass Quotes Allowed: False (0)"
  end
  if value == 1 then
    return "Mass Quotes Allowed: True (1)"
  end
  if value == 255 then
    return "Mass Quotes Allowed: No Value"
  end

  return "Mass Quotes Allowed: Unknown("..value..")"
end

-- Dissect: Mass Quotes Allowed
ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quotes_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date

ice_icefutures_bgw_sbe_v7_0.maturity_date = {}

-- Size: Maturity Date
ice_icefutures_bgw_sbe_v7_0.maturity_date.size = 2

-- Parse: Maturity Date
ice_icefutures_bgw_sbe_v7_0.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
ice_icefutures_bgw_sbe_v7_0.maturity_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Maturity Date: No Value"
  end

  return string.format("Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Maturity Date
ice_icefutures_bgw_sbe_v7_0.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.maturity_date.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.maturity_date.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Price

ice_icefutures_bgw_sbe_v7_0.max_price = {}

-- Size: Max Price
ice_icefutures_bgw_sbe_v7_0.max_price.size = 8

-- Parse: Max Price
ice_icefutures_bgw_sbe_v7_0.max_price.parse = TvbRange.le_int64

-- Display: Max Price
ice_icefutures_bgw_sbe_v7_0.max_price.display = function(value)
  return "Max Price: "..value
end

-- Translate: Max Price
ice_icefutures_bgw_sbe_v7_0.max_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Max Price
ice_icefutures_bgw_sbe_v7_0.max_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.max_price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.max_price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.max_price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.max_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.max_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Show

ice_icefutures_bgw_sbe_v7_0.max_show = {}

-- Size: Max Show
ice_icefutures_bgw_sbe_v7_0.max_show.size = 8

-- Parse: Max Show
ice_icefutures_bgw_sbe_v7_0.max_show.parse = TvbRange.le_int64

-- Display: Max Show
ice_icefutures_bgw_sbe_v7_0.max_show.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Max Show: No Value"
  end

  return "Max Show: "..value
end

-- Translate: Max Show
ice_icefutures_bgw_sbe_v7_0.max_show.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Max Show
ice_icefutures_bgw_sbe_v7_0.max_show.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.max_show.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.max_show.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.max_show.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.max_show.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.max_show, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Me Acceptance Time

ice_icefutures_bgw_sbe_v7_0.me_acceptance_time = {}

-- Size: Me Acceptance Time
ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.size = 8

-- Parse: Me Acceptance Time
ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.parse = TvbRange.le_uint64

-- Dissect: Me Acceptance Time
ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Me Acceptance Time Optional: meAcceptanceTime

ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional = {}

-- Size: Me Acceptance Time Optional
ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional.size = 8

-- Parse: Me Acceptance Time Optional
ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional.parse = TvbRange.le_uint64

-- Dissect: Me Acceptance Time Optional
ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time_optional
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.me_acceptance_time_optional_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Me Acceptance Time Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Memo

ice_icefutures_bgw_sbe_v7_0.memo = {}

-- Size: Memo
ice_icefutures_bgw_sbe_v7_0.memo.size = 30

-- Display: Memo
ice_icefutures_bgw_sbe_v7_0.memo.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Memo: No Value"
  end

  return "Memo: "..value
end

-- Dissect: Memo
ice_icefutures_bgw_sbe_v7_0.memo.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.memo.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.memo.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Memo: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.memo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length

ice_icefutures_bgw_sbe_v7_0.message_length = {}

-- Size: Message Length
ice_icefutures_bgw_sbe_v7_0.message_length.size = 2

-- Parse: Message Length
ice_icefutures_bgw_sbe_v7_0.message_length.parse = TvbRange.le_uint

-- Display: Message Length
ice_icefutures_bgw_sbe_v7_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
ice_icefutures_bgw_sbe_v7_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.message_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.message_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mifid Id

ice_icefutures_bgw_sbe_v7_0.mifid_id = {}

-- Size: Mifid Id
ice_icefutures_bgw_sbe_v7_0.mifid_id.size = 8

-- Parse: Mifid Id
ice_icefutures_bgw_sbe_v7_0.mifid_id.parse = TvbRange.le_int64

-- Display: Mifid Id
ice_icefutures_bgw_sbe_v7_0.mifid_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Mifid Id: No Value"
  end

  return "Mifid Id: "..value
end

-- Dissect: Mifid Id
ice_icefutures_bgw_sbe_v7_0.mifid_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.mifid_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.mifid_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.mifid_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mifid_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mifid Regulated Market

ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market = {}

-- Size: Mifid Regulated Market
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.size = 1

-- Parse: Mifid Regulated Market
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.parse = TvbRange.uint

-- Display: Mifid Regulated Market
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.labels = {
  [0] = "Mifid Regulated Market: False (0)",
  [1] = "Mifid Regulated Market: True (1)",
}

ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.labels[value] or "Mifid Regulated Market: Unknown("..value..")"
end

-- Dissect: Mifid Regulated Market
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mifid_regulated_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mifid Regulated Market Optional: mifidRegulatedMarket

ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional = {}

-- Size: Mifid Regulated Market Optional
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.size = 1

-- Parse: Mifid Regulated Market Optional
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.parse = TvbRange.uint

-- Display: Mifid Regulated Market Optional
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.display = function(value)
  if value == 0 then
    return "Mifid Regulated Market Optional: False (0)"
  end
  if value == 1 then
    return "Mifid Regulated Market Optional: True (1)"
  end
  if value == 255 then
    return "Mifid Regulated Market Optional: No Value"
  end

  return "Mifid Regulated Market Optional: Unknown("..value..")"
end

-- Dissect: Mifid Regulated Market Optional
ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mifid_regulated_market_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price

ice_icefutures_bgw_sbe_v7_0.min_price = {}

-- Size: Min Price
ice_icefutures_bgw_sbe_v7_0.min_price.size = 8

-- Parse: Min Price
ice_icefutures_bgw_sbe_v7_0.min_price.parse = TvbRange.le_int64

-- Display: Min Price
ice_icefutures_bgw_sbe_v7_0.min_price.display = function(value)
  return "Min Price: "..value
end

-- Translate: Min Price
ice_icefutures_bgw_sbe_v7_0.min_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Min Price
ice_icefutures_bgw_sbe_v7_0.min_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.min_price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.min_price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.min_price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.min_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.min_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Seq No

ice_icefutures_bgw_sbe_v7_0.new_seq_no = {}

-- Size: New Seq No
ice_icefutures_bgw_sbe_v7_0.new_seq_no.size = 4

-- Parse: New Seq No
ice_icefutures_bgw_sbe_v7_0.new_seq_no.parse = TvbRange.le_uint

-- Display: New Seq No
ice_icefutures_bgw_sbe_v7_0.new_seq_no.display = function(value)
  return "New Seq No: "..value
end

-- Dissect: New Seq No
ice_icefutures_bgw_sbe_v7_0.new_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.new_seq_no.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.new_seq_no.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.new_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Leg Executions

ice_icefutures_bgw_sbe_v7_0.no_leg_executions = {}

-- Size: No Leg Executions
ice_icefutures_bgw_sbe_v7_0.no_leg_executions.size = 2

-- Parse: No Leg Executions
ice_icefutures_bgw_sbe_v7_0.no_leg_executions.parse = TvbRange.le_int

-- Display: No Leg Executions
ice_icefutures_bgw_sbe_v7_0.no_leg_executions.display = function(value)
  -- Check if field has value
  if value == -32768 then
    return "No Leg Executions: No Value"
  end

  return "No Leg Executions: "..value
end

-- Dissect: No Leg Executions
ice_icefutures_bgw_sbe_v7_0.no_leg_executions.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.no_leg_executions.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.no_leg_executions.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.no_leg_executions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.no_leg_executions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Rpts

ice_icefutures_bgw_sbe_v7_0.no_rpts = {}

-- Size: No Rpts
ice_icefutures_bgw_sbe_v7_0.no_rpts.size = 4

-- Parse: No Rpts
ice_icefutures_bgw_sbe_v7_0.no_rpts.parse = TvbRange.le_int

-- Display: No Rpts
ice_icefutures_bgw_sbe_v7_0.no_rpts.display = function(value)
  return "No Rpts: "..value
end

-- Dissect: No Rpts
ice_icefutures_bgw_sbe_v7_0.no_rpts.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.no_rpts.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.no_rpts.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.no_rpts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.no_rpts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Non Commoditized Market

ice_icefutures_bgw_sbe_v7_0.non_commoditized_market = {}

-- Size: Non Commoditized Market
ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.size = 1

-- Parse: Non Commoditized Market
ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.parse = TvbRange.uint

-- Display: Non Commoditized Market
ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.display = function(value)
  if value == 0 then
    return "Non Commoditized Market: False (0)"
  end
  if value == 1 then
    return "Non Commoditized Market: True (1)"
  end
  if value == 255 then
    return "Non Commoditized Market: No Value"
  end

  return "Non Commoditized Market: Unknown("..value..")"
end

-- Dissect: Non Commoditized Market
ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.non_commoditized_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

ice_icefutures_bgw_sbe_v7_0.num_in_group = {}

-- Size: Num In Group
ice_icefutures_bgw_sbe_v7_0.num_in_group.size = 2

-- Parse: Num In Group
ice_icefutures_bgw_sbe_v7_0.num_in_group.parse = TvbRange.le_uint

-- Display: Num In Group
ice_icefutures_bgw_sbe_v7_0.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
ice_icefutures_bgw_sbe_v7_0.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.num_in_group.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.num_in_group.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Cycles

ice_icefutures_bgw_sbe_v7_0.num_of_cycles = {}

-- Size: Num Of Cycles
ice_icefutures_bgw_sbe_v7_0.num_of_cycles.size = 2

-- Parse: Num Of Cycles
ice_icefutures_bgw_sbe_v7_0.num_of_cycles.parse = TvbRange.le_int

-- Display: Num Of Cycles
ice_icefutures_bgw_sbe_v7_0.num_of_cycles.display = function(value)
  return "Num Of Cycles: "..value
end

-- Dissect: Num Of Cycles
ice_icefutures_bgw_sbe_v7_0.num_of_cycles.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.num_of_cycles.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.num_of_cycles.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.num_of_cycles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_cycles, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Cycles Optional: numOfCycles

ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional = {}

-- Size: Num Of Cycles Optional
ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.size = 2

-- Parse: Num Of Cycles Optional
ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.parse = TvbRange.le_int

-- Display: Num Of Cycles Optional
ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.display = function(value)
  -- Check if field has value
  if value == -32768 then
    return "Num Of Cycles Optional: No Value"
  end

  return "Num Of Cycles Optional: "..value
end

-- Dissect: Num Of Cycles Optional
ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_cycles_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Decimal Price

ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price = {}

-- Size: Num Of Decimal Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.size = 1

-- Parse: Num Of Decimal Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.parse = TvbRange.int

-- Display: Num Of Decimal Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.display = function(value)
  return "Num Of Decimal Price: "..value
end

-- Dissect: Num Of Decimal Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_decimal_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Decimal Qty

ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty = {}

-- Size: Num Of Decimal Qty
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.size = 1

-- Parse: Num Of Decimal Qty
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.parse = TvbRange.int

-- Display: Num Of Decimal Qty
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.display = function(value)
  return "Num Of Decimal Qty: "..value
end

-- Dissect: Num Of Decimal Qty
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_decimal_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Decimal Strike Price

ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price = {}

-- Size: Num Of Decimal Strike Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.size = 1

-- Parse: Num Of Decimal Strike Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.parse = TvbRange.int

-- Display: Num Of Decimal Strike Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.display = function(value)
  -- Check if field has value
  if value == -128 then
    return "Num Of Decimal Strike Price: No Value"
  end

  return "Num Of Decimal Strike Price: "..value
end

-- Dissect: Num Of Decimal Strike Price
ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_decimal_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Lots

ice_icefutures_bgw_sbe_v7_0.num_of_lots = {}

-- Size: Num Of Lots
ice_icefutures_bgw_sbe_v7_0.num_of_lots.size = 8

-- Parse: Num Of Lots
ice_icefutures_bgw_sbe_v7_0.num_of_lots.parse = TvbRange.le_int64

-- Display: Num Of Lots
ice_icefutures_bgw_sbe_v7_0.num_of_lots.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Num Of Lots: No Value"
  end

  return "Num Of Lots: "..value
end

-- Dissect: Num Of Lots
ice_icefutures_bgw_sbe_v7_0.num_of_lots.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.num_of_lots.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.num_of_lots.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.num_of_lots.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.num_of_lots, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Exchange Increment Price

ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price = {}

-- Size: Off Exchange Increment Price
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.size = 8

-- Parse: Off Exchange Increment Price
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.parse = TvbRange.le_int64

-- Display: Off Exchange Increment Price
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.display = function(value)
  return "Off Exchange Increment Price: "..value
end

-- Translate: Off Exchange Increment Price
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Off Exchange Increment Price
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Exchange Increment Price Optional: offExchangeIncrementPrice

ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional = {}

-- Size: Off Exchange Increment Price Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.size = 8

-- Parse: Off Exchange Increment Price Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.parse = TvbRange.le_int64

-- Display: Off Exchange Increment Price Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Off Exchange Increment Price Optional: No Value"
  end

  return "Off Exchange Increment Price Optional: "..value
end

-- Translate: Off Exchange Increment Price Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Off Exchange Increment Price Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_price_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Exchange Increment Qty

ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty = {}

-- Size: Off Exchange Increment Qty
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.size = 8

-- Parse: Off Exchange Increment Qty
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.parse = TvbRange.le_int64

-- Display: Off Exchange Increment Qty
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.display = function(value)
  return "Off Exchange Increment Qty: "..value
end

-- Translate: Off Exchange Increment Qty
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Off Exchange Increment Qty
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Exchange Increment Qty Optional: offExchangeIncrementQty

ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional = {}

-- Size: Off Exchange Increment Qty Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.size = 8

-- Parse: Off Exchange Increment Qty Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.parse = TvbRange.le_int64

-- Display: Off Exchange Increment Qty Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Off Exchange Increment Qty Optional: No Value"
  end

  return "Off Exchange Increment Qty Optional: "..value
end

-- Translate: Off Exchange Increment Qty Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Off Exchange Increment Qty Optional
ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.off_exchange_increment_qty_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Px

ice_icefutures_bgw_sbe_v7_0.offer_px = {}

-- Size: Offer Px
ice_icefutures_bgw_sbe_v7_0.offer_px.size = 8

-- Parse: Offer Px
ice_icefutures_bgw_sbe_v7_0.offer_px.parse = TvbRange.le_int64

-- Display: Offer Px
ice_icefutures_bgw_sbe_v7_0.offer_px.display = function(value)
  return "Offer Px: "..value
end

-- Translate: Offer Px
ice_icefutures_bgw_sbe_v7_0.offer_px.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Offer Px
ice_icefutures_bgw_sbe_v7_0.offer_px.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.offer_px.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.offer_px.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.offer_px.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.offer_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.offer_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Sz

ice_icefutures_bgw_sbe_v7_0.offer_sz = {}

-- Size: Offer Sz
ice_icefutures_bgw_sbe_v7_0.offer_sz.size = 8

-- Parse: Offer Sz
ice_icefutures_bgw_sbe_v7_0.offer_sz.parse = TvbRange.le_int64

-- Display: Offer Sz
ice_icefutures_bgw_sbe_v7_0.offer_sz.display = function(value)
  return "Offer Sz: "..value
end

-- Translate: Offer Sz
ice_icefutures_bgw_sbe_v7_0.offer_sz.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Offer Sz
ice_icefutures_bgw_sbe_v7_0.offer_sz.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.offer_sz.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.offer_sz.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.offer_sz.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.offer_sz.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.offer_sz, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- On Behalf Of Comp Id

ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id = {}

-- Size: On Behalf Of Comp Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.size = 41

-- Display: On Behalf Of Comp Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "On Behalf Of Comp Id: No Value"
  end

  return "On Behalf Of Comp Id: "..value
end

-- Dissect: On Behalf Of Comp Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "On Behalf Of Comp Id: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_comp_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- On Behalf Of Location I D Optional: onBehalfOfLocationID

ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional = {}

-- Size: On Behalf Of Location I D Optional
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional.size = 41

-- Display: On Behalf Of Location I D Optional
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "On Behalf Of Location I D Optional: No Value"
  end

  return "On Behalf Of Location I D Optional: "..value
end

-- Dissect: On Behalf Of Location I D Optional
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "On Behalf Of Location I D Optional: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_location_i_d_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- On Behalf Of Location Id

ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id = {}

-- Size: On Behalf Of Location Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.size = 41

-- Display: On Behalf Of Location Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "On Behalf Of Location Id: No Value"
  end

  return "On Behalf Of Location Id: "..value
end

-- Dissect: On Behalf Of Location Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_location_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- On Behalf Of Sub I D Optional: onBehalfOfSubID

ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional = {}

-- Size: On Behalf Of Sub I D Optional
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.size = 41

-- Display: On Behalf Of Sub I D Optional
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "On Behalf Of Sub I D Optional: No Value"
  end

  return "On Behalf Of Sub I D Optional: "..value
end

-- Dissect: On Behalf Of Sub I D Optional
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "On Behalf Of Sub I D Optional: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_sub_i_d_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- On Behalf Of Sub Id

ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id = {}

-- Size: On Behalf Of Sub Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.size = 41

-- Display: On Behalf Of Sub Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "On Behalf Of Sub Id: No Value"
  end

  return "On Behalf Of Sub Id: "..value
end

-- Dissect: On Behalf Of Sub Id
ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.on_behalf_of_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Options Allowed

ice_icefutures_bgw_sbe_v7_0.options_allowed = {}

-- Size: Options Allowed
ice_icefutures_bgw_sbe_v7_0.options_allowed.size = 1

-- Parse: Options Allowed
ice_icefutures_bgw_sbe_v7_0.options_allowed.parse = TvbRange.uint

-- Display: Options Allowed
ice_icefutures_bgw_sbe_v7_0.options_allowed.display = function(value)
  if value == 0 then
    return "Options Allowed: False (0)"
  end
  if value == 1 then
    return "Options Allowed: True (1)"
  end
  if value == 255 then
    return "Options Allowed: No Value"
  end

  return "Options Allowed: Unknown("..value..")"
end

-- Dissect: Options Allowed
ice_icefutures_bgw_sbe_v7_0.options_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.options_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.options_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.options_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.options_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type

ice_icefutures_bgw_sbe_v7_0.ord_type = {}

-- Size: Ord Type
ice_icefutures_bgw_sbe_v7_0.ord_type.size = 1

-- Parse: Ord Type
ice_icefutures_bgw_sbe_v7_0.ord_type.parse = TvbRange.uint

-- Display: Ord Type
ice_icefutures_bgw_sbe_v7_0.ord_type.labels = {
  [1] = "Ord Type: Market (1)",
  [2] = "Ord Type: Limit (2)",
  [3] = "Ord Type: Stop (3)",
  [4] = "Ord Type: Stop Limit (4)",
}

ice_icefutures_bgw_sbe_v7_0.ord_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.ord_type.labels[value] or "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
ice_icefutures_bgw_sbe_v7_0.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.ord_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.ord_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type Optional: ordType

ice_icefutures_bgw_sbe_v7_0.ord_type_optional = {}

-- Size: Ord Type Optional
ice_icefutures_bgw_sbe_v7_0.ord_type_optional.size = 1

-- Parse: Ord Type Optional
ice_icefutures_bgw_sbe_v7_0.ord_type_optional.parse = TvbRange.uint

-- Display: Ord Type Optional
ice_icefutures_bgw_sbe_v7_0.ord_type_optional.display = function(value)
  if value == 1 then
    return "Ord Type Optional: Market (1)"
  end
  if value == 2 then
    return "Ord Type Optional: Limit (2)"
  end
  if value == 3 then
    return "Ord Type Optional: Stop (3)"
  end
  if value == 4 then
    return "Ord Type Optional: Stop Limit (4)"
  end
  if value == 255 then
    return "Ord Type Optional: No Value"
  end

  return "Ord Type Optional: Unknown("..value..")"
end

-- Dissect: Ord Type Optional
ice_icefutures_bgw_sbe_v7_0.ord_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.ord_type_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.ord_type_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.ord_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ord_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

ice_icefutures_bgw_sbe_v7_0.order_id = {}

-- Size: Order Id
ice_icefutures_bgw_sbe_v7_0.order_id.size = 8

-- Parse: Order Id
ice_icefutures_bgw_sbe_v7_0.order_id.parse = TvbRange.le_int64

-- Display: Order Id
ice_icefutures_bgw_sbe_v7_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
ice_icefutures_bgw_sbe_v7_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.order_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.order_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty

ice_icefutures_bgw_sbe_v7_0.order_qty = {}

-- Size: Order Qty
ice_icefutures_bgw_sbe_v7_0.order_qty.size = 8

-- Parse: Order Qty
ice_icefutures_bgw_sbe_v7_0.order_qty.parse = TvbRange.le_int64

-- Display: Order Qty
ice_icefutures_bgw_sbe_v7_0.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Translate: Order Qty
ice_icefutures_bgw_sbe_v7_0.order_qty.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Order Qty
ice_icefutures_bgw_sbe_v7_0.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.order_qty.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.order_qty.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.order_qty.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty Optional: orderQty

ice_icefutures_bgw_sbe_v7_0.order_qty_optional = {}

-- Size: Order Qty Optional
ice_icefutures_bgw_sbe_v7_0.order_qty_optional.size = 8

-- Parse: Order Qty Optional
ice_icefutures_bgw_sbe_v7_0.order_qty_optional.parse = TvbRange.le_int64

-- Display: Order Qty Optional
ice_icefutures_bgw_sbe_v7_0.order_qty_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Order Qty Optional: No Value"
  end

  return "Order Qty Optional: "..value
end

-- Translate: Order Qty Optional
ice_icefutures_bgw_sbe_v7_0.order_qty_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Order Qty Optional
ice_icefutures_bgw_sbe_v7_0.order_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.order_qty_optional.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.order_qty_optional.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.order_qty_optional.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.order_qty_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_qty_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order State

ice_icefutures_bgw_sbe_v7_0.order_state = {}

-- Size: Order State
ice_icefutures_bgw_sbe_v7_0.order_state.size = 1

-- Parse: Order State
ice_icefutures_bgw_sbe_v7_0.order_state.parse = TvbRange.uint

-- Display: Order State
ice_icefutures_bgw_sbe_v7_0.order_state.display = function(value)
  if value == 0 then
    return "Order State: Active (0)"
  end
  if value == 1 then
    return "Order State: Inactive (1)"
  end
  if value == 2 then
    return "Order State: Withdrawn (2)"
  end
  if value == 4 then
    return "Order State: Consummated (4)"
  end
  if value == 6 then
    return "Order State: Elected (6)"
  end
  if value == 255 then
    return "Order State: No Value"
  end

  return "Order State: Unknown("..value..")"
end

-- Dissect: Order State
ice_icefutures_bgw_sbe_v7_0.order_state.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.order_state.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.order_state.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.order_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Status

ice_icefutures_bgw_sbe_v7_0.order_status = {}

-- Size: Order Status
ice_icefutures_bgw_sbe_v7_0.order_status.size = 1

-- Parse: Order Status
ice_icefutures_bgw_sbe_v7_0.order_status.parse = TvbRange.uint

-- Display: Order Status
ice_icefutures_bgw_sbe_v7_0.order_status.display = function(value)
  if value == 0 then
    return "Order Status: New (0)"
  end
  if value == 1 then
    return "Order Status: Partial Fill (1)"
  end
  if value == 2 then
    return "Order Status: Fill (2)"
  end
  if value == 4 then
    return "Order Status: Canceled (4)"
  end
  if value == 5 then
    return "Order Status: Replace (5)"
  end
  if value == 8 then
    return "Order Status: Rejected (8)"
  end
  if value == 255 then
    return "Order Status: No Value"
  end

  return "Order Status: Unknown("..value..")"
end

-- Dissect: Order Status
ice_icefutures_bgw_sbe_v7_0.order_status.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.order_status.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.order_status.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord I D Optional: origClOrdID

ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional = {}

-- Size: Orig Cl Ord I D Optional
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.size = 8

-- Parse: Orig Cl Ord I D Optional
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.parse = TvbRange.le_int64

-- Display: Orig Cl Ord I D Optional
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Orig Cl Ord I D Optional: No Value"
  end

  return "Orig Cl Ord I D Optional: "..value
end

-- Dissect: Orig Cl Ord I D Optional
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.orig_cl_ord_i_d_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id

ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.size = 8

-- Parse: Orig Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.parse = TvbRange.le_int64

-- Display: Orig Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.display = function(value)
  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Creation Timestamp

ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp = {}

-- Size: Original Creation Timestamp
ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.size = 8

-- Parse: Original Creation Timestamp
ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.parse = TvbRange.le_uint64

-- Display: Original Creation Timestamp
ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.display = function(value)
  return "Original Creation Timestamp: "..value
end

-- Dissect: Original Creation Timestamp
ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.original_creation_timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original System Id

ice_icefutures_bgw_sbe_v7_0.original_system_id = {}

-- Size: Original System Id
ice_icefutures_bgw_sbe_v7_0.original_system_id.size = 8

-- Parse: Original System Id
ice_icefutures_bgw_sbe_v7_0.original_system_id.parse = TvbRange.le_int64

-- Display: Original System Id
ice_icefutures_bgw_sbe_v7_0.original_system_id.display = function(value)
  return "Original System Id: "..value
end

-- Dissect: Original System Id
ice_icefutures_bgw_sbe_v7_0.original_system_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.original_system_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.original_system_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.original_system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.original_system_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Originator User Id

ice_icefutures_bgw_sbe_v7_0.originator_user_id = {}

-- Size: Originator User Id
ice_icefutures_bgw_sbe_v7_0.originator_user_id.size = 20

-- Display: Originator User Id
ice_icefutures_bgw_sbe_v7_0.originator_user_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Originator User Id: No Value"
  end

  return "Originator User Id: "..value
end

-- Dissect: Originator User Id
ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.originator_user_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.originator_user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.originator_user_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Override Block Min

ice_icefutures_bgw_sbe_v7_0.override_block_min = {}

-- Size: Override Block Min
ice_icefutures_bgw_sbe_v7_0.override_block_min.size = 1

-- Parse: Override Block Min
ice_icefutures_bgw_sbe_v7_0.override_block_min.parse = TvbRange.uint

-- Display: Override Block Min
ice_icefutures_bgw_sbe_v7_0.override_block_min.display = function(value)
  if value == 0 then
    return "Override Block Min: False (0)"
  end
  if value == 1 then
    return "Override Block Min: True (1)"
  end
  if value == 255 then
    return "Override Block Min: No Value"
  end

  return "Override Block Min: Unknown("..value..")"
end

-- Dissect: Override Block Min
ice_icefutures_bgw_sbe_v7_0.override_block_min.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.override_block_min.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.override_block_min.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.override_block_min.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.override_block_min, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Physical Code Data

ice_icefutures_bgw_sbe_v7_0.physical_code_data = {}

-- Display: Physical Code Data
ice_icefutures_bgw_sbe_v7_0.physical_code_data.display = function(value)
  return "Physical Code Data: "..value
end

-- Dissect runtime sized field: Physical Code Data
ice_icefutures_bgw_sbe_v7_0.physical_code_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.physical_code_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.physical_code_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Physical Code Length

ice_icefutures_bgw_sbe_v7_0.physical_code_length = {}

-- Size: Physical Code Length
ice_icefutures_bgw_sbe_v7_0.physical_code_length.size = 2

-- Parse: Physical Code Length
ice_icefutures_bgw_sbe_v7_0.physical_code_length.parse = TvbRange.le_uint

-- Display: Physical Code Length
ice_icefutures_bgw_sbe_v7_0.physical_code_length.display = function(value)
  return "Physical Code Length: "..value
end

-- Dissect: Physical Code Length
ice_icefutures_bgw_sbe_v7_0.physical_code_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.physical_code_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.physical_code_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.physical_code_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.physical_code_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Port

ice_icefutures_bgw_sbe_v7_0.port = {}

-- Size: Port
ice_icefutures_bgw_sbe_v7_0.port.size = 2

-- Parse: Port
ice_icefutures_bgw_sbe_v7_0.port.parse = TvbRange.le_int

-- Display: Port
ice_icefutures_bgw_sbe_v7_0.port.display = function(value)
  -- Check if field has value
  if value == -32768 then
    return "Port: No Value"
  end

  return "Port: "..value
end

-- Dissect: Port
ice_icefutures_bgw_sbe_v7_0.port.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.port.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.port.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.port.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.port, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Position Effect

ice_icefutures_bgw_sbe_v7_0.position_effect = {}

-- Size: Position Effect
ice_icefutures_bgw_sbe_v7_0.position_effect.size = 1

-- Display: Position Effect
ice_icefutures_bgw_sbe_v7_0.position_effect.display = function(value)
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
  if value == 0 then
    return "Position Effect: No Value"
  end

  return "Position Effect: Unknown("..value..")"
end

-- Dissect: Position Effect
ice_icefutures_bgw_sbe_v7_0.position_effect.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.position_effect.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.position_effect.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Position Effect: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.position_effect, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

ice_icefutures_bgw_sbe_v7_0.price = {}

-- Size: Price
ice_icefutures_bgw_sbe_v7_0.price.size = 8

-- Parse: Price
ice_icefutures_bgw_sbe_v7_0.price.parse = TvbRange.le_int64

-- Display: Price
ice_icefutures_bgw_sbe_v7_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
ice_icefutures_bgw_sbe_v7_0.price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Price
ice_icefutures_bgw_sbe_v7_0.price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Denomination Data

ice_icefutures_bgw_sbe_v7_0.price_denomination_data = {}

-- Display: Price Denomination Data
ice_icefutures_bgw_sbe_v7_0.price_denomination_data.display = function(value)
  return "Price Denomination Data: "..value
end

-- Dissect runtime sized field: Price Denomination Data
ice_icefutures_bgw_sbe_v7_0.price_denomination_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.price_denomination_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_denomination_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Price Denomination Length

ice_icefutures_bgw_sbe_v7_0.price_denomination_length = {}

-- Size: Price Denomination Length
ice_icefutures_bgw_sbe_v7_0.price_denomination_length.size = 2

-- Parse: Price Denomination Length
ice_icefutures_bgw_sbe_v7_0.price_denomination_length.parse = TvbRange.le_uint

-- Display: Price Denomination Length
ice_icefutures_bgw_sbe_v7_0.price_denomination_length.display = function(value)
  return "Price Denomination Length: "..value
end

-- Dissect: Price Denomination Length
ice_icefutures_bgw_sbe_v7_0.price_denomination_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.price_denomination_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.price_denomination_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.price_denomination_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_denomination_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Optional: price

ice_icefutures_bgw_sbe_v7_0.price_optional = {}

-- Size: Price Optional
ice_icefutures_bgw_sbe_v7_0.price_optional.size = 8

-- Parse: Price Optional
ice_icefutures_bgw_sbe_v7_0.price_optional.parse = TvbRange.le_int64

-- Display: Price Optional
ice_icefutures_bgw_sbe_v7_0.price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price Optional: No Value"
  end

  return "Price Optional: "..value
end

-- Translate: Price Optional
ice_icefutures_bgw_sbe_v7_0.price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Price Optional
ice_icefutures_bgw_sbe_v7_0.price_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.price_optional.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.price_optional.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.price_optional.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type

ice_icefutures_bgw_sbe_v7_0.price_type = {}

-- Size: Price Type
ice_icefutures_bgw_sbe_v7_0.price_type.size = 1

-- Parse: Price Type
ice_icefutures_bgw_sbe_v7_0.price_type.parse = TvbRange.uint

-- Display: Price Type
ice_icefutures_bgw_sbe_v7_0.price_type.display = function(value)
  if value == 2 then
    return "Price Type: Per Contract (2)"
  end
  if value == 10 then
    return "Price Type: Fixed Cabinet Trade Price (10)"
  end
  if value == 100 then
    return "Price Type: Fixed Rate (100)"
  end
  if value == 101 then
    return "Price Type: Npv (101)"
  end
  if value == 102 then
    return "Price Type: Rate Differential (102)"
  end
  if value == 103 then
    return "Price Type: Npv Differential (103)"
  end
  if value == 255 then
    return "Price Type: No Value"
  end

  return "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
ice_icefutures_bgw_sbe_v7_0.price_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.price_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.price_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Unit Data

ice_icefutures_bgw_sbe_v7_0.price_unit_data = {}

-- Display: Price Unit Data
ice_icefutures_bgw_sbe_v7_0.price_unit_data.display = function(value)
  return "Price Unit Data: "..value
end

-- Dissect runtime sized field: Price Unit Data
ice_icefutures_bgw_sbe_v7_0.price_unit_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.price_unit_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_unit_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Price Unit Length

ice_icefutures_bgw_sbe_v7_0.price_unit_length = {}

-- Size: Price Unit Length
ice_icefutures_bgw_sbe_v7_0.price_unit_length.size = 2

-- Parse: Price Unit Length
ice_icefutures_bgw_sbe_v7_0.price_unit_length.parse = TvbRange.le_uint

-- Display: Price Unit Length
ice_icefutures_bgw_sbe_v7_0.price_unit_length.display = function(value)
  return "Price Unit Length: "..value
end

-- Dissect: Price Unit Length
ice_icefutures_bgw_sbe_v7_0.price_unit_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.price_unit_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.price_unit_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.price_unit_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_unit_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Desc Data

ice_icefutures_bgw_sbe_v7_0.product_desc_data = {}

-- Display: Product Desc Data
ice_icefutures_bgw_sbe_v7_0.product_desc_data.display = function(value)
  return "Product Desc Data: "..value
end

-- Dissect runtime sized field: Product Desc Data
ice_icefutures_bgw_sbe_v7_0.product_desc_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.product_desc_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_desc_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Product Desc Length

ice_icefutures_bgw_sbe_v7_0.product_desc_length = {}

-- Size: Product Desc Length
ice_icefutures_bgw_sbe_v7_0.product_desc_length.size = 2

-- Parse: Product Desc Length
ice_icefutures_bgw_sbe_v7_0.product_desc_length.parse = TvbRange.le_uint

-- Display: Product Desc Length
ice_icefutures_bgw_sbe_v7_0.product_desc_length.display = function(value)
  return "Product Desc Length: "..value
end

-- Dissect: Product Desc Length
ice_icefutures_bgw_sbe_v7_0.product_desc_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.product_desc_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.product_desc_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.product_desc_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_desc_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Group Data

ice_icefutures_bgw_sbe_v7_0.product_group_data = {}

-- Display: Product Group Data
ice_icefutures_bgw_sbe_v7_0.product_group_data.display = function(value)
  return "Product Group Data: "..value
end

-- Dissect runtime sized field: Product Group Data
ice_icefutures_bgw_sbe_v7_0.product_group_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.product_group_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_group_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Product Group Length

ice_icefutures_bgw_sbe_v7_0.product_group_length = {}

-- Size: Product Group Length
ice_icefutures_bgw_sbe_v7_0.product_group_length.size = 2

-- Parse: Product Group Length
ice_icefutures_bgw_sbe_v7_0.product_group_length.parse = TvbRange.le_uint

-- Display: Product Group Length
ice_icefutures_bgw_sbe_v7_0.product_group_length.display = function(value)
  return "Product Group Length: "..value
end

-- Dissect: Product Group Length
ice_icefutures_bgw_sbe_v7_0.product_group_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.product_group_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.product_group_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.product_group_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_group_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product I D Optional: productID

ice_icefutures_bgw_sbe_v7_0.product_i_d_optional = {}

-- Size: Product I D Optional
ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.size = 4

-- Parse: Product I D Optional
ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.parse = TvbRange.le_int

-- Display: Product I D Optional
ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Product I D Optional: No Value"
  end

  return "Product I D Optional: "..value
end

-- Dissect: Product I D Optional
ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_i_d_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id

ice_icefutures_bgw_sbe_v7_0.product_id = {}

-- Size: Product Id
ice_icefutures_bgw_sbe_v7_0.product_id.size = 4

-- Parse: Product Id
ice_icefutures_bgw_sbe_v7_0.product_id.parse = TvbRange.le_int

-- Display: Product Id
ice_icefutures_bgw_sbe_v7_0.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
ice_icefutures_bgw_sbe_v7_0.product_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.product_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.product_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Name Data

ice_icefutures_bgw_sbe_v7_0.product_name_data = {}

-- Display: Product Name Data
ice_icefutures_bgw_sbe_v7_0.product_name_data.display = function(value)
  return "Product Name Data: "..value
end

-- Dissect runtime sized field: Product Name Data
ice_icefutures_bgw_sbe_v7_0.product_name_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.product_name_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_name_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Product Name Length

ice_icefutures_bgw_sbe_v7_0.product_name_length = {}

-- Size: Product Name Length
ice_icefutures_bgw_sbe_v7_0.product_name_length.size = 2

-- Parse: Product Name Length
ice_icefutures_bgw_sbe_v7_0.product_name_length.parse = TvbRange.le_uint

-- Display: Product Name Length
ice_icefutures_bgw_sbe_v7_0.product_name_length.display = function(value)
  return "Product Name Length: "..value
end

-- Dissect: Product Name Length
ice_icefutures_bgw_sbe_v7_0.product_name_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.product_name_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.product_name_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.product_name_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_name_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Type

ice_icefutures_bgw_sbe_v7_0.product_type = {}

-- Size: Product Type
ice_icefutures_bgw_sbe_v7_0.product_type.size = 12

-- Display: Product Type
ice_icefutures_bgw_sbe_v7_0.product_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Product Type: No Value"
  end

  return "Product Type: "..value
end

-- Dissect: Product Type
ice_icefutures_bgw_sbe_v7_0.product_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.product_type.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.product_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Product Type: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call

ice_icefutures_bgw_sbe_v7_0.put_or_call = {}

-- Size: Put Or Call
ice_icefutures_bgw_sbe_v7_0.put_or_call.size = 1

-- Parse: Put Or Call
ice_icefutures_bgw_sbe_v7_0.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
ice_icefutures_bgw_sbe_v7_0.put_or_call.display = function(value)
  if value == 0 then
    return "Put Or Call: False (0)"
  end
  if value == 1 then
    return "Put Or Call: True (1)"
  end
  if value == 255 then
    return "Put Or Call: No Value"
  end

  return "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
ice_icefutures_bgw_sbe_v7_0.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.put_or_call.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.put_or_call.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Ack Status

ice_icefutures_bgw_sbe_v7_0.quote_ack_status = {}

-- Size: Quote Ack Status
ice_icefutures_bgw_sbe_v7_0.quote_ack_status.size = 2

-- Parse: Quote Ack Status
ice_icefutures_bgw_sbe_v7_0.quote_ack_status.parse = TvbRange.le_uint

-- Display: Quote Ack Status
ice_icefutures_bgw_sbe_v7_0.quote_ack_status.labels = {
  [0] = "Quote Ack Status: Accepted (0)",
  [4] = "Quote Ack Status: Cancelled All (4)",
  [5] = "Quote Ack Status: Rejected (5)",
  [200] = "Quote Ack Status: Partially Cancelled (200)",
  [300] = "Quote Ack Status: Unreasonable Quotes (300)",
}

ice_icefutures_bgw_sbe_v7_0.quote_ack_status.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.quote_ack_status.labels[value] or "Quote Ack Status: Unknown("..value..")"
end

-- Dissect: Quote Ack Status
ice_icefutures_bgw_sbe_v7_0.quote_ack_status.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_ack_status.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_ack_status.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_ack_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_ack_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Cancel Type

ice_icefutures_bgw_sbe_v7_0.quote_cancel_type = {}

-- Size: Quote Cancel Type
ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.size = 1

-- Parse: Quote Cancel Type
ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.parse = TvbRange.uint

-- Display: Quote Cancel Type
ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.labels = {
  [3] = "Quote Cancel Type: Cancel By Underlying Market (3)",
  [4] = "Quote Cancel Type: Cancel All (4)",
  [5] = "Quote Cancel Type: Cancel By Product Id (5)",
}

ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.labels[value] or "Quote Cancel Type: Unknown("..value..")"
end

-- Dissect: Quote Cancel Type
ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Entry Exchange Code

ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code = {}

-- Size: Quote Entry Exchange Code
ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.size = 4

-- Parse: Quote Entry Exchange Code
ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.parse = TvbRange.le_int

-- Display: Quote Entry Exchange Code
ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Quote Entry Exchange Code: No Value"
  end

  return "Quote Entry Exchange Code: "..value
end

-- Dissect: Quote Entry Exchange Code
ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_exchange_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Entry Id

ice_icefutures_bgw_sbe_v7_0.quote_entry_id = {}

-- Size: Quote Entry Id
ice_icefutures_bgw_sbe_v7_0.quote_entry_id.size = 4

-- Parse: Quote Entry Id
ice_icefutures_bgw_sbe_v7_0.quote_entry_id.parse = TvbRange.le_int

-- Display: Quote Entry Id
ice_icefutures_bgw_sbe_v7_0.quote_entry_id.display = function(value)
  return "Quote Entry Id: "..value
end

-- Dissect: Quote Entry Id
ice_icefutures_bgw_sbe_v7_0.quote_entry_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_entry_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_entry_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_entry_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Entry Reject Reason

ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason = {}

-- Size: Quote Entry Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.size = 1

-- Parse: Quote Entry Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.parse = TvbRange.uint

-- Display: Quote Entry Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.display = function(value)
  if value == 99 then
    return "Quote Entry Reject Reason: Other (99)"
  end
  if value == 102 then
    return "Quote Entry Reject Reason: Risk Protection Active (102)"
  end
  if value == 113 then
    return "Quote Entry Reject Reason: Risk Protection Active For Sell Side (113)"
  end
  if value == 255 then
    return "Quote Entry Reject Reason: No Value"
  end

  return "Quote Entry Reject Reason: Unknown("..value..")"
end

-- Dissect: Quote Entry Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Entry Reject Reason Text

ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text = {}

-- Size: Quote Entry Reject Reason Text
ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text.size = 100

-- Display: Quote Entry Reject Reason Text
ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Entry Reject Reason Text: No Value"
  end

  return "Quote Entry Reject Reason Text: "..value
end

-- Dissect: Quote Entry Reject Reason Text
ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Entry Reject Reason Text: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_entry_reject_reason_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Id

ice_icefutures_bgw_sbe_v7_0.quote_id = {}

-- Size: Quote Id
ice_icefutures_bgw_sbe_v7_0.quote_id.size = 8

-- Parse: Quote Id
ice_icefutures_bgw_sbe_v7_0.quote_id.parse = TvbRange.le_int64

-- Display: Quote Id
ice_icefutures_bgw_sbe_v7_0.quote_id.display = function(value)
  return "Quote Id: "..value
end

-- Dissect: Quote Id
ice_icefutures_bgw_sbe_v7_0.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Reject Reason

ice_icefutures_bgw_sbe_v7_0.quote_reject_reason = {}

-- Size: Quote Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.size = 1

-- Parse: Quote Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.parse = TvbRange.uint

-- Display: Quote Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.display = function(value)
  if value == 0 then
    return "Quote Reject Reason: Accepted (0)"
  end
  if value == 99 then
    return "Quote Reject Reason: Other (99)"
  end
  if value == 100 then
    return "Quote Reject Reason: Validation Failure (100)"
  end
  if value == 101 then
    return "Quote Reject Reason: Invalid User Id (101)"
  end
  if value == 102 then
    return "Quote Reject Reason: Risk Protection Active (102)"
  end
  if value == 104 then
    return "Quote Reject Reason: No Clearing Account For Trader (104)"
  end
  if value == 105 then
    return "Quote Reject Reason: No Mass Quote Sets (105)"
  end
  if value == 106 then
    return "Quote Reject Reason: First Set Mass Quote Is Empty (106)"
  end
  if value == 107 then
    return "Quote Reject Reason: Invalid Clearing Account Status (107)"
  end
  if value == 108 then
    return "Quote Reject Reason: Invalid Clearing Limits (108)"
  end
  if value == 109 then
    return "Quote Reject Reason: Invalid Market Id (109)"
  end
  if value == 110 then
    return "Quote Reject Reason: Exceeds Allowed Mass Quote Sets (110)"
  end
  if value == 111 then
    return "Quote Reject Reason: Exceeds Allowed Mass Quotes (111)"
  end
  if value == 112 then
    return "Quote Reject Reason: Invalid Mass Quote Id (112)"
  end
  if value == 255 then
    return "Quote Reject Reason: No Value"
  end

  return "Quote Reject Reason: Unknown("..value..")"
end

-- Dissect: Quote Reject Reason
ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Set Id

ice_icefutures_bgw_sbe_v7_0.quote_set_id = {}

-- Size: Quote Set Id
ice_icefutures_bgw_sbe_v7_0.quote_set_id.size = 4

-- Parse: Quote Set Id
ice_icefutures_bgw_sbe_v7_0.quote_set_id.parse = TvbRange.le_int

-- Display: Quote Set Id
ice_icefutures_bgw_sbe_v7_0.quote_set_id.display = function(value)
  return "Quote Set Id: "..value
end

-- Dissect: Quote Set Id
ice_icefutures_bgw_sbe_v7_0.quote_set_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.quote_set_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.quote_set_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.quote_set_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_set_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Raw Data

ice_icefutures_bgw_sbe_v7_0.raw_data = {}

-- Size: Raw Data
ice_icefutures_bgw_sbe_v7_0.raw_data.size = 50

-- Display: Raw Data
ice_icefutures_bgw_sbe_v7_0.raw_data.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Raw Data: No Value"
  end

  return "Raw Data: "..value
end

-- Dissect: Raw Data
ice_icefutures_bgw_sbe_v7_0.raw_data.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.raw_data.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.raw_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.raw_data, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Sequence Id

ice_icefutures_bgw_sbe_v7_0.ref_sequence_id = {}

-- Size: Ref Sequence Id
ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.size = 4

-- Parse: Ref Sequence Id
ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.parse = TvbRange.le_uint

-- Display: Ref Sequence Id
ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.display = function(value)
  return "Ref Sequence Id: "..value
end

-- Dissect: Ref Sequence Id
ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ref_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Sprd Product Id

ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id = {}

-- Size: Ref Sprd Product Id
ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.size = 4

-- Parse: Ref Sprd Product Id
ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.parse = TvbRange.le_int

-- Display: Ref Sprd Product Id
ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Ref Sprd Product Id: No Value"
  end

  return "Ref Sprd Product Id: "..value
end

-- Dissect: Ref Sprd Product Id
ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ref_sprd_product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason

ice_icefutures_bgw_sbe_v7_0.reject_reason = {}

-- Size: Reject Reason
ice_icefutures_bgw_sbe_v7_0.reject_reason.size = 1

-- Parse: Reject Reason
ice_icefutures_bgw_sbe_v7_0.reject_reason.parse = TvbRange.uint

-- Display: Reject Reason
ice_icefutures_bgw_sbe_v7_0.reject_reason.display = function(value)
  if value == 0 then
    return "Reject Reason: Too Late To Cancel (0)"
  end
  if value == 1 then
    return "Reject Reason: Unknown Symbol (1)"
  end
  if value == 2 then
    return "Reject Reason: Exchange Closed (2)"
  end
  if value == 3 then
    return "Reject Reason: Order Exceeds Limit (3)"
  end
  if value == 4 then
    return "Reject Reason: Unable To Process Request (4)"
  end
  if value == 5 then
    return "Reject Reason: Unknown Order (5)"
  end
  if value == 6 then
    return "Reject Reason: Duplicate Order (6)"
  end
  if value == 7 then
    return "Reject Reason: Missing Permissions (7)"
  end
  if value == 9 then
    return "Reject Reason: User Defined (9)"
  end
  if value == 10 then
    return "Reject Reason: Cancel Or Replace Pending (10)"
  end
  if value == 11 then
    return "Reject Reason: Unsupported (11)"
  end
  if value == 12 then
    return "Reject Reason: Risk Protection Active (12)"
  end
  if value == 255 then
    return "Reject Reason: No Value"
  end

  return "Reject Reason: Unknown("..value..")"
end

-- Dissect: Reject Reason
ice_icefutures_bgw_sbe_v7_0.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.reject_reason.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.reject_reason.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Response To

ice_icefutures_bgw_sbe_v7_0.reject_response_to = {}

-- Size: Reject Response To
ice_icefutures_bgw_sbe_v7_0.reject_response_to.size = 1

-- Parse: Reject Response To
ice_icefutures_bgw_sbe_v7_0.reject_response_to.parse = TvbRange.uint

-- Display: Reject Response To
ice_icefutures_bgw_sbe_v7_0.reject_response_to.labels = {
  [1] = "Reject Response To: Cancel (1)",
  [2] = "Reject Response To: Cancel Replace (2)",
  [3] = "Reject Response To: New Order (3)",
}

ice_icefutures_bgw_sbe_v7_0.reject_response_to.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.reject_response_to.labels[value] or "Reject Response To: Unknown("..value..")"
end

-- Dissect: Reject Response To
ice_icefutures_bgw_sbe_v7_0.reject_response_to.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.reject_response_to.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.reject_response_to.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.reject_response_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.reject_response_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfc Status

ice_icefutures_bgw_sbe_v7_0.rfc_status = {}

-- Size: Rfc Status
ice_icefutures_bgw_sbe_v7_0.rfc_status.size = 1

-- Parse: Rfc Status
ice_icefutures_bgw_sbe_v7_0.rfc_status.parse = TvbRange.uint

-- Display: Rfc Status
ice_icefutures_bgw_sbe_v7_0.rfc_status.labels = {
  [0] = "Rfc Status: None (0)",
  [1] = "Rfc Status: Success (1)",
  [2] = "Rfc Status: Partial Success Bid Failure (2)",
  [3] = "Rfc Status: Partial Success Offer Failure (3)",
  [4] = "Rfc Status: Failure (4)",
}

ice_icefutures_bgw_sbe_v7_0.rfc_status.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.rfc_status.labels[value] or "Rfc Status: Unknown("..value..")"
end

-- Dissect: Rfc Status
ice_icefutures_bgw_sbe_v7_0.rfc_status.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.rfc_status.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.rfc_status.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.rfc_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.rfc_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfq Futures Allowed

ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed = {}

-- Size: Rfq Futures Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.size = 1

-- Parse: Rfq Futures Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.parse = TvbRange.uint

-- Display: Rfq Futures Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.display = function(value)
  if value == 0 then
    return "Rfq Futures Allowed: False (0)"
  end
  if value == 1 then
    return "Rfq Futures Allowed: True (1)"
  end
  if value == 255 then
    return "Rfq Futures Allowed: No Value"
  end

  return "Rfq Futures Allowed: Unknown("..value..")"
end

-- Dissect: Rfq Futures Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_futures_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfq Options Allowed

ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed = {}

-- Size: Rfq Options Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.size = 1

-- Parse: Rfq Options Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.parse = TvbRange.uint

-- Display: Rfq Options Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.display = function(value)
  if value == 0 then
    return "Rfq Options Allowed: False (0)"
  end
  if value == 1 then
    return "Rfq Options Allowed: True (1)"
  end
  if value == 255 then
    return "Rfq Options Allowed: No Value"
  end

  return "Rfq Options Allowed: Unknown("..value..")"
end

-- Dissect: Rfq Options Allowed
ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_options_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfq Req Id

ice_icefutures_bgw_sbe_v7_0.rfq_req_id = {}

-- Size: Rfq Req Id
ice_icefutures_bgw_sbe_v7_0.rfq_req_id.size = 8

-- Parse: Rfq Req Id
ice_icefutures_bgw_sbe_v7_0.rfq_req_id.parse = TvbRange.le_int64

-- Display: Rfq Req Id
ice_icefutures_bgw_sbe_v7_0.rfq_req_id.display = function(value)
  return "Rfq Req Id: "..value
end

-- Dissect: Rfq Req Id
ice_icefutures_bgw_sbe_v7_0.rfq_req_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.rfq_req_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.rfq_req_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.rfq_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfq System Id

ice_icefutures_bgw_sbe_v7_0.rfq_system_id = {}

-- Size: Rfq System Id
ice_icefutures_bgw_sbe_v7_0.rfq_system_id.size = 8

-- Parse: Rfq System Id
ice_icefutures_bgw_sbe_v7_0.rfq_system_id.parse = TvbRange.le_int64

-- Display: Rfq System Id
ice_icefutures_bgw_sbe_v7_0.rfq_system_id.display = function(value)
  return "Rfq System Id: "..value
end

-- Dissect: Rfq System Id
ice_icefutures_bgw_sbe_v7_0.rfq_system_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.rfq_system_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.rfq_system_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.rfq_system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.rfq_system_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Protection Reset

ice_icefutures_bgw_sbe_v7_0.risk_protection_reset = {}

-- Size: Risk Protection Reset
ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.size = 1

-- Parse: Risk Protection Reset
ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.parse = TvbRange.uint

-- Display: Risk Protection Reset
ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.display = function(value)
  if value == 0 then
    return "Risk Protection Reset: False (0)"
  end
  if value == 1 then
    return "Risk Protection Reset: True (1)"
  end
  if value == 255 then
    return "Risk Protection Reset: No Value"
  end

  return "Risk Protection Reset: Unknown("..value..")"
end

-- Dissect: Risk Protection Reset
ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.risk_protection_reset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id

ice_icefutures_bgw_sbe_v7_0.schema_id = {}

-- Size: Schema Id
ice_icefutures_bgw_sbe_v7_0.schema_id.size = 2

-- Parse: Schema Id
ice_icefutures_bgw_sbe_v7_0.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
ice_icefutures_bgw_sbe_v7_0.schema_id.display = function(value)
  if value == 7 then
    return "Schema Id: Com Ice Bgw Api Message (7)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
ice_icefutures_bgw_sbe_v7_0.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.schema_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.schema_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Screen Last Trade Date

ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date = {}

-- Size: Screen Last Trade Date
ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.size = 2

-- Parse: Screen Last Trade Date
ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.parse = TvbRange.le_uint

-- Display: Screen Last Trade Date
ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Screen Last Trade Date: No Value"
  end

  return string.format("Screen Last Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Screen Last Trade Date
ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.screen_last_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Screen Tick Value

ice_icefutures_bgw_sbe_v7_0.screen_tick_value = {}

-- Size: Screen Tick Value
ice_icefutures_bgw_sbe_v7_0.screen_tick_value.size = 8

-- Parse: Screen Tick Value
ice_icefutures_bgw_sbe_v7_0.screen_tick_value.parse = TvbRange.le_int64

-- Display: Screen Tick Value
ice_icefutures_bgw_sbe_v7_0.screen_tick_value.display = function(value)
  return "Screen Tick Value: "..value
end

-- Translate: Screen Tick Value
ice_icefutures_bgw_sbe_v7_0.screen_tick_value.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Screen Tick Value
ice_icefutures_bgw_sbe_v7_0.screen_tick_value.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.screen_tick_value.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.screen_tick_value.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.screen_tick_value.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.screen_tick_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.screen_tick_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Exec Id

ice_icefutures_bgw_sbe_v7_0.secondary_exec_id = {}

-- Size: Secondary Exec Id
ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.size = 8

-- Parse: Secondary Exec Id
ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.parse = TvbRange.le_int64

-- Display: Secondary Exec Id
ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Secondary Exec Id: No Value"
  end

  return "Secondary Exec Id: "..value
end

-- Dissect: Secondary Exec Id
ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.secondary_exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id: ISIN of equity related market if securityAltIDSource is 4 or as required by
-- MiFID if securityAltIDSource is U4

ice_icefutures_bgw_sbe_v7_0.security_alt_id = {}

-- Size: Security Alt Id
ice_icefutures_bgw_sbe_v7_0.security_alt_id.size = 30

-- Display: Security Alt Id
ice_icefutures_bgw_sbe_v7_0.security_alt_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Alt Id: No Value"
  end

  return "Security Alt Id: "..value
end

-- Dissect: Security Alt Id
ice_icefutures_bgw_sbe_v7_0.security_alt_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_alt_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.security_alt_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Alt Id: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_alt_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Alt Id Source

ice_icefutures_bgw_sbe_v7_0.security_alt_id_source = {}

-- Size: Security Alt Id Source
ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.size = 3

-- Display: Security Alt Id Source
ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Alt Id Source: No Value"
  end

  return "Security Alt Id Source: "..value
end

-- Dissect: Security Alt Id Source
ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Alt Id Source: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_alt_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Desc Data

ice_icefutures_bgw_sbe_v7_0.security_desc_data = {}

-- Display: Security Desc Data
ice_icefutures_bgw_sbe_v7_0.security_desc_data.display = function(value)
  return "Security Desc Data: "..value
end

-- Dissect runtime sized field: Security Desc Data
ice_icefutures_bgw_sbe_v7_0.security_desc_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.security_desc_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_desc_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Security Desc Length

ice_icefutures_bgw_sbe_v7_0.security_desc_length = {}

-- Size: Security Desc Length
ice_icefutures_bgw_sbe_v7_0.security_desc_length.size = 2

-- Parse: Security Desc Length
ice_icefutures_bgw_sbe_v7_0.security_desc_length.parse = TvbRange.le_uint

-- Display: Security Desc Length
ice_icefutures_bgw_sbe_v7_0.security_desc_length.display = function(value)
  return "Security Desc Length: "..value
end

-- Dissect: Security Desc Length
ice_icefutures_bgw_sbe_v7_0.security_desc_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_desc_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_desc_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_desc_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_desc_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange Data

ice_icefutures_bgw_sbe_v7_0.security_exchange_data = {}

-- Display: Security Exchange Data
ice_icefutures_bgw_sbe_v7_0.security_exchange_data.display = function(value)
  return "Security Exchange Data: "..value
end

-- Dissect runtime sized field: Security Exchange Data
ice_icefutures_bgw_sbe_v7_0.security_exchange_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.security_exchange_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_exchange_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Security Exchange Length

ice_icefutures_bgw_sbe_v7_0.security_exchange_length = {}

-- Size: Security Exchange Length
ice_icefutures_bgw_sbe_v7_0.security_exchange_length.size = 2

-- Parse: Security Exchange Length
ice_icefutures_bgw_sbe_v7_0.security_exchange_length.parse = TvbRange.le_uint

-- Display: Security Exchange Length
ice_icefutures_bgw_sbe_v7_0.security_exchange_length.display = function(value)
  return "Security Exchange Length: "..value
end

-- Dissect: Security Exchange Length
ice_icefutures_bgw_sbe_v7_0.security_exchange_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_exchange_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_exchange_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_exchange_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_exchange_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id Data

ice_icefutures_bgw_sbe_v7_0.security_id_data = {}

-- Display: Security Id Data
ice_icefutures_bgw_sbe_v7_0.security_id_data.display = function(value)
  return "Security Id Data: "..value
end

-- Dissect runtime sized field: Security Id Data
ice_icefutures_bgw_sbe_v7_0.security_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.security_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Security Id Length

ice_icefutures_bgw_sbe_v7_0.security_id_length = {}

-- Size: Security Id Length
ice_icefutures_bgw_sbe_v7_0.security_id_length.size = 2

-- Parse: Security Id Length
ice_icefutures_bgw_sbe_v7_0.security_id_length.parse = TvbRange.le_uint

-- Display: Security Id Length
ice_icefutures_bgw_sbe_v7_0.security_id_length.display = function(value)
  return "Security Id Length: "..value
end

-- Dissect: Security Id Length
ice_icefutures_bgw_sbe_v7_0.security_id_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_id_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_id_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Req Id

ice_icefutures_bgw_sbe_v7_0.security_req_id = {}

-- Size: Security Req Id
ice_icefutures_bgw_sbe_v7_0.security_req_id.size = 4

-- Parse: Security Req Id
ice_icefutures_bgw_sbe_v7_0.security_req_id.parse = TvbRange.le_int

-- Display: Security Req Id
ice_icefutures_bgw_sbe_v7_0.security_req_id.display = function(value)
  return "Security Req Id: "..value
end

-- Dissect: Security Req Id
ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_req_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_req_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Request Type

ice_icefutures_bgw_sbe_v7_0.security_request_type = {}

-- Size: Security Request Type
ice_icefutures_bgw_sbe_v7_0.security_request_type.size = 1

-- Parse: Security Request Type
ice_icefutures_bgw_sbe_v7_0.security_request_type.parse = TvbRange.uint

-- Display: Security Request Type
ice_icefutures_bgw_sbe_v7_0.security_request_type.labels = {
  [1] = "Security Request Type: Create Strategy (1)",
  [3] = "Security Request Type: Request Listof Futures (3)",
  [100] = "Security Request Type: Request Listof Options (100)",
  [101] = "Security Request Type: Request Listof Strategies (101)",
  [102] = "Security Request Type: Create Flex Option (102)",
  [103] = "Security Request Type: Create Flex Expiry (103)",
  [104] = "Security Request Type: Request List Of Products (104)",
}

ice_icefutures_bgw_sbe_v7_0.security_request_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.security_request_type.labels[value] or "Security Request Type: Unknown("..value..")"
end

-- Dissect: Security Request Type
ice_icefutures_bgw_sbe_v7_0.security_request_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_request_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_request_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Response Id

ice_icefutures_bgw_sbe_v7_0.security_response_id = {}

-- Size: Security Response Id
ice_icefutures_bgw_sbe_v7_0.security_response_id.size = 4

-- Parse: Security Response Id
ice_icefutures_bgw_sbe_v7_0.security_response_id.parse = TvbRange.le_int

-- Display: Security Response Id
ice_icefutures_bgw_sbe_v7_0.security_response_id.display = function(value)
  return "Security Response Id: "..value
end

-- Dissect: Security Response Id
ice_icefutures_bgw_sbe_v7_0.security_response_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_response_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_response_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_response_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_response_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Response Type

ice_icefutures_bgw_sbe_v7_0.security_response_type = {}

-- Size: Security Response Type
ice_icefutures_bgw_sbe_v7_0.security_response_type.size = 1

-- Parse: Security Response Type
ice_icefutures_bgw_sbe_v7_0.security_response_type.parse = TvbRange.uint

-- Display: Security Response Type
ice_icefutures_bgw_sbe_v7_0.security_response_type.labels = {
  [1] = "Security Response Type: Accepted Security As Defined (1)",
  [4] = "Security Response Type: Accepted Security Per Request (4)",
  [5] = "Security Response Type: Rejected Security Per Request (5)",
  [10] = "Security Response Type: Security Already Defined (10)",
}

ice_icefutures_bgw_sbe_v7_0.security_response_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.security_response_type.labels[value] or "Security Response Type: Unknown("..value..")"
end

-- Dissect: Security Response Type
ice_icefutures_bgw_sbe_v7_0.security_response_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_response_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_response_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_response_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_response_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Sub Type

ice_icefutures_bgw_sbe_v7_0.security_sub_type = {}

-- Size: Security Sub Type
ice_icefutures_bgw_sbe_v7_0.security_sub_type.size = 2

-- Parse: Security Sub Type
ice_icefutures_bgw_sbe_v7_0.security_sub_type.parse = TvbRange.le_int

-- Display: Security Sub Type
ice_icefutures_bgw_sbe_v7_0.security_sub_type.display = function(value)
  return "Security Sub Type: "..value
end

-- Dissect: Security Sub Type
ice_icefutures_bgw_sbe_v7_0.security_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_sub_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_sub_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Sub Type Optional: securitySubType

ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional = {}

-- Size: Security Sub Type Optional
ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.size = 2

-- Parse: Security Sub Type Optional
ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.parse = TvbRange.le_int

-- Display: Security Sub Type Optional
ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.display = function(value)
  -- Check if field has value
  if value == -32768 then
    return "Security Sub Type Optional: No Value"
  end

  return "Security Sub Type Optional: "..value
end

-- Dissect: Security Sub Type Optional
ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_sub_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status

ice_icefutures_bgw_sbe_v7_0.security_trading_status = {}

-- Size: Security Trading Status
ice_icefutures_bgw_sbe_v7_0.security_trading_status.size = 1

-- Parse: Security Trading Status
ice_icefutures_bgw_sbe_v7_0.security_trading_status.parse = TvbRange.uint

-- Display: Security Trading Status
ice_icefutures_bgw_sbe_v7_0.security_trading_status.labels = {
  [2] = "Security Trading Status: Trading Halt Suspended (2)",
  [4] = "Security Trading Status: No Open No Resume Pre Close (4)",
  [17] = "Security Trading Status: Ready To Trade Open (17)",
  [18] = "Security Trading Status: Not Available For Trading Close (18)",
  [19] = "Security Trading Status: Not Traded (19)",
  [20] = "Security Trading Status: Unknown Or Invalid Expired (20)",
  [21] = "Security Trading Status: Pre Open (21)",
  [100] = "Security Trading Status: Trading As Strategy Leg Only Open (100)",
}

ice_icefutures_bgw_sbe_v7_0.security_trading_status.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.security_trading_status.labels[value] or "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
ice_icefutures_bgw_sbe_v7_0.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_trading_status.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_trading_status.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

ice_icefutures_bgw_sbe_v7_0.security_type = {}

-- Size: Security Type
ice_icefutures_bgw_sbe_v7_0.security_type.size = 1

-- Parse: Security Type
ice_icefutures_bgw_sbe_v7_0.security_type.parse = TvbRange.uint

-- Display: Security Type
ice_icefutures_bgw_sbe_v7_0.security_type.labels = {
  [1] = "Security Type: Fut (1)",
  [2] = "Security Type: Opt (2)",
  [3] = "Security Type: Common Stock (3)",
  [4] = "Security Type: Mleg (4)",
}

ice_icefutures_bgw_sbe_v7_0.security_type.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
ice_icefutures_bgw_sbe_v7_0.security_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type Optional: securityType

ice_icefutures_bgw_sbe_v7_0.security_type_optional = {}

-- Size: Security Type Optional
ice_icefutures_bgw_sbe_v7_0.security_type_optional.size = 1

-- Parse: Security Type Optional
ice_icefutures_bgw_sbe_v7_0.security_type_optional.parse = TvbRange.uint

-- Display: Security Type Optional
ice_icefutures_bgw_sbe_v7_0.security_type_optional.display = function(value)
  if value == 1 then
    return "Security Type Optional: Fut (1)"
  end
  if value == 2 then
    return "Security Type Optional: Opt (2)"
  end
  if value == 3 then
    return "Security Type Optional: Common Stock (3)"
  end
  if value == 4 then
    return "Security Type Optional: Mleg (4)"
  end
  if value == 255 then
    return "Security Type Optional: No Value"
  end

  return "Security Type Optional: Unknown("..value..")"
end

-- Dissect: Security Type Optional
ice_icefutures_bgw_sbe_v7_0.security_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.security_type_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.security_type_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.security_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Block Allowed

ice_icefutures_bgw_sbe_v7_0.self_block_allowed = {}

-- Size: Self Block Allowed
ice_icefutures_bgw_sbe_v7_0.self_block_allowed.size = 1

-- Parse: Self Block Allowed
ice_icefutures_bgw_sbe_v7_0.self_block_allowed.parse = TvbRange.uint

-- Display: Self Block Allowed
ice_icefutures_bgw_sbe_v7_0.self_block_allowed.display = function(value)
  if value == 0 then
    return "Self Block Allowed: False (0)"
  end
  if value == 1 then
    return "Self Block Allowed: True (1)"
  end
  if value == 255 then
    return "Self Block Allowed: No Value"
  end

  return "Self Block Allowed: Unknown("..value..")"
end

-- Dissect: Self Block Allowed
ice_icefutures_bgw_sbe_v7_0.self_block_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.self_block_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.self_block_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.self_block_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.self_block_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention Id

ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id = {}

-- Size: Self Match Prevention Id
ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.size = 8

-- Parse: Self Match Prevention Id
ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.parse = TvbRange.le_int64

-- Display: Self Match Prevention Id
ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Self Match Prevention Id: No Value"
  end

  return "Self Match Prevention Id: "..value
end

-- Dissect: Self Match Prevention Id
ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.self_match_prevention_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention Instruction

ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction = {}

-- Size: Self Match Prevention Instruction
ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.size = 1

-- Display: Self Match Prevention Instruction
ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Self Match Prevention Instruction: No Value"
  end

  if value == "R" then
    return "Self Match Prevention Instruction: Cancel Resting Order (R)"
  end
  if value == "T" then
    return "Self Match Prevention Instruction: Cancel Taking Order (T)"
  end
  if value == "B" then
    return "Self Match Prevention Instruction: Cancel Both Orders (B)"
  end
  if value == 0 then
    return "Self Match Prevention Instruction: No Value"
  end

  return "Self Match Prevention Instruction: Unknown("..value..")"
end

-- Dissect: Self Match Prevention Instruction
ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Self Match Prevention Instruction: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.self_match_prevention_instruction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time: UTC timestamp of when the message was sent, nanoseconds since Unix epoch (January 1st,
-- 1970, 00:00:00 GMT)

ice_icefutures_bgw_sbe_v7_0.send_time = {}

-- Size: Send Time
ice_icefutures_bgw_sbe_v7_0.send_time.size = 8

-- Parse: Send Time
ice_icefutures_bgw_sbe_v7_0.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
ice_icefutures_bgw_sbe_v7_0.send_time.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.send_time.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.send_time
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Id: Outbound sequence number assigned per Bgw session, reset to 1 at the start of each
-- trading session

ice_icefutures_bgw_sbe_v7_0.sequence_id = {}

-- Size: Sequence Id
ice_icefutures_bgw_sbe_v7_0.sequence_id.size = 4

-- Parse: Sequence Id
ice_icefutures_bgw_sbe_v7_0.sequence_id.parse = TvbRange.le_uint

-- Display: Sequence Id
ice_icefutures_bgw_sbe_v7_0.sequence_id.display = function(value)
  return "Sequence Id: "..value
end

-- Dissect: Sequence Id
ice_icefutures_bgw_sbe_v7_0.sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.sequence_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.sequence_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Method

ice_icefutures_bgw_sbe_v7_0.settl_method = {}

-- Size: Settl Method
ice_icefutures_bgw_sbe_v7_0.settl_method.size = 1

-- Display: Settl Method
ice_icefutures_bgw_sbe_v7_0.settl_method.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Settl Method: No Value"
  end

  if value == "C" then
    return "Settl Method: Cash Financial (C)"
  end
  if value == "P" then
    return "Settl Method: Physical (P)"
  end

  return "Settl Method: Unknown("..value..")"
end

-- Dissect: Settl Method
ice_icefutures_bgw_sbe_v7_0.settl_method.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.settl_method.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ice_icefutures_bgw_sbe_v7_0.settl_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.settl_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Severity Level

ice_icefutures_bgw_sbe_v7_0.severity_level = {}

-- Size: Severity Level
ice_icefutures_bgw_sbe_v7_0.severity_level.size = 1

-- Parse: Severity Level
ice_icefutures_bgw_sbe_v7_0.severity_level.parse = TvbRange.uint

-- Display: Severity Level
ice_icefutures_bgw_sbe_v7_0.severity_level.display = function(value)
  if value == 1 then
    return "Severity Level: Info (1)"
  end
  if value == 2 then
    return "Severity Level: Warning (2)"
  end
  if value == 3 then
    return "Severity Level: Error (3)"
  end
  if value == 4 then
    return "Severity Level: Fatal (4)"
  end
  if value == 255 then
    return "Severity Level: No Value"
  end

  return "Severity Level: Unknown("..value..")"
end

-- Dissect: Severity Level
ice_icefutures_bgw_sbe_v7_0.severity_level.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.severity_level.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.severity_level.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.severity_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.severity_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

ice_icefutures_bgw_sbe_v7_0.side = {}

-- Size: Side
ice_icefutures_bgw_sbe_v7_0.side.size = 1

-- Parse: Side
ice_icefutures_bgw_sbe_v7_0.side.parse = TvbRange.uint

-- Display: Side
ice_icefutures_bgw_sbe_v7_0.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

ice_icefutures_bgw_sbe_v7_0.side.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
ice_icefutures_bgw_sbe_v7_0.side.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.side.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.side.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Optional: side

ice_icefutures_bgw_sbe_v7_0.side_optional = {}

-- Size: Side Optional
ice_icefutures_bgw_sbe_v7_0.side_optional.size = 1

-- Parse: Side Optional
ice_icefutures_bgw_sbe_v7_0.side_optional.parse = TvbRange.uint

-- Display: Side Optional
ice_icefutures_bgw_sbe_v7_0.side_optional.display = function(value)
  if value == 1 then
    return "Side Optional: Buy (1)"
  end
  if value == 2 then
    return "Side Optional: Sell (2)"
  end
  if value == 255 then
    return "Side Optional: No Value"
  end

  return "Side Optional: Unknown("..value..")"
end

-- Dissect: Side Optional
ice_icefutures_bgw_sbe_v7_0.side_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.side_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.side_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.side_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.side_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Date

ice_icefutures_bgw_sbe_v7_0.start_date = {}

-- Size: Start Date
ice_icefutures_bgw_sbe_v7_0.start_date.size = 2

-- Parse: Start Date
ice_icefutures_bgw_sbe_v7_0.start_date.parse = TvbRange.le_uint

-- Display: Start Date
ice_icefutures_bgw_sbe_v7_0.start_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Start Date: No Value"
  end

  return string.format("Start Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Start Date
ice_icefutures_bgw_sbe_v7_0.start_date.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.start_date.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.start_date.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.start_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status

ice_icefutures_bgw_sbe_v7_0.status = {}

-- Size: Status
ice_icefutures_bgw_sbe_v7_0.status.size = 1

-- Parse: Status
ice_icefutures_bgw_sbe_v7_0.status.parse = TvbRange.uint

-- Display: Status
ice_icefutures_bgw_sbe_v7_0.status.labels = {
  [0] = "Status: Success (0)",
  [1] = "Status: Partial Success (1)",
  [2] = "Status: Failure (2)",
}

ice_icefutures_bgw_sbe_v7_0.status.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
ice_icefutures_bgw_sbe_v7_0.status.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.status.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.status.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stop Px

ice_icefutures_bgw_sbe_v7_0.stop_px = {}

-- Size: Stop Px
ice_icefutures_bgw_sbe_v7_0.stop_px.size = 8

-- Parse: Stop Px
ice_icefutures_bgw_sbe_v7_0.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
ice_icefutures_bgw_sbe_v7_0.stop_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Stop Px: No Value"
  end

  return "Stop Px: "..value
end

-- Translate: Stop Px
ice_icefutures_bgw_sbe_v7_0.stop_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Stop Px
ice_icefutures_bgw_sbe_v7_0.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.stop_px.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.stop_px.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.stop_px.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.stop_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.stop_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stops Allowed

ice_icefutures_bgw_sbe_v7_0.stops_allowed = {}

-- Size: Stops Allowed
ice_icefutures_bgw_sbe_v7_0.stops_allowed.size = 1

-- Parse: Stops Allowed
ice_icefutures_bgw_sbe_v7_0.stops_allowed.parse = TvbRange.uint

-- Display: Stops Allowed
ice_icefutures_bgw_sbe_v7_0.stops_allowed.display = function(value)
  if value == 0 then
    return "Stops Allowed: False (0)"
  end
  if value == 1 then
    return "Stops Allowed: True (1)"
  end
  if value == 255 then
    return "Stops Allowed: No Value"
  end

  return "Stops Allowed: Unknown("..value..")"
end

-- Dissect: Stops Allowed
ice_icefutures_bgw_sbe_v7_0.stops_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.stops_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.stops_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.stops_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.stops_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Security Id Data

ice_icefutures_bgw_sbe_v7_0.strategy_security_id_data = {}

-- Display: Strategy Security Id Data
ice_icefutures_bgw_sbe_v7_0.strategy_security_id_data.display = function(value)
  return "Strategy Security Id Data: "..value
end

-- Dissect runtime sized field: Strategy Security Id Data
ice_icefutures_bgw_sbe_v7_0.strategy_security_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.strategy_security_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strategy_security_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Strategy Security Id Length

ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length = {}

-- Size: Strategy Security Id Length
ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.size = 2

-- Parse: Strategy Security Id Length
ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.parse = TvbRange.le_uint

-- Display: Strategy Security Id Length
ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.display = function(value)
  return "Strategy Security Id Length: "..value
end

-- Dissect: Strategy Security Id Length
ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strategy_security_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Exercise Style

ice_icefutures_bgw_sbe_v7_0.strike_exercise_style = {}

-- Size: Strike Exercise Style
ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.size = 1

-- Parse: Strike Exercise Style
ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.parse = TvbRange.uint

-- Display: Strike Exercise Style
ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.display = function(value)
  if value == 0 then
    return "Strike Exercise Style: European (0)"
  end
  if value == 1 then
    return "Strike Exercise Style: American (1)"
  end
  if value == 3 then
    return "Strike Exercise Style: Asian (3)"
  end
  if value == 255 then
    return "Strike Exercise Style: No Value"
  end

  return "Strike Exercise Style: Unknown("..value..")"
end

-- Dissect: Strike Exercise Style
ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strike_exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

ice_icefutures_bgw_sbe_v7_0.strike_price = {}

-- Size: Strike Price
ice_icefutures_bgw_sbe_v7_0.strike_price.size = 8

-- Parse: Strike Price
ice_icefutures_bgw_sbe_v7_0.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
ice_icefutures_bgw_sbe_v7_0.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
ice_icefutures_bgw_sbe_v7_0.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Strike Price
ice_icefutures_bgw_sbe_v7_0.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.strike_price.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.strike_price.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.strike_price.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strip Id

ice_icefutures_bgw_sbe_v7_0.strip_id = {}

-- Size: Strip Id
ice_icefutures_bgw_sbe_v7_0.strip_id.size = 4

-- Parse: Strip Id
ice_icefutures_bgw_sbe_v7_0.strip_id.parse = TvbRange.le_int

-- Display: Strip Id
ice_icefutures_bgw_sbe_v7_0.strip_id.display = function(value)
  return "Strip Id: "..value
end

-- Dissect: Strip Id
ice_icefutures_bgw_sbe_v7_0.strip_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.strip_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.strip_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.strip_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strip Name Data

ice_icefutures_bgw_sbe_v7_0.strip_name_data = {}

-- Display: Strip Name Data
ice_icefutures_bgw_sbe_v7_0.strip_name_data.display = function(value)
  return "Strip Name Data: "..value
end

-- Dissect runtime sized field: Strip Name Data
ice_icefutures_bgw_sbe_v7_0.strip_name_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.strip_name_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_name_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Strip Name Length

ice_icefutures_bgw_sbe_v7_0.strip_name_length = {}

-- Size: Strip Name Length
ice_icefutures_bgw_sbe_v7_0.strip_name_length.size = 2

-- Parse: Strip Name Length
ice_icefutures_bgw_sbe_v7_0.strip_name_length.parse = TvbRange.le_uint

-- Display: Strip Name Length
ice_icefutures_bgw_sbe_v7_0.strip_name_length.display = function(value)
  return "Strip Name Length: "..value
end

-- Dissect: Strip Name Length
ice_icefutures_bgw_sbe_v7_0.strip_name_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.strip_name_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.strip_name_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.strip_name_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_name_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strip Type

ice_icefutures_bgw_sbe_v7_0.strip_type = {}

-- Size: Strip Type
ice_icefutures_bgw_sbe_v7_0.strip_type.size = 2

-- Parse: Strip Type
ice_icefutures_bgw_sbe_v7_0.strip_type.parse = TvbRange.le_int

-- Display: Strip Type
ice_icefutures_bgw_sbe_v7_0.strip_type.display = function(value)
  return "Strip Type: "..value
end

-- Dissect: Strip Type
ice_icefutures_bgw_sbe_v7_0.strip_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.strip_type.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.strip_type.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.strip_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Success

ice_icefutures_bgw_sbe_v7_0.success = {}

-- Size: Success
ice_icefutures_bgw_sbe_v7_0.success.size = 1

-- Parse: Success
ice_icefutures_bgw_sbe_v7_0.success.parse = TvbRange.uint

-- Display: Success
ice_icefutures_bgw_sbe_v7_0.success.display = function(value)
  if value == 0 then
    return "Success: False (0)"
  end
  if value == 1 then
    return "Success: True (1)"
  end
  if value == 255 then
    return "Success: No Value"
  end

  return "Success: Unknown("..value..")"
end

-- Dissect: Success
ice_icefutures_bgw_sbe_v7_0.success.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.success.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.success.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.success.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.success, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Supported Schema Version

ice_icefutures_bgw_sbe_v7_0.supported_schema_version = {}

-- Size: Supported Schema Version
ice_icefutures_bgw_sbe_v7_0.supported_schema_version.size = 20

-- Display: Supported Schema Version
ice_icefutures_bgw_sbe_v7_0.supported_schema_version.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Supported Schema Version: No Value"
  end

  return "Supported Schema Version: "..value
end

-- Dissect: Supported Schema Version
ice_icefutures_bgw_sbe_v7_0.supported_schema_version.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.supported_schema_version.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.supported_schema_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.supported_schema_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

ice_icefutures_bgw_sbe_v7_0.symbol = {}

-- Size: Symbol
ice_icefutures_bgw_sbe_v7_0.symbol.size = 4

-- Parse: Symbol
ice_icefutures_bgw_sbe_v7_0.symbol.parse = TvbRange.le_int

-- Display: Symbol
ice_icefutures_bgw_sbe_v7_0.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
ice_icefutures_bgw_sbe_v7_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.symbol.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.symbol.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Optional: symbol

ice_icefutures_bgw_sbe_v7_0.symbol_optional = {}

-- Size: Symbol Optional
ice_icefutures_bgw_sbe_v7_0.symbol_optional.size = 4

-- Parse: Symbol Optional
ice_icefutures_bgw_sbe_v7_0.symbol_optional.parse = TvbRange.le_int

-- Display: Symbol Optional
ice_icefutures_bgw_sbe_v7_0.symbol_optional.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Symbol Optional: No Value"
  end

  return "Symbol Optional: "..value
end

-- Dissect: Symbol Optional
ice_icefutures_bgw_sbe_v7_0.symbol_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.symbol_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.symbol_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.symbol_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.symbol_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Id

ice_icefutures_bgw_sbe_v7_0.system_id = {}

-- Size: System Id
ice_icefutures_bgw_sbe_v7_0.system_id.size = 8

-- Parse: System Id
ice_icefutures_bgw_sbe_v7_0.system_id.parse = TvbRange.le_int64

-- Display: System Id
ice_icefutures_bgw_sbe_v7_0.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
ice_icefutures_bgw_sbe_v7_0.system_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.system_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.system_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.system_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Sequence Id

ice_icefutures_bgw_sbe_v7_0.system_sequence_id = {}

-- Size: System Sequence Id
ice_icefutures_bgw_sbe_v7_0.system_sequence_id.size = 4

-- Parse: System Sequence Id
ice_icefutures_bgw_sbe_v7_0.system_sequence_id.parse = TvbRange.le_int

-- Display: System Sequence Id
ice_icefutures_bgw_sbe_v7_0.system_sequence_id.display = function(value)
  return "System Sequence Id: "..value
end

-- Dissect: System Sequence Id
ice_icefutures_bgw_sbe_v7_0.system_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.system_sequence_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.system_sequence_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.system_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.system_sequence_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id

ice_icefutures_bgw_sbe_v7_0.template_id = {}

-- Size: Template Id
ice_icefutures_bgw_sbe_v7_0.template_id.size = 2

-- Parse: Template Id
ice_icefutures_bgw_sbe_v7_0.template_id.parse = TvbRange.le_uint

-- Display: Template Id
ice_icefutures_bgw_sbe_v7_0.template_id.labels = {
  [0] = "Template Id: Simple Open Framing Header Message (0)",
  [1] = "Template Id: Logon Request Message (1)",
  [101] = "Template Id: Logon Report Message (101)",
  [13] = "Template Id: Logout Request Message (13)",
  [113] = "Template Id: Logout Report Message (113)",
  [51] = "Template Id: Heart Beat Message (51)",
  [114] = "Template Id: Error Message (114)",
  [116] = "Template Id: News Message (116)",
  [112] = "Template Id: Security Definition Report Strategy Message (112)",
  [115] = "Template Id: Security Definition Report Message (115)",
  [155] = "Template Id: Security Definition Reject Message (155)",
  [15] = "Template Id: Security Definition Request Message (15)",
  [154] = "Template Id: Security Definition Report Product Message (154)",
  [2001] = "Template Id: Ip Request Message (2001)",
  [2002] = "Template Id: Ip Report Message (2002)",
  [2] = "Template Id: Trader Logon Request Message (2)",
  [102] = "Template Id: Trader Logon Report Message (102)",
  [3] = "Template Id: Trader Logout Request Message (3)",
  [103] = "Template Id: Trader Logout Report Message (103)",
  [4] = "Template Id: New Order Request Message (4)",
  [5] = "Template Id: Cancel Replace Request Message (5)",
  [6] = "Template Id: Cancel Request Message (6)",
  [7] = "Template Id: Quote Request Message (7)",
  [8] = "Template Id: New Order Cross Request Message (8)",
  [9] = "Template Id: Order Mass Cancel Request Message (9)",
  [10] = "Template Id: Mass Quote Request Message (10)",
  [11] = "Template Id: Quote Cancel Request Message (11)",
  [12] = "Template Id: Security Definition Request Create Strategy Message (12)",
  [14] = "Template Id: Security Definition Request Create Flex Message (14)",
  [104] = "Template Id: Execution Report New Message (104)",
  [105] = "Template Id: Execution Report Modify Message (105)",
  [106] = "Template Id: Execution Report Cancel Message (106)",
  [151] = "Template Id: Execution Report Reject Message (151)",
  [152] = "Template Id: Execution Report Snapshot Message (152)",
  [153] = "Template Id: Execution Report Trade Message (153)",
  [107] = "Template Id: Quote Report Message (107)",
  [108] = "Template Id: New Order Cross Report Message (108)",
  [109] = "Template Id: Order Mass Cancel Report Message (109)",
  [110] = "Template Id: Mass Quote Report Message (110)",
  [16] = "Template Id: Resend Request Message (16)",
  [117] = "Template Id: Resend Report Message (117)",
  [111] = "Template Id: Sequence Reset Message (111)",
}

ice_icefutures_bgw_sbe_v7_0.template_id.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
ice_icefutures_bgw_sbe_v7_0.template_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.template_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.template_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Market Indicator

ice_icefutures_bgw_sbe_v7_0.test_market_indicator = {}

-- Size: Test Market Indicator
ice_icefutures_bgw_sbe_v7_0.test_market_indicator.size = 1

-- Parse: Test Market Indicator
ice_icefutures_bgw_sbe_v7_0.test_market_indicator.parse = TvbRange.uint

-- Display: Test Market Indicator
ice_icefutures_bgw_sbe_v7_0.test_market_indicator.labels = {
  [0] = "Test Market Indicator: False (0)",
  [1] = "Test Market Indicator: True (1)",
}

ice_icefutures_bgw_sbe_v7_0.test_market_indicator.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.test_market_indicator.labels[value] or "Test Market Indicator: Unknown("..value..")"
end

-- Dissect: Test Market Indicator
ice_icefutures_bgw_sbe_v7_0.test_market_indicator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.test_market_indicator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.test_market_indicator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.test_market_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.test_market_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Market Indicator Optional: testMarketIndicator

ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional = {}

-- Size: Test Market Indicator Optional
ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.size = 1

-- Parse: Test Market Indicator Optional
ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.parse = TvbRange.uint

-- Display: Test Market Indicator Optional
ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.display = function(value)
  if value == 0 then
    return "Test Market Indicator Optional: False (0)"
  end
  if value == 1 then
    return "Test Market Indicator Optional: True (1)"
  end
  if value == 255 then
    return "Test Market Indicator Optional: No Value"
  end

  return "Test Market Indicator Optional: Unknown("..value..")"
end

-- Dissect: Test Market Indicator Optional
ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.test_market_indicator_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text

ice_icefutures_bgw_sbe_v7_0.text = {}

-- Size: Text
ice_icefutures_bgw_sbe_v7_0.text.size = 100

-- Display: Text
ice_icefutures_bgw_sbe_v7_0.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
ice_icefutures_bgw_sbe_v7_0.text.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.text.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Text: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text Data

ice_icefutures_bgw_sbe_v7_0.text_data = {}

-- Display: Text Data
ice_icefutures_bgw_sbe_v7_0.text_data.display = function(value)
  return "Text Data: "..value
end

-- Dissect runtime sized field: Text Data
ice_icefutures_bgw_sbe_v7_0.text_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.text_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.text_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Text Length

ice_icefutures_bgw_sbe_v7_0.text_length = {}

-- Size: Text Length
ice_icefutures_bgw_sbe_v7_0.text_length.size = 2

-- Parse: Text Length
ice_icefutures_bgw_sbe_v7_0.text_length.parse = TvbRange.le_uint

-- Display: Text Length
ice_icefutures_bgw_sbe_v7_0.text_length.display = function(value)
  return "Text Length: "..value
end

-- Dissect: Text Length
ice_icefutures_bgw_sbe_v7_0.text_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.text_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.text_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.text_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.text_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Value

ice_icefutures_bgw_sbe_v7_0.tick_value = {}

-- Size: Tick Value
ice_icefutures_bgw_sbe_v7_0.tick_value.size = 8

-- Parse: Tick Value
ice_icefutures_bgw_sbe_v7_0.tick_value.parse = TvbRange.le_int64

-- Display: Tick Value
ice_icefutures_bgw_sbe_v7_0.tick_value.display = function(value)
  return "Tick Value: "..value
end

-- Translate: Tick Value
ice_icefutures_bgw_sbe_v7_0.tick_value.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Tick Value
ice_icefutures_bgw_sbe_v7_0.tick_value.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.tick_value.size
  local range = buffer(offset, length)
  local raw = ice_icefutures_bgw_sbe_v7_0.tick_value.parse(range)
  local value = ice_icefutures_bgw_sbe_v7_0.tick_value.translate(raw)
  local display = ice_icefutures_bgw_sbe_v7_0.tick_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.tick_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

ice_icefutures_bgw_sbe_v7_0.time_in_force = {}

-- Size: Time In Force
ice_icefutures_bgw_sbe_v7_0.time_in_force.size = 1

-- Parse: Time In Force
ice_icefutures_bgw_sbe_v7_0.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
ice_icefutures_bgw_sbe_v7_0.time_in_force.labels = {
  [0] = "Time In Force: Day (0)",
  [1] = "Time In Force: Gtc (1)",
  [3] = "Time In Force: Fak (3)",
  [4] = "Time In Force: Fok (4)",
  [6] = "Time In Force: Gtd (6)",
}

ice_icefutures_bgw_sbe_v7_0.time_in_force.display = function(value)
  return ice_icefutures_bgw_sbe_v7_0.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
ice_icefutures_bgw_sbe_v7_0.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.time_in_force.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.time_in_force.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force Optional: timeInForce

ice_icefutures_bgw_sbe_v7_0.time_in_force_optional = {}

-- Size: Time In Force Optional
ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.size = 1

-- Parse: Time In Force Optional
ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.parse = TvbRange.uint

-- Display: Time In Force Optional
ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.display = function(value)
  if value == 0 then
    return "Time In Force Optional: Day (0)"
  end
  if value == 1 then
    return "Time In Force Optional: Gtc (1)"
  end
  if value == 3 then
    return "Time In Force Optional: Fak (3)"
  end
  if value == 4 then
    return "Time In Force Optional: Fok (4)"
  end
  if value == 6 then
    return "Time In Force Optional: Gtd (6)"
  end
  if value == 255 then
    return "Time In Force Optional: No Value"
  end

  return "Time In Force Optional: Unknown("..value..")"
end

-- Dissect: Time In Force Optional
ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.time_in_force_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Priority

ice_icefutures_bgw_sbe_v7_0.time_priority = {}

-- Size: Time Priority
ice_icefutures_bgw_sbe_v7_0.time_priority.size = 8

-- Parse: Time Priority
ice_icefutures_bgw_sbe_v7_0.time_priority.parse = TvbRange.le_uint64

-- Dissect: Time Priority
ice_icefutures_bgw_sbe_v7_0.time_priority.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.time_priority.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.time_priority.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.time_priority
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.time_priority_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type

ice_icefutures_bgw_sbe_v7_0.trade_type = {}

-- Size: Trade Type
ice_icefutures_bgw_sbe_v7_0.trade_type.size = 3

-- Display: Trade Type
ice_icefutures_bgw_sbe_v7_0.trade_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Type: No Value"
  end

  return "Trade Type: "..value
end

-- Dissect: Trade Type
ice_icefutures_bgw_sbe_v7_0.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.trade_type.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.trade_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Type: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Capacity

ice_icefutures_bgw_sbe_v7_0.trading_capacity = {}

-- Size: Trading Capacity
ice_icefutures_bgw_sbe_v7_0.trading_capacity.size = 1

-- Parse: Trading Capacity
ice_icefutures_bgw_sbe_v7_0.trading_capacity.parse = TvbRange.uint

-- Display: Trading Capacity
ice_icefutures_bgw_sbe_v7_0.trading_capacity.display = function(value)
  if value == 0 then
    return "Trading Capacity: Deal (0)"
  end
  if value == 1 then
    return "Trading Capacity: Mtch (1)"
  end
  if value == 2 then
    return "Trading Capacity: Aotc (2)"
  end
  if value == 255 then
    return "Trading Capacity: No Value"
  end

  return "Trading Capacity: Unknown("..value..")"
end

-- Dissect: Trading Capacity
ice_icefutures_bgw_sbe_v7_0.trading_capacity.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.trading_capacity.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.trading_capacity.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.trading_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.trading_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Details

ice_icefutures_bgw_sbe_v7_0.transact_details = {}

-- Size: Transact Details
ice_icefutures_bgw_sbe_v7_0.transact_details.size = 100

-- Display: Transact Details
ice_icefutures_bgw_sbe_v7_0.transact_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Transact Details: No Value"
  end

  return "Transact Details: "..value
end

-- Dissect: Transact Details
ice_icefutures_bgw_sbe_v7_0.transact_details.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.transact_details.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.transact_details.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Transact Details: No Value"
  end

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time

ice_icefutures_bgw_sbe_v7_0.transact_time = {}

-- Size: Transact Time
ice_icefutures_bgw_sbe_v7_0.transact_time.size = 8

-- Parse: Transact Time
ice_icefutures_bgw_sbe_v7_0.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
ice_icefutures_bgw_sbe_v7_0.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.transact_time.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time Optional: transactTime

ice_icefutures_bgw_sbe_v7_0.transact_time_optional = {}

-- Size: Transact Time Optional
ice_icefutures_bgw_sbe_v7_0.transact_time_optional.size = 8

-- Parse: Transact Time Optional
ice_icefutures_bgw_sbe_v7_0.transact_time_optional.parse = TvbRange.le_uint64

-- Dissect: Transact Time Optional
ice_icefutures_bgw_sbe_v7_0.transact_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.transact_time_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.transact_time_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_optional
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_optional_utc end

  if value == UInt64(0x00000000, 0x00000000) then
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
-- Transact Time Utc Timestamp: transactTime

ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp = {}

-- Size: Transact Time Utc Timestamp
ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp.size = 8

-- Parse: Transact Time Utc Timestamp
ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp.parse = TvbRange.le_uint64

-- Dissect: Transact Time Utc Timestamp
ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_utc_timestamp
  if ice_icefutures_bgw_sbe_v7_0.timestamp_format == 3 then field = omi_ice_icefutures_bgw_sbe_v7_0.fields.transact_time_utc_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Uds Futures Allowed

ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed = {}

-- Size: Uds Futures Allowed
ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.size = 1

-- Parse: Uds Futures Allowed
ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.parse = TvbRange.uint

-- Display: Uds Futures Allowed
ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.display = function(value)
  if value == 0 then
    return "Uds Futures Allowed: False (0)"
  end
  if value == 1 then
    return "Uds Futures Allowed: True (1)"
  end
  if value == 255 then
    return "Uds Futures Allowed: No Value"
  end

  return "Uds Futures Allowed: Unknown("..value..")"
end

-- Dissect: Uds Futures Allowed
ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.uds_futures_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Uds Options Allowed

ice_icefutures_bgw_sbe_v7_0.uds_options_allowed = {}

-- Size: Uds Options Allowed
ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.size = 1

-- Parse: Uds Options Allowed
ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.parse = TvbRange.uint

-- Display: Uds Options Allowed
ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.display = function(value)
  if value == 0 then
    return "Uds Options Allowed: False (0)"
  end
  if value == 1 then
    return "Uds Options Allowed: True (1)"
  end
  if value == 255 then
    return "Uds Options Allowed: No Value"
  end

  return "Uds Options Allowed: Unknown("..value..")"
end

-- Dissect: Uds Options Allowed
ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.uds_options_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Product

ice_icefutures_bgw_sbe_v7_0.underlying_product = {}

-- Size: Underlying Product
ice_icefutures_bgw_sbe_v7_0.underlying_product.size = 4

-- Parse: Underlying Product
ice_icefutures_bgw_sbe_v7_0.underlying_product.parse = TvbRange.le_int

-- Display: Underlying Product
ice_icefutures_bgw_sbe_v7_0.underlying_product.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Underlying Product: No Value"
  end

  return "Underlying Product: "..value
end

-- Dissect: Underlying Product
ice_icefutures_bgw_sbe_v7_0.underlying_product.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.underlying_product.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.underlying_product.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.underlying_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Id

ice_icefutures_bgw_sbe_v7_0.underlying_security_id = {}

-- Size: Underlying Security Id
ice_icefutures_bgw_sbe_v7_0.underlying_security_id.size = 4

-- Parse: Underlying Security Id
ice_icefutures_bgw_sbe_v7_0.underlying_security_id.parse = TvbRange.le_int

-- Display: Underlying Security Id
ice_icefutures_bgw_sbe_v7_0.underlying_security_id.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Underlying Security Id: No Value"
  end

  return "Underlying Security Id: "..value
end

-- Dissect: Underlying Security Id
ice_icefutures_bgw_sbe_v7_0.underlying_security_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.underlying_security_id.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.underlying_security_id.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.underlying_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Strategy Symbol

ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol = {}

-- Size: Underlying Strategy Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.size = 4

-- Parse: Underlying Strategy Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.parse = TvbRange.le_int

-- Display: Underlying Strategy Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.display = function(value)
  return "Underlying Strategy Symbol: "..value
end

-- Dissect: Underlying Strategy Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_strategy_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol

ice_icefutures_bgw_sbe_v7_0.underlying_symbol = {}

-- Size: Underlying Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_symbol.size = 4

-- Parse: Underlying Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_symbol.parse = TvbRange.le_int

-- Display: Underlying Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
ice_icefutures_bgw_sbe_v7_0.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.underlying_symbol.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.underlying_symbol.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol Optional: underlyingSymbol

ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional = {}

-- Size: Underlying Symbol Optional
ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.size = 4

-- Parse: Underlying Symbol Optional
ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.parse = TvbRange.le_int

-- Display: Underlying Symbol Optional
ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Underlying Symbol Optional: No Value"
  end

  return "Underlying Symbol Optional: "..value
end

-- Dissect: Underlying Symbol Optional
ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.underlying_symbol_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure Data

ice_icefutures_bgw_sbe_v7_0.unit_of_measure_data = {}

-- Display: Unit Of Measure Data
ice_icefutures_bgw_sbe_v7_0.unit_of_measure_data.display = function(value)
  return "Unit Of Measure Data: "..value
end

-- Dissect runtime sized field: Unit Of Measure Data
ice_icefutures_bgw_sbe_v7_0.unit_of_measure_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = ice_icefutures_bgw_sbe_v7_0.unit_of_measure_data.display(value, packet, parent, size)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.unit_of_measure_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Unit Of Measure Length

ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length = {}

-- Size: Unit Of Measure Length
ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.size = 2

-- Parse: Unit Of Measure Length
ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.parse = TvbRange.le_uint

-- Display: Unit Of Measure Length
ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.display = function(value)
  return "Unit Of Measure Length: "..value
end

-- Dissect: Unit Of Measure Length
ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.unit_of_measure_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Id

ice_icefutures_bgw_sbe_v7_0.user_id = {}

-- Size: User Id
ice_icefutures_bgw_sbe_v7_0.user_id.size = 20

-- Display: User Id
ice_icefutures_bgw_sbe_v7_0.user_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "User Id: No Value"
  end

  return "User Id: "..value
end

-- Dissect: User Id
ice_icefutures_bgw_sbe_v7_0.user_id.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.user_id.size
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

  local display = ice_icefutures_bgw_sbe_v7_0.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.user_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version

ice_icefutures_bgw_sbe_v7_0.version = {}

-- Size: Version
ice_icefutures_bgw_sbe_v7_0.version.size = 2

-- Parse: Version
ice_icefutures_bgw_sbe_v7_0.version.parse = TvbRange.le_uint

-- Display: Version
ice_icefutures_bgw_sbe_v7_0.version.display = function(value)
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
ice_icefutures_bgw_sbe_v7_0.version.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.version.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.version.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Waiver Indicator

ice_icefutures_bgw_sbe_v7_0.waiver_indicator = {}

-- Size: Waiver Indicator
ice_icefutures_bgw_sbe_v7_0.waiver_indicator.size = 1

-- Parse: Waiver Indicator
ice_icefutures_bgw_sbe_v7_0.waiver_indicator.parse = TvbRange.uint

-- Display: Waiver Indicator
ice_icefutures_bgw_sbe_v7_0.waiver_indicator.display = function(value)
  if value == 1 then
    return "Waiver Indicator: Lrgs (1)"
  end
  if value == 2 then
    return "Waiver Indicator: Size (2)"
  end
  if value == 3 then
    return "Waiver Indicator: Ilqd (3)"
  end
  if value == 255 then
    return "Waiver Indicator: No Value"
  end

  return "Waiver Indicator: Unknown("..value..")"
end

-- Dissect: Waiver Indicator
ice_icefutures_bgw_sbe_v7_0.waiver_indicator.dissect = function(buffer, offset, packet, parent)
  local length = ice_icefutures_bgw_sbe_v7_0.waiver_indicator.size
  local range = buffer(offset, length)
  local value = ice_icefutures_bgw_sbe_v7_0.waiver_indicator.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.waiver_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.waiver_indicator, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Ice IceFutures Bgw Sbe 7.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Sequence Reset Message

ice_icefutures_bgw_sbe_v7_0.sequence_reset_message = {}

-- Size: Sequence Reset Message
ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.size =
  ice_icefutures_bgw_sbe_v7_0.new_seq_no.size + 
  ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.size

-- Display: Sequence Reset Message
ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Reset Message
ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Seq No: uint32
  index, new_seq_no = ice_icefutures_bgw_sbe_v7_0.new_seq_no.dissect(buffer, index, packet, parent)

  -- Gap Fill Flag: BooleanEnumNULL
  index, gap_fill_flag = ice_icefutures_bgw_sbe_v7_0.gap_fill_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Reset Message
ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.sequence_reset_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Resend Report Message

ice_icefutures_bgw_sbe_v7_0.resend_report_message = {}

-- Size: Resend Report Message
ice_icefutures_bgw_sbe_v7_0.resend_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.begin_seq_no.size + 
  ice_icefutures_bgw_sbe_v7_0.end_seq_no.size + 
  ice_icefutures_bgw_sbe_v7_0.status.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Resend Report Message
ice_icefutures_bgw_sbe_v7_0.resend_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Report Message
ice_icefutures_bgw_sbe_v7_0.resend_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq No: uint32
  index, begin_seq_no = ice_icefutures_bgw_sbe_v7_0.begin_seq_no.dissect(buffer, index, packet, parent)

  -- End Seq No: uint32
  index, end_seq_no = ice_icefutures_bgw_sbe_v7_0.end_seq_no.dissect(buffer, index, packet, parent)

  -- Status: RequestStatusEnum
  index, status = ice_icefutures_bgw_sbe_v7_0.status.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Resend Report Message
ice_icefutures_bgw_sbe_v7_0.resend_report_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.resend_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.resend_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.resend_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.resend_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Resend Request Message

ice_icefutures_bgw_sbe_v7_0.resend_request_message = {}

-- Size: Resend Request Message
ice_icefutures_bgw_sbe_v7_0.resend_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.begin_seq_no.size + 
  ice_icefutures_bgw_sbe_v7_0.end_seq_no.size

-- Display: Resend Request Message
ice_icefutures_bgw_sbe_v7_0.resend_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Request Message
ice_icefutures_bgw_sbe_v7_0.resend_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq No: uint32
  index, begin_seq_no = ice_icefutures_bgw_sbe_v7_0.begin_seq_no.dissect(buffer, index, packet, parent)

  -- End Seq No: uint32
  index, end_seq_no = ice_icefutures_bgw_sbe_v7_0.end_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Resend Request Message
ice_icefutures_bgw_sbe_v7_0.resend_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.resend_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.resend_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.resend_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.resend_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Report Message No Quote Sets Group: noQuoteSets

ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group = {}

-- Size: Mass Quote Report Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.size =
  ice_icefutures_bgw_sbe_v7_0.quote_set_id.size + 
  ice_icefutures_bgw_sbe_v7_0.underlying_symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.quote_entry_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.size + 
  ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text.size

-- Display: Mass Quote Report Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Report Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.fields = function(buffer, offset, packet, parent, mass_quote_report_message_no_quote_sets_group_index)
  local index = offset

  -- Implicit Mass Quote Report Message No Quote Sets Group Index
  if mass_quote_report_message_no_quote_sets_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message_no_quote_sets_group_index, mass_quote_report_message_no_quote_sets_group_index)
    tree.set_generated(iteration)
  end

  -- Quote Set Id: int32
  index, quote_set_id = ice_icefutures_bgw_sbe_v7_0.quote_set_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: int32
  index, underlying_symbol = ice_icefutures_bgw_sbe_v7_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Quote Entry Id: int32
  index, quote_entry_id = ice_icefutures_bgw_sbe_v7_0.quote_entry_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Quote Entry Reject Reason: QuoteEntryRejectReasonEnumNULL
  index, quote_entry_reject_reason = ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason.dissect(buffer, index, packet, parent)

  -- Quote Entry Exchange Code: int32NULL
  index, quote_entry_exchange_code = ice_icefutures_bgw_sbe_v7_0.quote_entry_exchange_code.dissect(buffer, index, packet, parent)

  -- Quote Entry Reject Reason Text: string100NULL
  index, quote_entry_reject_reason_text = ice_icefutures_bgw_sbe_v7_0.quote_entry_reject_reason_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Report Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.dissect = function(buffer, offset, packet, parent, mass_quote_report_message_no_quote_sets_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message_no_quote_sets_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.fields(buffer, offset, packet, parent, mass_quote_report_message_no_quote_sets_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.fields(buffer, offset, packet, parent, mass_quote_report_message_no_quote_sets_group_index)
  end
end

-- ***********************************************************************
-- Group Size Encoding

ice_icefutures_bgw_sbe_v7_0.group_size_encoding = {}

-- Size: Group Size Encoding
ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size =
  ice_icefutures_bgw_sbe_v7_0.block_length.size + 
  ice_icefutures_bgw_sbe_v7_0.num_in_group.size

-- Display: Group Size Encoding
ice_icefutures_bgw_sbe_v7_0.group_size_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size Encoding
ice_icefutures_bgw_sbe_v7_0.group_size_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = ice_icefutures_bgw_sbe_v7_0.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint16
  index, num_in_group = ice_icefutures_bgw_sbe_v7_0.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size Encoding
ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.group_size_encoding, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.group_size_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Report Message No Quote Sets Groups: noQuoteSets Block

ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups = {}

-- Calculate size of: Mass Quote Report Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_report_message_no_quote_sets_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_report_message_no_quote_sets_group_count * 121

  return index
end

-- Display: Mass Quote Report Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Report Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Report Message No Quote Sets Group
  for mass_quote_report_message_no_quote_sets_group_index = 1, num_in_group do
    index, mass_quote_report_message_no_quote_sets_group = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_group.dissect(buffer, index, packet, parent, mass_quote_report_message_no_quote_sets_group_index)
  end

  return index
end

-- Dissect: Mass Quote Report Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message_no_quote_sets_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Report Message

ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message = {}

-- Calculate size of: Mass Quote Report Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.quote_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.originator_user_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.size

  index = index + ice_icefutures_bgw_sbe_v7_0.quote_ack_status.size

  index = index + ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.size

  index = index + ice_icefutures_bgw_sbe_v7_0.transact_time_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.exchange_code.size

  index = index + ice_icefutures_bgw_sbe_v7_0.text.size

  index = index + ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.size(buffer, offset + index)

  return index
end

-- Display: Mass Quote Report Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Report Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Id: int64
  index, quote_id = ice_icefutures_bgw_sbe_v7_0.quote_id.dissect(buffer, index, packet, parent)

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Risk Protection Reset: BooleanEnumNULL
  index, risk_protection_reset = ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.dissect(buffer, index, packet, parent)

  -- Quote Ack Status: QuoteAckStatusEnum
  index, quote_ack_status = ice_icefutures_bgw_sbe_v7_0.quote_ack_status.dissect(buffer, index, packet, parent)

  -- Quote Reject Reason: QuoteRejectReasonEnumNULL
  index, quote_reject_reason = ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.dissect(buffer, index, packet, parent)

  -- Transact Time Optional: UTCTimestampNULL
  index, transact_time_optional = ice_icefutures_bgw_sbe_v7_0.transact_time_optional.dissect(buffer, index, packet, parent)

  -- Me Acceptance Time Optional: UTCTimestampNULL
  index, me_acceptance_time_optional = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time_optional.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  -- Mass Quote Report Message No Quote Sets Groups: Struct of 2 fields
  index, mass_quote_report_message_no_quote_sets_groups = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message_no_quote_sets_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Report Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Mass Cancel Report Message

ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message = {}

-- Size: Order Mass Cancel Report Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.transact_time.size + 
  ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.size + 
  ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.size + 
  ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Order Mass Cancel Report Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Report Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Symbol Optional: int32NULL
  index, symbol_optional = ice_icefutures_bgw_sbe_v7_0.symbol_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = ice_icefutures_bgw_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Market Type I D Optional: int32NULL
  index, market_type_i_d_optional = ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.dissect(buffer, index, packet, parent)

  -- Mass Cancel Request Type: MassCancelRequestTypeEnum
  index, mass_cancel_request_type = ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.dissect(buffer, index, packet, parent)

  -- Mass Cancel Response: MassCancelResponseEnum
  index, mass_cancel_response = ice_icefutures_bgw_sbe_v7_0.mass_cancel_response.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: MassCancelRejectEnumNULL
  index, mass_cancel_reject_reason = ice_icefutures_bgw_sbe_v7_0.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Mass Cancel Report Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_mass_cancel_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Cross Report Message

ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message = {}

-- Size: New Order Cross Report Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.cross_id.size + 
  ice_icefutures_bgw_sbe_v7_0.transact_time.size + 
  ice_icefutures_bgw_sbe_v7_0.rfc_status.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: New Order Cross Report Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Report Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Cross Id: int64
  index, cross_id = ice_icefutures_bgw_sbe_v7_0.cross_id.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = ice_icefutures_bgw_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Rfc Status: RFCStatusEnum
  index, rfc_status = ice_icefutures_bgw_sbe_v7_0.rfc_status.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Cross Report Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Report Message

ice_icefutures_bgw_sbe_v7_0.quote_report_message = {}

-- Size: Quote Report Message
ice_icefutures_bgw_sbe_v7_0.quote_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.side_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.rfq_req_id.size + 
  ice_icefutures_bgw_sbe_v7_0.rfq_system_id.size + 
  ice_icefutures_bgw_sbe_v7_0.transact_time.size + 
  ice_icefutures_bgw_sbe_v7_0.order_qty_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.quote_ack_status.size + 
  ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.size

-- Display: Quote Report Message
ice_icefutures_bgw_sbe_v7_0.quote_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Report Message
ice_icefutures_bgw_sbe_v7_0.quote_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Side Optional: SideEnumNULL
  index, side_optional = ice_icefutures_bgw_sbe_v7_0.side_optional.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Rfq Req Id: int64
  index, rfq_req_id = ice_icefutures_bgw_sbe_v7_0.rfq_req_id.dissect(buffer, index, packet, parent)

  -- Rfq System Id: int64
  index, rfq_system_id = ice_icefutures_bgw_sbe_v7_0.rfq_system_id.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = ice_icefutures_bgw_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Order Qty Optional: Decimal9NULL
  index, order_qty_optional = ice_icefutures_bgw_sbe_v7_0.order_qty_optional.dissect(buffer, index, packet, parent)

  -- Quote Ack Status: QuoteAckStatusEnum
  index, quote_ack_status = ice_icefutures_bgw_sbe_v7_0.quote_ack_status.dissect(buffer, index, packet, parent)

  -- Quote Reject Reason: QuoteRejectReasonEnumNULL
  index, quote_reject_reason = ice_icefutures_bgw_sbe_v7_0.quote_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Report Message
ice_icefutures_bgw_sbe_v7_0.quote_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.quote_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.quote_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.quote_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags: TradeFlags bit set

ice_icefutures_bgw_sbe_v7_0.trade_flags = {}

-- Size: Trade Flags
ice_icefutures_bgw_sbe_v7_0.trade_flags.size = 1

-- Parse: Trade Flags
ice_icefutures_bgw_sbe_v7_0.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
ice_icefutures_bgw_sbe_v7_0.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Liquidity Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Liquidity Indicator"
  end
  -- Is Deal Adjust Indicator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Deal Adjust Indicator"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
ice_icefutures_bgw_sbe_v7_0.trade_flags.bits = function(range, value, packet, parent)

  -- Liquidity Indicator: 1 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.liquidity_indicator, range, value)

  -- Deal Adjust Indicator: 1 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.deal_adjust_indicator, range, value)

  -- Reserved 3 To 8: 6 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.reserved_3_to_8, range, value)
end

-- Dissect: Trade Flags
ice_icefutures_bgw_sbe_v7_0.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = ice_icefutures_bgw_sbe_v7_0.trade_flags.size
  local range = buffer(offset, size)
  local value = ice_icefutures_bgw_sbe_v7_0.trade_flags.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.trade_flags, range, display)

  if show.structs then
    ice_icefutures_bgw_sbe_v7_0.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Orig Order Id: ExecutionReport_NewMessage

ice_icefutures_bgw_sbe_v7_0.orig_order_id = {}

-- Size: Orig Order Id
ice_icefutures_bgw_sbe_v7_0.orig_order_id.size =
  ice_icefutures_bgw_sbe_v7_0.original_system_id.size + 
  ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.size

-- Display: Orig Order Id
ice_icefutures_bgw_sbe_v7_0.orig_order_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orig Order Id
ice_icefutures_bgw_sbe_v7_0.orig_order_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Original System Id: 8 Byte Signed Fixed Width Integer
  index, original_system_id = ice_icefutures_bgw_sbe_v7_0.original_system_id.dissect(buffer, index, packet, parent)

  -- Original Creation Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, original_creation_timestamp = ice_icefutures_bgw_sbe_v7_0.original_creation_timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orig Order Id
ice_icefutures_bgw_sbe_v7_0.orig_order_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.orig_order_id, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.orig_order_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.orig_order_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.orig_order_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Trade Message: ExecutionReport_TradeMessage

ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message = {}

-- Size: Execution Report Trade Message
ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.order_id.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_order_id.size + 
  ice_icefutures_bgw_sbe_v7_0.leaves_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.cum_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.last_px.size + 
  ice_icefutures_bgw_sbe_v7_0.last_shares.size + 
  ice_icefutures_bgw_sbe_v7_0.transact_time.size + 
  ice_icefutures_bgw_sbe_v7_0.num_of_lots.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_type.size + 
  ice_icefutures_bgw_sbe_v7_0.trade_flags.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_ref_id.size + 
  ice_icefutures_bgw_sbe_v7_0.no_leg_executions.size + 
  ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.size + 
  ice_icefutures_bgw_sbe_v7_0.link_exec_id.size + 
  ice_icefutures_bgw_sbe_v7_0.last_par_px.size + 
  ice_icefutures_bgw_sbe_v7_0.delivery_start_date.size + 
  ice_icefutures_bgw_sbe_v7_0.delivery_end_date.size + 
  ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.cross_type_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.waiver_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.trade_type.size

-- Display: Execution Report Trade Message
ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Trade Message
ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Exec I D int 64: int64
  index, exec_i_d_int_64 = ice_icefutures_bgw_sbe_v7_0.exec_i_d_int_64.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: int64
  index, order_id = ice_icefutures_bgw_sbe_v7_0.order_id.dissect(buffer, index, packet, parent)

  -- Orig Order Id: Struct of 2 fields
  index, orig_order_id = ice_icefutures_bgw_sbe_v7_0.orig_order_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Decimal9
  index, leaves_qty = ice_icefutures_bgw_sbe_v7_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Decimal9
  index, cum_qty = ice_icefutures_bgw_sbe_v7_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Last Px: Decimal9NULL
  index, last_px = ice_icefutures_bgw_sbe_v7_0.last_px.dissect(buffer, index, packet, parent)

  -- Last Shares: Decimal9
  index, last_shares = ice_icefutures_bgw_sbe_v7_0.last_shares.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = ice_icefutures_bgw_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Num Of Lots: int64NULL
  index, num_of_lots = ice_icefutures_bgw_sbe_v7_0.num_of_lots.dissect(buffer, index, packet, parent)

  -- Exec Type: ExecTypeEnum
  index, exec_type = ice_icefutures_bgw_sbe_v7_0.exec_type.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 3 fields
  index, trade_flags = ice_icefutures_bgw_sbe_v7_0.trade_flags.dissect(buffer, index, packet, parent)

  -- Clearing Firm Optional: int32NULL
  index, clearing_firm_optional = ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: string14NULL
  index, clearing_account_optional = ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: int64NULL
  index, exec_ref_id = ice_icefutures_bgw_sbe_v7_0.exec_ref_id.dissect(buffer, index, packet, parent)

  -- No Leg Executions: int16NULL
  index, no_leg_executions = ice_icefutures_bgw_sbe_v7_0.no_leg_executions.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: int64NULL
  index, secondary_exec_id = ice_icefutures_bgw_sbe_v7_0.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Link Exec Id: int64NULL
  index, link_exec_id = ice_icefutures_bgw_sbe_v7_0.link_exec_id.dissect(buffer, index, packet, parent)

  -- Last Par Px: Decimal9NULL
  index, last_par_px = ice_icefutures_bgw_sbe_v7_0.last_par_px.dissect(buffer, index, packet, parent)

  -- Delivery Start Date: UTCTimestampNULL
  index, delivery_start_date = ice_icefutures_bgw_sbe_v7_0.delivery_start_date.dissect(buffer, index, packet, parent)

  -- Delivery End Date: UTCTimestampNULL
  index, delivery_end_date = ice_icefutures_bgw_sbe_v7_0.delivery_end_date.dissect(buffer, index, packet, parent)

  -- Cross I D Optional: int64NULL
  index, cross_i_d_optional = ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.dissect(buffer, index, packet, parent)

  -- Cross Type Optional: CrossTypeEnumNULL
  index, cross_type_optional = ice_icefutures_bgw_sbe_v7_0.cross_type_optional.dissect(buffer, index, packet, parent)

  -- Waiver Indicator: WaiverIndicatorEnumNULL
  index, waiver_indicator = ice_icefutures_bgw_sbe_v7_0.waiver_indicator.dissect(buffer, index, packet, parent)

  -- Trade Type: string3NULL
  index, trade_type = ice_icefutures_bgw_sbe_v7_0.trade_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Trade Message
ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_trade_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exec I D order Exec Id: ExecutionReport_NewMessage

ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id = {}

-- Size: Exec I D order Exec Id
ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.size =
  ice_icefutures_bgw_sbe_v7_0.system_id.size + 
  ice_icefutures_bgw_sbe_v7_0.system_sequence_id.size + 
  ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp.size

-- Display: Exec I D order Exec Id
ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exec I D order Exec Id
ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- System Id: int64
  index, system_id = ice_icefutures_bgw_sbe_v7_0.system_id.dissect(buffer, index, packet, parent)

  -- System Sequence Id: int32
  index, system_sequence_id = ice_icefutures_bgw_sbe_v7_0.system_sequence_id.dissect(buffer, index, packet, parent)

  -- Transact Time Utc Timestamp: 8 Byte Unsigned Fixed Width Integer
  index, transact_time_utc_timestamp = ice_icefutures_bgw_sbe_v7_0.transact_time_utc_timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Exec I D order Exec Id
ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.exec_i_d_order_exec_id, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Snapshot Message: ExecutionReport_SnapshotMessage

ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message = {}

-- Size: Execution Report Snapshot Message
ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_order_id.size + 
  ice_icefutures_bgw_sbe_v7_0.max_show.size + 
  ice_icefutures_bgw_sbe_v7_0.leaves_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.cum_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.price_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.stop_px.size + 
  ice_icefutures_bgw_sbe_v7_0.expire_date.size + 
  ice_icefutures_bgw_sbe_v7_0.time_priority.size + 
  ice_icefutures_bgw_sbe_v7_0.time_in_force.size + 
  ice_icefutures_bgw_sbe_v7_0.order_status.size + 
  ice_icefutures_bgw_sbe_v7_0.order_state.size + 
  ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size + 
  ice_icefutures_bgw_sbe_v7_0.trading_capacity.size + 
  ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size + 
  ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.investment_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.execution_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.client_id_code.size + 
  ice_icefutures_bgw_sbe_v7_0.mifid_id.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.size + 
  ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.position_effect.size + 
  ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size + 
  ice_icefutures_bgw_sbe_v7_0.allocation_account.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional.size

-- Display: Execution Report Snapshot Message
ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Snapshot Message
ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Exec I D order Exec Id: Struct of 3 fields
  index, exec_i_d_order_exec_id = ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Orig Order Id: Struct of 2 fields
  index, orig_order_id = ice_icefutures_bgw_sbe_v7_0.orig_order_id.dissect(buffer, index, packet, parent)

  -- Max Show: Decimal9NULL
  index, max_show = ice_icefutures_bgw_sbe_v7_0.max_show.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Decimal9
  index, leaves_qty = ice_icefutures_bgw_sbe_v7_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Decimal9
  index, cum_qty = ice_icefutures_bgw_sbe_v7_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Price Optional: Decimal9NULL
  index, price_optional = ice_icefutures_bgw_sbe_v7_0.price_optional.dissect(buffer, index, packet, parent)

  -- Stop Px: Decimal9NULL
  index, stop_px = ice_icefutures_bgw_sbe_v7_0.stop_px.dissect(buffer, index, packet, parent)

  -- Expire Date: UTCDateOnlyNULL
  index, expire_date = ice_icefutures_bgw_sbe_v7_0.expire_date.dissect(buffer, index, packet, parent)

  -- Time Priority: UTCTimestamp
  index, time_priority = ice_icefutures_bgw_sbe_v7_0.time_priority.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceEnum
  index, time_in_force = ice_icefutures_bgw_sbe_v7_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Status: OrderStatusEnumNULL
  index, order_status = ice_icefutures_bgw_sbe_v7_0.order_status.dissect(buffer, index, packet, parent)

  -- Order State: OrderStateEnumNULL
  index, order_state = ice_icefutures_bgw_sbe_v7_0.order_state.dissect(buffer, index, packet, parent)

  -- Give Up Clearing Firm: int32NULL
  index, give_up_clearing_firm = ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Firm Optional: int32NULL
  index, clearing_firm_optional = ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.dissect(buffer, index, packet, parent)

  -- Direct Electronic Access: BooleanEnumNULL
  index, direct_electronic_access = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityEnumNULL
  index, trading_capacity = ice_icefutures_bgw_sbe_v7_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Liquidity Provision: BooleanEnumNULL
  index, liquidity_provision = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.dissect(buffer, index, packet, parent)

  -- Commodity Deriv Indicator: BooleanEnumNULL
  index, commodity_deriv_indicator = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.dissect(buffer, index, packet, parent)

  -- Investment Decision: int64NULL
  index, investment_decision = ice_icefutures_bgw_sbe_v7_0.investment_decision.dissect(buffer, index, packet, parent)

  -- Execution Decision: int64NULL
  index, execution_decision = ice_icefutures_bgw_sbe_v7_0.execution_decision.dissect(buffer, index, packet, parent)

  -- Client Id Code: int64NULL
  index, client_id_code = ice_icefutures_bgw_sbe_v7_0.client_id_code.dissect(buffer, index, packet, parent)

  -- Mifid Id: int64NULL
  index, mifid_id = ice_icefutures_bgw_sbe_v7_0.mifid_id.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: int64NULL
  index, self_match_prevention_id = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Instruction: SelfMatchPreventionInstructionEnumNULL
  index, self_match_prevention_instruction = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: BooleanEnumNULL
  index, manual_order_indicator = ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Exec Inst: ExecInstEnumNULL
  index, exec_inst = ice_icefutures_bgw_sbe_v7_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: CustOrderHandlingInstEnumNULL
  index, cust_order_handling_inst = ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Position Effect: PositionEffectEnumNULL
  index, position_effect = ice_icefutures_bgw_sbe_v7_0.position_effect.dissect(buffer, index, packet, parent)

  -- Alloc Handl Inst: AllocHandlInstEnumNULL
  index, alloc_handl_inst = ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: string14NULL
  index, clearing_account_optional = ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- Customer Account Ref Id: string12NULL
  index, customer_account_ref_id = ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  -- Allocation Account: string20NULL
  index, allocation_account = ice_icefutures_bgw_sbe_v7_0.allocation_account.dissect(buffer, index, packet, parent)

  -- On Behalf Of Comp Id: string41NULL
  index, on_behalf_of_comp_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Sub I D Optional: string41NULL
  index, on_behalf_of_sub_i_d_optional = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.dissect(buffer, index, packet, parent)

  -- On Behalf Of Location I D Optional: string41NULL
  index, on_behalf_of_location_i_d_optional = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_i_d_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Snapshot Message
ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_snapshot_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Reject Message: ExecutionReport_RejectMessage

ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message = {}

-- Size: Execution Report Reject Message
ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_order_id.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.order_status.size + 
  ice_icefutures_bgw_sbe_v7_0.reject_response_to.size + 
  ice_icefutures_bgw_sbe_v7_0.reject_reason.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Execution Report Reject Message
ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Reject Message
ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Exec I D order Exec Id: Struct of 3 fields
  index, exec_i_d_order_exec_id = ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Ord Type Optional: OrderTypeEnumNULL
  index, ord_type_optional = ice_icefutures_bgw_sbe_v7_0.ord_type_optional.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Orig Order Id: Struct of 2 fields
  index, orig_order_id = ice_icefutures_bgw_sbe_v7_0.orig_order_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord I D Optional: int64NULL
  index, orig_cl_ord_i_d_optional = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.dissect(buffer, index, packet, parent)

  -- Order Status: OrderStatusEnumNULL
  index, order_status = ice_icefutures_bgw_sbe_v7_0.order_status.dissect(buffer, index, packet, parent)

  -- Reject Response To: RejectResponseToEnum
  index, reject_response_to = ice_icefutures_bgw_sbe_v7_0.reject_response_to.dissect(buffer, index, packet, parent)

  -- Reject Reason: RejectEnumNULL
  index, reject_reason = ice_icefutures_bgw_sbe_v7_0.reject_reason.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Reject Message
ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_reject_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Cancel Message: ExecutionReport_CancelMessage

ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message = {}

-- Size: Execution Report Cancel Message
ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_order_id.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.cancel_reason.size + 
  ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Execution Report Cancel Message
ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Cancel Message
ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Exec I D order Exec Id: Struct of 3 fields
  index, exec_i_d_order_exec_id = ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Orig Order Id: Struct of 2 fields
  index, orig_order_id = ice_icefutures_bgw_sbe_v7_0.orig_order_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord I D Optional: int64NULL
  index, orig_cl_ord_i_d_optional = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.dissect(buffer, index, packet, parent)

  -- Me Acceptance Time: UTCTimestamp
  index, me_acceptance_time = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReasonEnumNULL
  index, cancel_reason = ice_icefutures_bgw_sbe_v7_0.cancel_reason.dissect(buffer, index, packet, parent)

  -- Cross I D Optional: int64NULL
  index, cross_i_d_optional = ice_icefutures_bgw_sbe_v7_0.cross_i_d_optional.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Cancel Message
ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_cancel_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modification Flags: OrderFlags bit set

ice_icefutures_bgw_sbe_v7_0.order_modification_flags = {}

-- Size: Order Modification Flags
ice_icefutures_bgw_sbe_v7_0.order_modification_flags.size = 1

-- Parse: Order Modification Flags
ice_icefutures_bgw_sbe_v7_0.order_modification_flags.parse = TvbRange.le_uint

-- Display: Order Modification Flags
ice_icefutures_bgw_sbe_v7_0.order_modification_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Stop Limit Price Changed flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Stop Limit Price Changed"
  end
  -- Is Stop Elected flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Stop Elected"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Modification Flags
ice_icefutures_bgw_sbe_v7_0.order_modification_flags.bits = function(range, value, packet, parent)

  -- Stop Limit Price Changed: 1 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.stop_limit_price_changed, range, value)

  -- Stop Elected: 1 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.stop_elected, range, value)

  -- Reserved 3 To 8: 6 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.reserved_3_to_8, range, value)
end

-- Dissect: Order Modification Flags
ice_icefutures_bgw_sbe_v7_0.order_modification_flags.dissect = function(buffer, offset, packet, parent)
  local size = ice_icefutures_bgw_sbe_v7_0.order_modification_flags.size
  local range = buffer(offset, size)
  local value = ice_icefutures_bgw_sbe_v7_0.order_modification_flags.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.order_modification_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_modification_flags, range, display)

  if show.structs then
    ice_icefutures_bgw_sbe_v7_0.order_modification_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Execution Report Modify Message: ExecutionReport_ModifyMessage

ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message = {}

-- Size: Execution Report Modify Message
ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_order_id.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.leaves_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.cum_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.price_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.size + 
  ice_icefutures_bgw_sbe_v7_0.time_priority.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_type.size + 
  ice_icefutures_bgw_sbe_v7_0.order_status.size + 
  ice_icefutures_bgw_sbe_v7_0.order_state.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.size + 
  ice_icefutures_bgw_sbe_v7_0.order_modification_flags.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size

-- Display: Execution Report Modify Message
ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Modify Message
ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Exec I D order Exec Id: Struct of 3 fields
  index, exec_i_d_order_exec_id = ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Orig Order Id: Struct of 2 fields
  index, orig_order_id = ice_icefutures_bgw_sbe_v7_0.orig_order_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord I D Optional: int64NULL
  index, orig_cl_ord_i_d_optional = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_i_d_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Decimal9
  index, leaves_qty = ice_icefutures_bgw_sbe_v7_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Decimal9
  index, cum_qty = ice_icefutures_bgw_sbe_v7_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Price Optional: Decimal9NULL
  index, price_optional = ice_icefutures_bgw_sbe_v7_0.price_optional.dissect(buffer, index, packet, parent)

  -- Me Acceptance Time: UTCTimestamp
  index, me_acceptance_time = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.dissect(buffer, index, packet, parent)

  -- Time Priority: UTCTimestamp
  index, time_priority = ice_icefutures_bgw_sbe_v7_0.time_priority.dissect(buffer, index, packet, parent)

  -- Exec Type: ExecTypeEnum
  index, exec_type = ice_icefutures_bgw_sbe_v7_0.exec_type.dissect(buffer, index, packet, parent)

  -- Order Status: OrderStatusEnumNULL
  index, order_status = ice_icefutures_bgw_sbe_v7_0.order_status.dissect(buffer, index, packet, parent)

  -- Order State: OrderStateEnumNULL
  index, order_state = ice_icefutures_bgw_sbe_v7_0.order_state.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: ExecRestatementReasonEnumNULL
  index, exec_restatement_reason = ice_icefutures_bgw_sbe_v7_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Order Modification Flags: Struct of 3 fields
  index, order_modification_flags = ice_icefutures_bgw_sbe_v7_0.order_modification_flags.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Modify Message
ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_modify_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report New Message: ExecutionReport_NewMessage

ice_icefutures_bgw_sbe_v7_0.execution_report_new_message = {}

-- Size: Execution Report New Message
ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_order_id.size + 
  ice_icefutures_bgw_sbe_v7_0.leaves_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.price_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.size + 
  ice_icefutures_bgw_sbe_v7_0.time_priority.size + 
  ice_icefutures_bgw_sbe_v7_0.order_status.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size

-- Display: Execution Report New Message
ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report New Message
ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Exec I D order Exec Id: Struct of 3 fields
  index, exec_i_d_order_exec_id = ice_icefutures_bgw_sbe_v7_0.exec_i_d_order_exec_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Orig Order Id: Struct of 2 fields
  index, orig_order_id = ice_icefutures_bgw_sbe_v7_0.orig_order_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Decimal9
  index, leaves_qty = ice_icefutures_bgw_sbe_v7_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Price Optional: Decimal9NULL
  index, price_optional = ice_icefutures_bgw_sbe_v7_0.price_optional.dissect(buffer, index, packet, parent)

  -- Me Acceptance Time: UTCTimestamp
  index, me_acceptance_time = ice_icefutures_bgw_sbe_v7_0.me_acceptance_time.dissect(buffer, index, packet, parent)

  -- Time Priority: UTCTimestamp
  index, time_priority = ice_icefutures_bgw_sbe_v7_0.time_priority.dissect(buffer, index, packet, parent)

  -- Order Status: OrderStatusEnumNULL
  index, order_status = ice_icefutures_bgw_sbe_v7_0.order_status.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report New Message
ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.execution_report_new_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Request Create Flex Message: SecurityDefinitionRequest_CreateFlexMessage

ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message = {}

-- Size: Security Definition Request Create Flex Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.size =
  ice_icefutures_bgw_sbe_v7_0.security_req_id.size + 
  ice_icefutures_bgw_sbe_v7_0.security_request_type.size + 
  ice_icefutures_bgw_sbe_v7_0.market_type_id.size + 
  ice_icefutures_bgw_sbe_v7_0.security_type.size + 
  ice_icefutures_bgw_sbe_v7_0.maturity_date.size + 
  ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.strike_price.size

-- Display: Security Definition Request Create Flex Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Request Create Flex Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: int32
  index, security_req_id = ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect(buffer, index, packet, parent)

  -- Security Request Type: SecurityRequestTypeEnum
  index, security_request_type = ice_icefutures_bgw_sbe_v7_0.security_request_type.dissect(buffer, index, packet, parent)

  -- Market Type Id: int32
  index, market_type_id = ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityTypeEnum
  index, security_type = ice_icefutures_bgw_sbe_v7_0.security_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: UTCDateOnlyNULL
  index, maturity_date = ice_icefutures_bgw_sbe_v7_0.maturity_date.dissect(buffer, index, packet, parent)

  -- Product I D Optional: int32NULL
  index, product_i_d_optional = ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.dissect(buffer, index, packet, parent)

  -- Symbol Optional: int32NULL
  index, symbol_optional = ice_icefutures_bgw_sbe_v7_0.symbol_optional.dissect(buffer, index, packet, parent)

  -- Strike Price: Decimal9NULL
  index, strike_price = ice_icefutures_bgw_sbe_v7_0.strike_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Request Create Flex Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_flex_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Request Create Strategy Message No Legs Group: noLegs

ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group = {}

-- Size: Security Definition Request Create Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.size =
  ice_icefutures_bgw_sbe_v7_0.leg_symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_security_type.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_side.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_price.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_option_delta.size

-- Display: Security Definition Request Create Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Request Create Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.fields = function(buffer, offset, packet, parent, security_definition_request_create_strategy_message_no_legs_group_index)
  local index = offset

  -- Implicit Security Definition Request Create Strategy Message No Legs Group Index
  if security_definition_request_create_strategy_message_no_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message_no_legs_group_index, security_definition_request_create_strategy_message_no_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: int32
  index, leg_symbol = ice_icefutures_bgw_sbe_v7_0.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Security Type: SecurityTypeEnum
  index, leg_security_type = ice_icefutures_bgw_sbe_v7_0.leg_security_type.dissect(buffer, index, packet, parent)

  -- Leg Side: SideEnum
  index, leg_side = ice_icefutures_bgw_sbe_v7_0.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty Denominator Optional: int16NULL
  index, leg_ratio_qty_denominator_optional = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator_optional.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty Numerator Optional: int16NULL
  index, leg_ratio_qty_numerator_optional = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator_optional.dissect(buffer, index, packet, parent)

  -- Leg Price: Decimal9NULL
  index, leg_price = ice_icefutures_bgw_sbe_v7_0.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Option Delta: int32NULL
  index, leg_option_delta = ice_icefutures_bgw_sbe_v7_0.leg_option_delta.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Request Create Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.dissect = function(buffer, offset, packet, parent, security_definition_request_create_strategy_message_no_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message_no_legs_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.fields(buffer, offset, packet, parent, security_definition_request_create_strategy_message_no_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.fields(buffer, offset, packet, parent, security_definition_request_create_strategy_message_no_legs_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Request Create Strategy Message No Legs Groups: noLegs Block

ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups = {}

-- Calculate size of: Security Definition Request Create Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_request_create_strategy_message_no_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + security_definition_request_create_strategy_message_no_legs_group_count * 22

  return index
end

-- Display: Security Definition Request Create Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Request Create Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Security Definition Request Create Strategy Message No Legs Group
  for security_definition_request_create_strategy_message_no_legs_group_index = 1, num_in_group do
    index, security_definition_request_create_strategy_message_no_legs_group = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_group.dissect(buffer, index, packet, parent, security_definition_request_create_strategy_message_no_legs_group_index)
  end

  return index
end

-- Dissect: Security Definition Request Create Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message_no_legs_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Request Create Strategy Message:
-- SecurityDefinitionRequest_CreateStrategyMessage

ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message = {}

-- Calculate size of: Security Definition Request Create Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.security_req_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_request_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.market_type_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.start_date.size

  index = index + ice_icefutures_bgw_sbe_v7_0.end_date.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Security Definition Request Create Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Request Create Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: int32
  index, security_req_id = ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect(buffer, index, packet, parent)

  -- Security Request Type: SecurityRequestTypeEnum
  index, security_request_type = ice_icefutures_bgw_sbe_v7_0.security_request_type.dissect(buffer, index, packet, parent)

  -- Market Type Id: int32
  index, market_type_id = ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect(buffer, index, packet, parent)

  -- Security Sub Type Optional: int16NULL
  index, security_sub_type_optional = ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.dissect(buffer, index, packet, parent)

  -- Product I D Optional: int32NULL
  index, product_i_d_optional = ice_icefutures_bgw_sbe_v7_0.product_i_d_optional.dissect(buffer, index, packet, parent)

  -- Start Date: UTCDateOnlyNULL
  index, start_date = ice_icefutures_bgw_sbe_v7_0.start_date.dissect(buffer, index, packet, parent)

  -- End Date: UTCDateOnlyNULL
  index, end_date = ice_icefutures_bgw_sbe_v7_0.end_date.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityTypeEnum
  index, security_type = ice_icefutures_bgw_sbe_v7_0.security_type.dissect(buffer, index, packet, parent)

  -- Security Definition Request Create Strategy Message No Legs Groups: Struct of 2 fields
  index, security_definition_request_create_strategy_message_no_legs_groups = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message_no_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Request Create Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_create_strategy_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Cancel Request Message No Quote Entries Group: noQuoteEntries

ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group = {}

-- Size: Quote Cancel Request Message No Quote Entries Group
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.size =
  ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.underlying_security_id.size + 
  ice_icefutures_bgw_sbe_v7_0.underlying_product.size

-- Display: Quote Cancel Request Message No Quote Entries Group
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancel Request Message No Quote Entries Group
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.fields = function(buffer, offset, packet, parent, quote_cancel_request_message_no_quote_entries_group_index)
  local index = offset

  -- Implicit Quote Cancel Request Message No Quote Entries Group Index
  if quote_cancel_request_message_no_quote_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message_no_quote_entries_group_index, quote_cancel_request_message_no_quote_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Underlying Symbol Optional: int32NULL
  index, underlying_symbol_optional = ice_icefutures_bgw_sbe_v7_0.underlying_symbol_optional.dissect(buffer, index, packet, parent)

  -- Underlying Security Id: int32NULL
  index, underlying_security_id = ice_icefutures_bgw_sbe_v7_0.underlying_security_id.dissect(buffer, index, packet, parent)

  -- Underlying Product: int32NULL
  index, underlying_product = ice_icefutures_bgw_sbe_v7_0.underlying_product.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Cancel Request Message No Quote Entries Group
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.dissect = function(buffer, offset, packet, parent, quote_cancel_request_message_no_quote_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message_no_quote_entries_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.fields(buffer, offset, packet, parent, quote_cancel_request_message_no_quote_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.fields(buffer, offset, packet, parent, quote_cancel_request_message_no_quote_entries_group_index)
  end
end

-- ***********************************************************************
-- Quote Cancel Request Message No Quote Entries Groups: noQuoteEntries Block

ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups = {}

-- Calculate size of: Quote Cancel Request Message No Quote Entries Groups
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local quote_cancel_request_message_no_quote_entries_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + quote_cancel_request_message_no_quote_entries_group_count * 12

  return index
end

-- Display: Quote Cancel Request Message No Quote Entries Groups
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancel Request Message No Quote Entries Groups
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Quote Cancel Request Message No Quote Entries Group
  for quote_cancel_request_message_no_quote_entries_group_index = 1, num_in_group do
    index, quote_cancel_request_message_no_quote_entries_group = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_group.dissect(buffer, index, packet, parent, quote_cancel_request_message_no_quote_entries_group_index)
  end

  return index
end

-- Dissect: Quote Cancel Request Message No Quote Entries Groups
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message_no_quote_entries_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Cancel Request Message

ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message = {}

-- Calculate size of: Quote Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.quote_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.originator_user_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.size(buffer, offset + index)

  return index
end

-- Display: Quote Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Id: int64
  index, quote_id = ice_icefutures_bgw_sbe_v7_0.quote_id.dissect(buffer, index, packet, parent)

  -- Quote Cancel Type: QuoteCancelTypeEnum
  index, quote_cancel_type = ice_icefutures_bgw_sbe_v7_0.quote_cancel_type.dissect(buffer, index, packet, parent)

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Quote Cancel Request Message No Quote Entries Groups: Struct of 2 fields
  index, quote_cancel_request_message_no_quote_entries_groups = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message_no_quote_entries_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_cancel_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Request Message No Quote Sets Group: noQuoteSets

ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group = {}

-- Size: Mass Quote Request Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.size =
  ice_icefutures_bgw_sbe_v7_0.quote_set_id.size + 
  ice_icefutures_bgw_sbe_v7_0.underlying_symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.quote_entry_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.bid_px.size + 
  ice_icefutures_bgw_sbe_v7_0.offer_px.size + 
  ice_icefutures_bgw_sbe_v7_0.bid_sz.size + 
  ice_icefutures_bgw_sbe_v7_0.offer_sz.size

-- Display: Mass Quote Request Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Request Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.fields = function(buffer, offset, packet, parent, mass_quote_request_message_no_quote_sets_group_index)
  local index = offset

  -- Implicit Mass Quote Request Message No Quote Sets Group Index
  if mass_quote_request_message_no_quote_sets_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message_no_quote_sets_group_index, mass_quote_request_message_no_quote_sets_group_index)
    tree.set_generated(iteration)
  end

  -- Quote Set Id: int32
  index, quote_set_id = ice_icefutures_bgw_sbe_v7_0.quote_set_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: int32
  index, underlying_symbol = ice_icefutures_bgw_sbe_v7_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Quote Entry Id: int32
  index, quote_entry_id = ice_icefutures_bgw_sbe_v7_0.quote_entry_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Bid Px: Decimal9
  index, bid_px = ice_icefutures_bgw_sbe_v7_0.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Px: Decimal9
  index, offer_px = ice_icefutures_bgw_sbe_v7_0.offer_px.dissect(buffer, index, packet, parent)

  -- Bid Sz: Decimal9
  index, bid_sz = ice_icefutures_bgw_sbe_v7_0.bid_sz.dissect(buffer, index, packet, parent)

  -- Offer Sz: Decimal9
  index, offer_sz = ice_icefutures_bgw_sbe_v7_0.offer_sz.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Request Message No Quote Sets Group
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.dissect = function(buffer, offset, packet, parent, mass_quote_request_message_no_quote_sets_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message_no_quote_sets_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.fields(buffer, offset, packet, parent, mass_quote_request_message_no_quote_sets_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.fields(buffer, offset, packet, parent, mass_quote_request_message_no_quote_sets_group_index)
  end
end

-- ***********************************************************************
-- Mass Quote Request Message No Quote Sets Groups: noQuoteSets Block

ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups = {}

-- Calculate size of: Mass Quote Request Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_request_message_no_quote_sets_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_request_message_no_quote_sets_group_count * 48

  return index
end

-- Display: Mass Quote Request Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Request Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Request Message No Quote Sets Group
  for mass_quote_request_message_no_quote_sets_group_index = 1, num_in_group do
    index, mass_quote_request_message_no_quote_sets_group = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_group.dissect(buffer, index, packet, parent, mass_quote_request_message_no_quote_sets_group_index)
  end

  return index
end

-- Dissect: Mass Quote Request Message No Quote Sets Groups
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message_no_quote_sets_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Quote Request Message

ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message = {}

-- Calculate size of: Mass Quote Request Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.quote_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.size

  index = index + ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.size

  index = index + ice_icefutures_bgw_sbe_v7_0.originator_user_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size

  index = index + ice_icefutures_bgw_sbe_v7_0.trading_capacity.size

  index = index + ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size

  index = index + ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size

  index = index + ice_icefutures_bgw_sbe_v7_0.investment_decision.size

  index = index + ice_icefutures_bgw_sbe_v7_0.execution_decision.size

  index = index + ice_icefutures_bgw_sbe_v7_0.client_id_code.size

  index = index + ice_icefutures_bgw_sbe_v7_0.mifid_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.size(buffer, offset + index)

  return index
end

-- Display: Mass Quote Request Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Request Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Id: int64
  index, quote_id = ice_icefutures_bgw_sbe_v7_0.quote_id.dissect(buffer, index, packet, parent)

  -- Risk Protection Reset: BooleanEnumNULL
  index, risk_protection_reset = ice_icefutures_bgw_sbe_v7_0.risk_protection_reset.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: int64NULL
  index, self_match_prevention_id = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Instruction: SelfMatchPreventionInstructionEnumNULL
  index, self_match_prevention_instruction = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.dissect(buffer, index, packet, parent)

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Direct Electronic Access: BooleanEnumNULL
  index, direct_electronic_access = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityEnumNULL
  index, trading_capacity = ice_icefutures_bgw_sbe_v7_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Liquidity Provision: BooleanEnumNULL
  index, liquidity_provision = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.dissect(buffer, index, packet, parent)

  -- Commodity Deriv Indicator: BooleanEnumNULL
  index, commodity_deriv_indicator = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.dissect(buffer, index, packet, parent)

  -- Investment Decision: int64NULL
  index, investment_decision = ice_icefutures_bgw_sbe_v7_0.investment_decision.dissect(buffer, index, packet, parent)

  -- Execution Decision: int64NULL
  index, execution_decision = ice_icefutures_bgw_sbe_v7_0.execution_decision.dissect(buffer, index, packet, parent)

  -- Client Id Code: int64NULL
  index, client_id_code = ice_icefutures_bgw_sbe_v7_0.client_id_code.dissect(buffer, index, packet, parent)

  -- Mifid Id: int64NULL
  index, mifid_id = ice_icefutures_bgw_sbe_v7_0.mifid_id.dissect(buffer, index, packet, parent)

  -- Mass Quote Request Message No Quote Sets Groups: Struct of 2 fields
  index, mass_quote_request_message_no_quote_sets_groups = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message_no_quote_sets_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Request Message
ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.mass_quote_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Mass Cancel Request Message

ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message = {}

-- Size: Order Mass Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.side_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.price_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.size + 
  ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.size

-- Display: Order Mass Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Ord Type Optional: OrderTypeEnumNULL
  index, ord_type_optional = ice_icefutures_bgw_sbe_v7_0.ord_type_optional.dissect(buffer, index, packet, parent)

  -- Side Optional: SideEnumNULL
  index, side_optional = ice_icefutures_bgw_sbe_v7_0.side_optional.dissect(buffer, index, packet, parent)

  -- Symbol Optional: int32NULL
  index, symbol_optional = ice_icefutures_bgw_sbe_v7_0.symbol_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Market Type I D Optional: int32NULL
  index, market_type_i_d_optional = ice_icefutures_bgw_sbe_v7_0.market_type_i_d_optional.dissect(buffer, index, packet, parent)

  -- Price Optional: Decimal9NULL
  index, price_optional = ice_icefutures_bgw_sbe_v7_0.price_optional.dissect(buffer, index, packet, parent)

  -- Mass Cancel Request Type: MassCancelRequestTypeEnum
  index, mass_cancel_request_type = ice_icefutures_bgw_sbe_v7_0.mass_cancel_request_type.dissect(buffer, index, packet, parent)

  -- Time In Force Optional: TimeInForceEnumNULL
  index, time_in_force_optional = ice_icefutures_bgw_sbe_v7_0.time_in_force_optional.dissect(buffer, index, packet, parent)

  -- On Behalf Of Sub I D Optional: string41NULL
  index, on_behalf_of_sub_i_d_optional = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_i_d_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Mass Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.order_mass_cancel_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Cross Request Message No Legs Group: noLegs

ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group = {}

-- Size: New Order Cross Request Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.size =
  ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_price.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_security_type.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_memo_field.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_security_id.size

-- Display: New Order Cross Request Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Request Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.fields = function(buffer, offset, packet, parent, new_order_cross_request_message_no_legs_group_index)
  local index = offset

  -- Implicit New Order Cross Request Message No Legs Group Index
  if new_order_cross_request_message_no_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_legs_group_index, new_order_cross_request_message_no_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol Optional: int32NULL
  index, leg_symbol_optional = ice_icefutures_bgw_sbe_v7_0.leg_symbol_optional.dissect(buffer, index, packet, parent)

  -- Leg Security Id Source: int8NULL
  index, leg_security_id_source = ice_icefutures_bgw_sbe_v7_0.leg_security_id_source.dissect(buffer, index, packet, parent)

  -- Leg Opt Attribute: int32NULL
  index, leg_opt_attribute = ice_icefutures_bgw_sbe_v7_0.leg_opt_attribute.dissect(buffer, index, packet, parent)

  -- Leg Qty: Decimal9NULL
  index, leg_qty = ice_icefutures_bgw_sbe_v7_0.leg_qty.dissect(buffer, index, packet, parent)

  -- Leg Price: Decimal9NULL
  index, leg_price = ice_icefutures_bgw_sbe_v7_0.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Security Type: SecurityTypeEnum
  index, leg_security_type = ice_icefutures_bgw_sbe_v7_0.leg_security_type.dissect(buffer, index, packet, parent)

  -- Leg Memo Field: string12NULL
  index, leg_memo_field = ice_icefutures_bgw_sbe_v7_0.leg_memo_field.dissect(buffer, index, packet, parent)

  -- Leg Security Id: string75NULL
  index, leg_security_id = ice_icefutures_bgw_sbe_v7_0.leg_security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Cross Request Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.dissect = function(buffer, offset, packet, parent, new_order_cross_request_message_no_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_legs_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.fields(buffer, offset, packet, parent, new_order_cross_request_message_no_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.fields(buffer, offset, packet, parent, new_order_cross_request_message_no_legs_group_index)
  end
end

-- ***********************************************************************
-- New Order Cross Request Message No Legs Groups: noLegs Block

ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups = {}

-- Calculate size of: New Order Cross Request Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local new_order_cross_request_message_no_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + new_order_cross_request_message_no_legs_group_count * 113

  return index
end

-- Display: New Order Cross Request Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Request Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: New Order Cross Request Message No Legs Group
  for new_order_cross_request_message_no_legs_group_index = 1, num_in_group do
    index, new_order_cross_request_message_no_legs_group = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_group.dissect(buffer, index, packet, parent, new_order_cross_request_message_no_legs_group_index)
  end

  return index
end

-- Dissect: New Order Cross Request Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_legs_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Cross Request Message No Sides Group: noSides

ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group = {}

-- Size: New Order Cross Request Message No Sides Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.size =
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_firm.size + 
  ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size + 
  ice_icefutures_bgw_sbe_v7_0.trading_capacity.size + 
  ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size + 
  ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.investment_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.execution_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.client_id_code.size + 
  ice_icefutures_bgw_sbe_v7_0.mifid_id.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.size + 
  ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.position_effect.size + 
  ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_account.size + 
  ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size + 
  ice_icefutures_bgw_sbe_v7_0.allocation_account.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.size

-- Display: New Order Cross Request Message No Sides Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Request Message No Sides Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.fields = function(buffer, offset, packet, parent, new_order_cross_request_message_no_sides_group_index)
  local index = offset

  -- Implicit New Order Cross Request Message No Sides Group Index
  if new_order_cross_request_message_no_sides_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_sides_group_index, new_order_cross_request_message_no_sides_group_index)
    tree.set_generated(iteration)
  end

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Give Up Clearing Firm: int32NULL
  index, give_up_clearing_firm = ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Firm: int32
  index, clearing_firm = ice_icefutures_bgw_sbe_v7_0.clearing_firm.dissect(buffer, index, packet, parent)

  -- Direct Electronic Access: BooleanEnumNULL
  index, direct_electronic_access = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityEnumNULL
  index, trading_capacity = ice_icefutures_bgw_sbe_v7_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Liquidity Provision: BooleanEnumNULL
  index, liquidity_provision = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.dissect(buffer, index, packet, parent)

  -- Commodity Deriv Indicator: BooleanEnumNULL
  index, commodity_deriv_indicator = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.dissect(buffer, index, packet, parent)

  -- Investment Decision: int64NULL
  index, investment_decision = ice_icefutures_bgw_sbe_v7_0.investment_decision.dissect(buffer, index, packet, parent)

  -- Execution Decision: int64NULL
  index, execution_decision = ice_icefutures_bgw_sbe_v7_0.execution_decision.dissect(buffer, index, packet, parent)

  -- Client Id Code: int64NULL
  index, client_id_code = ice_icefutures_bgw_sbe_v7_0.client_id_code.dissect(buffer, index, packet, parent)

  -- Mifid Id: int64NULL
  index, mifid_id = ice_icefutures_bgw_sbe_v7_0.mifid_id.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: int64NULL
  index, self_match_prevention_id = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Instruction: SelfMatchPreventionInstructionEnumNULL
  index, self_match_prevention_instruction = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: BooleanEnumNULL
  index, manual_order_indicator = ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: CustOrderHandlingInstEnumNULL
  index, cust_order_handling_inst = ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Position Effect: PositionEffectEnumNULL
  index, position_effect = ice_icefutures_bgw_sbe_v7_0.position_effect.dissect(buffer, index, packet, parent)

  -- Alloc Handl Inst: AllocHandlInstEnumNULL
  index, alloc_handl_inst = ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.dissect(buffer, index, packet, parent)

  -- Clearing Account: string14
  index, clearing_account = ice_icefutures_bgw_sbe_v7_0.clearing_account.dissect(buffer, index, packet, parent)

  -- Customer Account Ref Id: string12NULL
  index, customer_account_ref_id = ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  -- Allocation Account: string20NULL
  index, allocation_account = ice_icefutures_bgw_sbe_v7_0.allocation_account.dissect(buffer, index, packet, parent)

  -- On Behalf Of Comp Id: string41NULL
  index, on_behalf_of_comp_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Sub Id: string41
  index, on_behalf_of_sub_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Location Id: string41
  index, on_behalf_of_location_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Cross Request Message No Sides Group
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.dissect = function(buffer, offset, packet, parent, new_order_cross_request_message_no_sides_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_sides_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.fields(buffer, offset, packet, parent, new_order_cross_request_message_no_sides_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.fields(buffer, offset, packet, parent, new_order_cross_request_message_no_sides_group_index)
  end
end

-- ***********************************************************************
-- New Order Cross Request Message No Sides Groups: noSides Block

ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups = {}

-- Calculate size of: New Order Cross Request Message No Sides Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local new_order_cross_request_message_no_sides_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + new_order_cross_request_message_no_sides_group_count * 265

  return index
end

-- Display: New Order Cross Request Message No Sides Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Request Message No Sides Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: New Order Cross Request Message No Sides Group
  for new_order_cross_request_message_no_sides_group_index = 1, num_in_group do
    index, new_order_cross_request_message_no_sides_group = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_group.dissect(buffer, index, packet, parent, new_order_cross_request_message_no_sides_group_index)
  end

  return index
end

-- Dissect: New Order Cross Request Message No Sides Groups
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message_no_sides_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Cross Request Message

ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message = {}

-- Calculate size of: New Order Cross Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.order_qty.size

  index = index + ice_icefutures_bgw_sbe_v7_0.symbol.size

  index = index + ice_icefutures_bgw_sbe_v7_0.originator_user_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.ord_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.cross_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.cross_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.trade_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.exec_inst.size

  index = index + ice_icefutures_bgw_sbe_v7_0.price_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.bypass_mqr.size

  index = index + ice_icefutures_bgw_sbe_v7_0.hedge_only.size

  index = index + ice_icefutures_bgw_sbe_v7_0.benchmark_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.time_in_force.size

  index = index + ice_icefutures_bgw_sbe_v7_0.transact_details.size

  index = index + ice_icefutures_bgw_sbe_v7_0.transact_time.size

  index = index + ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: New Order Cross Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: Decimal9
  index, price = ice_icefutures_bgw_sbe_v7_0.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Decimal9
  index, order_qty = ice_icefutures_bgw_sbe_v7_0.order_qty.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Cross Id: int64
  index, cross_id = ice_icefutures_bgw_sbe_v7_0.cross_id.dissect(buffer, index, packet, parent)

  -- Cross Type: CrossTypeEnum
  index, cross_type = ice_icefutures_bgw_sbe_v7_0.cross_type.dissect(buffer, index, packet, parent)

  -- Trade Type: string3NULL
  index, trade_type = ice_icefutures_bgw_sbe_v7_0.trade_type.dissect(buffer, index, packet, parent)

  -- Exec Inst: ExecInstEnumNULL
  index, exec_inst = ice_icefutures_bgw_sbe_v7_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Price Type: PriceTypeEnumNULL
  index, price_type = ice_icefutures_bgw_sbe_v7_0.price_type.dissect(buffer, index, packet, parent)

  -- Bypass Mqr: BooleanEnumNULL
  index, bypass_mqr = ice_icefutures_bgw_sbe_v7_0.bypass_mqr.dissect(buffer, index, packet, parent)

  -- Hedge Only: BooleanEnumNULL
  index, hedge_only = ice_icefutures_bgw_sbe_v7_0.hedge_only.dissect(buffer, index, packet, parent)

  -- Benchmark Price: Decimal9NULL
  index, benchmark_price = ice_icefutures_bgw_sbe_v7_0.benchmark_price.dissect(buffer, index, packet, parent)

  -- Bench Mark Price Type: BenchmarkPriceTypeEnumNULL
  index, bench_mark_price_type = ice_icefutures_bgw_sbe_v7_0.bench_mark_price_type.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceEnum
  index, time_in_force = ice_icefutures_bgw_sbe_v7_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Transact Details: string100NULL
  index, transact_details = ice_icefutures_bgw_sbe_v7_0.transact_details.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = ice_icefutures_bgw_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- New Order Cross Request Message No Sides Groups: Struct of 2 fields
  index, new_order_cross_request_message_no_sides_groups = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_sides_groups.dissect(buffer, index, packet, parent)

  -- New Order Cross Request Message No Legs Groups: Struct of 2 fields
  index, new_order_cross_request_message_no_legs_groups = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message_no_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Cross Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_cross_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Request Message

ice_icefutures_bgw_sbe_v7_0.quote_request_message = {}

-- Size: Quote Request Message
ice_icefutures_bgw_sbe_v7_0.quote_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.side_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.order_qty_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.rfq_req_id.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.size

-- Display: Quote Request Message
ice_icefutures_bgw_sbe_v7_0.quote_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request Message
ice_icefutures_bgw_sbe_v7_0.quote_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Side Optional: SideEnumNULL
  index, side_optional = ice_icefutures_bgw_sbe_v7_0.side_optional.dissect(buffer, index, packet, parent)

  -- Order Qty Optional: Decimal9NULL
  index, order_qty_optional = ice_icefutures_bgw_sbe_v7_0.order_qty_optional.dissect(buffer, index, packet, parent)

  -- Rfq Req Id: int64
  index, rfq_req_id = ice_icefutures_bgw_sbe_v7_0.rfq_req_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm Optional: int32NULL
  index, clearing_firm_optional = ice_icefutures_bgw_sbe_v7_0.clearing_firm_optional.dissect(buffer, index, packet, parent)

  -- Clearing Account Optional: string14NULL
  index, clearing_account_optional = ice_icefutures_bgw_sbe_v7_0.clearing_account_optional.dissect(buffer, index, packet, parent)

  -- On Behalf Of Comp Id: string41NULL
  index, on_behalf_of_comp_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Sub Id: string41
  index, on_behalf_of_sub_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Location Id: string41
  index, on_behalf_of_location_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Request Message
ice_icefutures_bgw_sbe_v7_0.quote_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.quote_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.quote_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.quote_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.quote_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Request Message

ice_icefutures_bgw_sbe_v7_0.cancel_request_message = {}

-- Size: Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size

-- Display: Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int64
  index, orig_cl_ord_id = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cancel_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Replace Request Message

ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message = {}

-- Size: Cancel Replace Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.price_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.order_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.time_in_force.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type.size + 
  ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.max_show.size + 
  ice_icefutures_bgw_sbe_v7_0.stop_px.size + 
  ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_firm.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.size + 
  ice_icefutures_bgw_sbe_v7_0.expire_date.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size + 
  ice_icefutures_bgw_sbe_v7_0.trading_capacity.size + 
  ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size + 
  ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.investment_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.execution_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.client_id_code.size + 
  ice_icefutures_bgw_sbe_v7_0.mifid_id.size + 
  ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.price_type.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_account.size + 
  ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size + 
  ice_icefutures_bgw_sbe_v7_0.allocation_account.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.size

-- Display: Cancel Replace Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Replace Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Optional: Decimal9NULL
  index, price_optional = ice_icefutures_bgw_sbe_v7_0.price_optional.dissect(buffer, index, packet, parent)

  -- Order Qty: Decimal9
  index, order_qty = ice_icefutures_bgw_sbe_v7_0.order_qty.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceEnum
  index, time_in_force = ice_icefutures_bgw_sbe_v7_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: BooleanEnumNULL
  index, manual_order_indicator = ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int64
  index, orig_cl_ord_id = ice_icefutures_bgw_sbe_v7_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Max Show: Decimal9NULL
  index, max_show = ice_icefutures_bgw_sbe_v7_0.max_show.dissect(buffer, index, packet, parent)

  -- Stop Px: Decimal9NULL
  index, stop_px = ice_icefutures_bgw_sbe_v7_0.stop_px.dissect(buffer, index, packet, parent)

  -- Give Up Clearing Firm: int32NULL
  index, give_up_clearing_firm = ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Firm: int32
  index, clearing_firm = ice_icefutures_bgw_sbe_v7_0.clearing_firm.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: int64NULL
  index, self_match_prevention_id = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Expire Date: UTCDateOnlyNULL
  index, expire_date = ice_icefutures_bgw_sbe_v7_0.expire_date.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Instruction: SelfMatchPreventionInstructionEnumNULL
  index, self_match_prevention_instruction = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.dissect(buffer, index, packet, parent)

  -- Exec Inst: ExecInstEnumNULL
  index, exec_inst = ice_icefutures_bgw_sbe_v7_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Direct Electronic Access: BooleanEnumNULL
  index, direct_electronic_access = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityEnumNULL
  index, trading_capacity = ice_icefutures_bgw_sbe_v7_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Liquidity Provision: BooleanEnumNULL
  index, liquidity_provision = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.dissect(buffer, index, packet, parent)

  -- Commodity Deriv Indicator: BooleanEnumNULL
  index, commodity_deriv_indicator = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.dissect(buffer, index, packet, parent)

  -- Investment Decision: int64NULL
  index, investment_decision = ice_icefutures_bgw_sbe_v7_0.investment_decision.dissect(buffer, index, packet, parent)

  -- Execution Decision: int64NULL
  index, execution_decision = ice_icefutures_bgw_sbe_v7_0.execution_decision.dissect(buffer, index, packet, parent)

  -- Client Id Code: int64NULL
  index, client_id_code = ice_icefutures_bgw_sbe_v7_0.client_id_code.dissect(buffer, index, packet, parent)

  -- Mifid Id: int64NULL
  index, mifid_id = ice_icefutures_bgw_sbe_v7_0.mifid_id.dissect(buffer, index, packet, parent)

  -- Alloc Handl Inst: AllocHandlInstEnumNULL
  index, alloc_handl_inst = ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.dissect(buffer, index, packet, parent)

  -- Price Type: PriceTypeEnumNULL
  index, price_type = ice_icefutures_bgw_sbe_v7_0.price_type.dissect(buffer, index, packet, parent)

  -- Clearing Account: string14
  index, clearing_account = ice_icefutures_bgw_sbe_v7_0.clearing_account.dissect(buffer, index, packet, parent)

  -- Customer Account Ref Id: string12NULL
  index, customer_account_ref_id = ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  -- Allocation Account: string20NULL
  index, allocation_account = ice_icefutures_bgw_sbe_v7_0.allocation_account.dissect(buffer, index, packet, parent)

  -- On Behalf Of Comp Id: string41NULL
  index, on_behalf_of_comp_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Sub Id: string41
  index, on_behalf_of_sub_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Location Id: string41
  index, on_behalf_of_location_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Replace Request Message
ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cancel_replace_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Request Message

ice_icefutures_bgw_sbe_v7_0.new_order_request_message = {}

-- Size: New Order Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.price_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.order_qty.size + 
  ice_icefutures_bgw_sbe_v7_0.symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.time_in_force.size + 
  ice_icefutures_bgw_sbe_v7_0.side.size + 
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.ord_type.size + 
  ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.cl_ord_id.size + 
  ice_icefutures_bgw_sbe_v7_0.max_show.size + 
  ice_icefutures_bgw_sbe_v7_0.stop_px.size + 
  ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_firm.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.size + 
  ice_icefutures_bgw_sbe_v7_0.expire_date.size + 
  ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.size + 
  ice_icefutures_bgw_sbe_v7_0.exec_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size + 
  ice_icefutures_bgw_sbe_v7_0.trading_capacity.size + 
  ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size + 
  ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.investment_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.execution_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.client_id_code.size + 
  ice_icefutures_bgw_sbe_v7_0.mifid_id.size + 
  ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.position_effect.size + 
  ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.size + 
  ice_icefutures_bgw_sbe_v7_0.price_type.size + 
  ice_icefutures_bgw_sbe_v7_0.clearing_account.size + 
  ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.size + 
  ice_icefutures_bgw_sbe_v7_0.memo.size + 
  ice_icefutures_bgw_sbe_v7_0.allocation_account.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.size + 
  ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.size

-- Display: New Order Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Optional: Decimal9NULL
  index, price_optional = ice_icefutures_bgw_sbe_v7_0.price_optional.dissect(buffer, index, packet, parent)

  -- Order Qty: Decimal9
  index, order_qty = ice_icefutures_bgw_sbe_v7_0.order_qty.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceEnum
  index, time_in_force = ice_icefutures_bgw_sbe_v7_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Side: SideEnum
  index, side = ice_icefutures_bgw_sbe_v7_0.side.dissect(buffer, index, packet, parent)

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Ord Type: OrderTypeEnum
  index, ord_type = ice_icefutures_bgw_sbe_v7_0.ord_type.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: BooleanEnumNULL
  index, manual_order_indicator = ice_icefutures_bgw_sbe_v7_0.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int64
  index, cl_ord_id = ice_icefutures_bgw_sbe_v7_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Max Show: Decimal9NULL
  index, max_show = ice_icefutures_bgw_sbe_v7_0.max_show.dissect(buffer, index, packet, parent)

  -- Stop Px: Decimal9NULL
  index, stop_px = ice_icefutures_bgw_sbe_v7_0.stop_px.dissect(buffer, index, packet, parent)

  -- Give Up Clearing Firm: int32NULL
  index, give_up_clearing_firm = ice_icefutures_bgw_sbe_v7_0.give_up_clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Firm: int32
  index, clearing_firm = ice_icefutures_bgw_sbe_v7_0.clearing_firm.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: int64NULL
  index, self_match_prevention_id = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Expire Date: UTCDateOnlyNULL
  index, expire_date = ice_icefutures_bgw_sbe_v7_0.expire_date.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Instruction: SelfMatchPreventionInstructionEnumNULL
  index, self_match_prevention_instruction = ice_icefutures_bgw_sbe_v7_0.self_match_prevention_instruction.dissect(buffer, index, packet, parent)

  -- Exec Inst: ExecInstEnumNULL
  index, exec_inst = ice_icefutures_bgw_sbe_v7_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Direct Electronic Access: BooleanEnumNULL
  index, direct_electronic_access = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityEnumNULL
  index, trading_capacity = ice_icefutures_bgw_sbe_v7_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Liquidity Provision: BooleanEnumNULL
  index, liquidity_provision = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.dissect(buffer, index, packet, parent)

  -- Commodity Deriv Indicator: BooleanEnumNULL
  index, commodity_deriv_indicator = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.dissect(buffer, index, packet, parent)

  -- Investment Decision: int64NULL
  index, investment_decision = ice_icefutures_bgw_sbe_v7_0.investment_decision.dissect(buffer, index, packet, parent)

  -- Execution Decision: int64NULL
  index, execution_decision = ice_icefutures_bgw_sbe_v7_0.execution_decision.dissect(buffer, index, packet, parent)

  -- Client Id Code: int64NULL
  index, client_id_code = ice_icefutures_bgw_sbe_v7_0.client_id_code.dissect(buffer, index, packet, parent)

  -- Mifid Id: int64NULL
  index, mifid_id = ice_icefutures_bgw_sbe_v7_0.mifid_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: CustOrderHandlingInstEnumNULL
  index, cust_order_handling_inst = ice_icefutures_bgw_sbe_v7_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Position Effect: PositionEffectEnumNULL
  index, position_effect = ice_icefutures_bgw_sbe_v7_0.position_effect.dissect(buffer, index, packet, parent)

  -- Alloc Handl Inst: AllocHandlInstEnumNULL
  index, alloc_handl_inst = ice_icefutures_bgw_sbe_v7_0.alloc_handl_inst.dissect(buffer, index, packet, parent)

  -- Price Type: PriceTypeEnumNULL
  index, price_type = ice_icefutures_bgw_sbe_v7_0.price_type.dissect(buffer, index, packet, parent)

  -- Clearing Account: string14
  index, clearing_account = ice_icefutures_bgw_sbe_v7_0.clearing_account.dissect(buffer, index, packet, parent)

  -- Customer Account Ref Id: string12NULL
  index, customer_account_ref_id = ice_icefutures_bgw_sbe_v7_0.customer_account_ref_id.dissect(buffer, index, packet, parent)

  -- Memo: string30NULL
  index, memo = ice_icefutures_bgw_sbe_v7_0.memo.dissect(buffer, index, packet, parent)

  -- Allocation Account: string20NULL
  index, allocation_account = ice_icefutures_bgw_sbe_v7_0.allocation_account.dissect(buffer, index, packet, parent)

  -- On Behalf Of Comp Id: string41NULL
  index, on_behalf_of_comp_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_comp_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Sub Id: string41
  index, on_behalf_of_sub_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_sub_id.dissect(buffer, index, packet, parent)

  -- On Behalf Of Location Id: string41
  index, on_behalf_of_location_id = ice_icefutures_bgw_sbe_v7_0.on_behalf_of_location_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Request Message
ice_icefutures_bgw_sbe_v7_0.new_order_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.new_order_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.new_order_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.new_order_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.new_order_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trader Logout Report Message

ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message = {}

-- Size: Trader Logout Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Trader Logout Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trader Logout Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trader Logout Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logout_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trader Logout Request Message

ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message = {}

-- Size: Trader Logout Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size

-- Display: Trader Logout Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trader Logout Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trader Logout Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logout_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trader Logon Report Message

ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message = {}

-- Size: Trader Logon Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.client_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Trader Logon Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trader Logon Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Client Id: int32
  index, client_id = ice_icefutures_bgw_sbe_v7_0.client_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trader Logon Report Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logon_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trader Logon Request Message

ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message = {}

-- Size: Trader Logon Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.originator_user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.size + 
  ice_icefutures_bgw_sbe_v7_0.trading_capacity.size + 
  ice_icefutures_bgw_sbe_v7_0.liquidity_provision.size + 
  ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.size + 
  ice_icefutures_bgw_sbe_v7_0.investment_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.execution_decision.size + 
  ice_icefutures_bgw_sbe_v7_0.client_id_code.size + 
  ice_icefutures_bgw_sbe_v7_0.mifid_id.size + 
  ice_icefutures_bgw_sbe_v7_0.raw_data.size

-- Display: Trader Logon Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trader Logon Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Originator User Id: string20
  index, originator_user_id = ice_icefutures_bgw_sbe_v7_0.originator_user_id.dissect(buffer, index, packet, parent)

  -- Direct Electronic Access: BooleanEnumNULL
  index, direct_electronic_access = ice_icefutures_bgw_sbe_v7_0.direct_electronic_access.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityEnumNULL
  index, trading_capacity = ice_icefutures_bgw_sbe_v7_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Liquidity Provision: BooleanEnumNULL
  index, liquidity_provision = ice_icefutures_bgw_sbe_v7_0.liquidity_provision.dissect(buffer, index, packet, parent)

  -- Commodity Deriv Indicator: BooleanEnumNULL
  index, commodity_deriv_indicator = ice_icefutures_bgw_sbe_v7_0.commodity_deriv_indicator.dissect(buffer, index, packet, parent)

  -- Investment Decision: int64NULL
  index, investment_decision = ice_icefutures_bgw_sbe_v7_0.investment_decision.dissect(buffer, index, packet, parent)

  -- Execution Decision: int64NULL
  index, execution_decision = ice_icefutures_bgw_sbe_v7_0.execution_decision.dissect(buffer, index, packet, parent)

  -- Client Id Code: int64NULL
  index, client_id_code = ice_icefutures_bgw_sbe_v7_0.client_id_code.dissect(buffer, index, packet, parent)

  -- Mifid Id: int64NULL
  index, mifid_id = ice_icefutures_bgw_sbe_v7_0.mifid_id.dissect(buffer, index, packet, parent)

  -- Raw Data: string50
  index, raw_data = ice_icefutures_bgw_sbe_v7_0.raw_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trader Logon Request Message
ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.trader_logon_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- I P Report Message No Users Group: noUsers

ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group = {}

-- Size: I P Report Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.size =
  ice_icefutures_bgw_sbe_v7_0.user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.success.size + 
  ice_icefutures_bgw_sbe_v7_0.ip_address.size + 
  ice_icefutures_bgw_sbe_v7_0.port.size + 
  ice_icefutures_bgw_sbe_v7_0.ip_session_token.size

-- Display: I P Report Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: I P Report Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.fields = function(buffer, offset, packet, parent, i_p_report_message_no_users_group_index)
  local index = offset

  -- Implicit I P Report Message No Users Group Index
  if i_p_report_message_no_users_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_report_message_no_users_group_index, i_p_report_message_no_users_group_index)
    tree.set_generated(iteration)
  end

  -- User Id: string20
  index, user_id = ice_icefutures_bgw_sbe_v7_0.user_id.dissect(buffer, index, packet, parent)

  -- Success: BooleanEnumNULL
  index, success = ice_icefutures_bgw_sbe_v7_0.success.dissect(buffer, index, packet, parent)

  -- Ip Address: string15NULL
  index, ip_address = ice_icefutures_bgw_sbe_v7_0.ip_address.dissect(buffer, index, packet, parent)

  -- Port: int16NULL
  index, port = ice_icefutures_bgw_sbe_v7_0.port.dissect(buffer, index, packet, parent)

  -- Ip Session Token: string50NULL
  index, ip_session_token = ice_icefutures_bgw_sbe_v7_0.ip_session_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: I P Report Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.dissect = function(buffer, offset, packet, parent, i_p_report_message_no_users_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_report_message_no_users_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.fields(buffer, offset, packet, parent, i_p_report_message_no_users_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.fields(buffer, offset, packet, parent, i_p_report_message_no_users_group_index)
  end
end

-- ***********************************************************************
-- I P Report Message No Users Groups: noUsers Block

ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups = {}

-- Calculate size of: I P Report Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local i_p_report_message_no_users_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + i_p_report_message_no_users_group_count * 88

  return index
end

-- Display: I P Report Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: I P Report Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: I P Report Message No Users Group
  for i_p_report_message_no_users_group_index = 1, num_in_group do
    index, i_p_report_message_no_users_group = ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_group.dissect(buffer, index, packet, parent, i_p_report_message_no_users_group_index)
  end

  return index
end

-- Dissect: I P Report Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_report_message_no_users_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ip Report Message

ice_icefutures_bgw_sbe_v7_0.ip_report_message = {}

-- Calculate size of: Ip Report Message
ice_icefutures_bgw_sbe_v7_0.ip_report_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.exchange_code.size

  index = index + ice_icefutures_bgw_sbe_v7_0.text.size

  index = index + ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.size(buffer, offset + index)

  return index
end

-- Display: Ip Report Message
ice_icefutures_bgw_sbe_v7_0.ip_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ip Report Message
ice_icefutures_bgw_sbe_v7_0.ip_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  -- I P Report Message No Users Groups: Struct of 2 fields
  index, i_p_report_message_no_users_groups = ice_icefutures_bgw_sbe_v7_0.i_p_report_message_no_users_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ip Report Message
ice_icefutures_bgw_sbe_v7_0.ip_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.ip_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.ip_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.ip_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- I P Request Message No Users Group: noUsers

ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group = {}

-- Size: I P Request Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.size =
  ice_icefutures_bgw_sbe_v7_0.user_id.size

-- Display: I P Request Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: I P Request Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.fields = function(buffer, offset, packet, parent, i_p_request_message_no_users_group_index)
  local index = offset

  -- Implicit I P Request Message No Users Group Index
  if i_p_request_message_no_users_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_request_message_no_users_group_index, i_p_request_message_no_users_group_index)
    tree.set_generated(iteration)
  end

  -- User Id: string20
  index, user_id = ice_icefutures_bgw_sbe_v7_0.user_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: I P Request Message No Users Group
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.dissect = function(buffer, offset, packet, parent, i_p_request_message_no_users_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_request_message_no_users_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.fields(buffer, offset, packet, parent, i_p_request_message_no_users_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.fields(buffer, offset, packet, parent, i_p_request_message_no_users_group_index)
  end
end

-- ***********************************************************************
-- I P Request Message No Users Groups: noUsers Block

ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups = {}

-- Calculate size of: I P Request Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local i_p_request_message_no_users_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + i_p_request_message_no_users_group_count * 20

  return index
end

-- Display: I P Request Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: I P Request Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: I P Request Message No Users Group
  for i_p_request_message_no_users_group_index = 1, num_in_group do
    index, i_p_request_message_no_users_group = ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_group.dissect(buffer, index, packet, parent, i_p_request_message_no_users_group_index)
  end

  return index
end

-- Dissect: I P Request Message No Users Groups
ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.i_p_request_message_no_users_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ip Request Message

ice_icefutures_bgw_sbe_v7_0.ip_request_message = {}

-- Calculate size of: Ip Request Message
ice_icefutures_bgw_sbe_v7_0.ip_request_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.client_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.size(buffer, offset + index)

  return index
end

-- Display: Ip Request Message
ice_icefutures_bgw_sbe_v7_0.ip_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ip Request Message
ice_icefutures_bgw_sbe_v7_0.ip_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Id: int32
  index, client_id = ice_icefutures_bgw_sbe_v7_0.client_id.dissect(buffer, index, packet, parent)

  -- I P Request Message No Users Groups: Struct of 2 fields
  index, i_p_request_message_no_users_groups = ice_icefutures_bgw_sbe_v7_0.i_p_request_message_no_users_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ip Request Message
ice_icefutures_bgw_sbe_v7_0.ip_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.ip_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.ip_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.ip_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.ip_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Product Group: productGroup data struct

ice_icefutures_bgw_sbe_v7_0.product_group = {}

-- Calculate size of: Product Group
ice_icefutures_bgw_sbe_v7_0.product_group.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.product_group_length.size

  local product_group_length = buffer(offset + 0, 2):le_uint()

  if product_group_length > 0 then
    -- Parse runtime size of: Product Group Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Product Group
ice_icefutures_bgw_sbe_v7_0.product_group.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Product Group
ice_icefutures_bgw_sbe_v7_0.product_group.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Group Length: uint16
  index, product_group_length = ice_icefutures_bgw_sbe_v7_0.product_group_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Product Group Data
  local product_group_data = nil

  local product_group_data_exists = product_group_length > 0

  if product_group_data_exists then

    -- Runtime Size Of: Product Group Data
    index, product_group_data = ice_icefutures_bgw_sbe_v7_0.product_group_data.dissect(buffer, index, packet, parent, product_group_length)
  end

  -- Composite value
  local product_group = product_group_data

  return index, product_group
end

-- Dissect: Product Group
ice_icefutures_bgw_sbe_v7_0.product_group.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_group, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.product_group.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.product_group.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.product_group.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Product Desc: productDesc data struct

ice_icefutures_bgw_sbe_v7_0.product_desc = {}

-- Calculate size of: Product Desc
ice_icefutures_bgw_sbe_v7_0.product_desc.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.product_desc_length.size

  local product_desc_length = buffer(offset + 0, 2):le_uint()

  if product_desc_length > 0 then
    -- Parse runtime size of: Product Desc Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Product Desc
ice_icefutures_bgw_sbe_v7_0.product_desc.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Product Desc
ice_icefutures_bgw_sbe_v7_0.product_desc.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Desc Length: uint16
  index, product_desc_length = ice_icefutures_bgw_sbe_v7_0.product_desc_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Product Desc Data
  local product_desc_data = nil

  local product_desc_data_exists = product_desc_length > 0

  if product_desc_data_exists then

    -- Runtime Size Of: Product Desc Data
    index, product_desc_data = ice_icefutures_bgw_sbe_v7_0.product_desc_data.dissect(buffer, index, packet, parent, product_desc_length)
  end

  -- Composite value
  local product_desc = product_desc_data

  return index, product_desc
end

-- Dissect: Product Desc
ice_icefutures_bgw_sbe_v7_0.product_desc.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_desc, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.product_desc.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.product_desc.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.product_desc.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Product Name: productName data struct

ice_icefutures_bgw_sbe_v7_0.product_name = {}

-- Calculate size of: Product Name
ice_icefutures_bgw_sbe_v7_0.product_name.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.product_name_length.size

  local product_name_length = buffer(offset + 0, 2):le_uint()

  if product_name_length > 0 then
    -- Parse runtime size of: Product Name Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Product Name
ice_icefutures_bgw_sbe_v7_0.product_name.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Product Name
ice_icefutures_bgw_sbe_v7_0.product_name.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Name Length: uint16
  index, product_name_length = ice_icefutures_bgw_sbe_v7_0.product_name_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Product Name Data
  local product_name_data = nil

  local product_name_data_exists = product_name_length > 0

  if product_name_data_exists then

    -- Runtime Size Of: Product Name Data
    index, product_name_data = ice_icefutures_bgw_sbe_v7_0.product_name_data.dissect(buffer, index, packet, parent, product_name_length)
  end

  -- Composite value
  local product_name = product_name_data

  return index, product_name
end

-- Dissect: Product Name
ice_icefutures_bgw_sbe_v7_0.product_name.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.product_name, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.product_name.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.product_name.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.product_name.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Product Message: SecurityDefinitionReport_ProductMessage

ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message = {}

-- Calculate size of: Security Definition Report Product Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.security_req_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_response_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_response_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.market_type_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.no_rpts.size

  index = index + ice_icefutures_bgw_sbe_v7_0.list_seq_no.size

  index = index + ice_icefutures_bgw_sbe_v7_0.product_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.product_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.size

  index = index + ice_icefutures_bgw_sbe_v7_0.test_market_indicator.size

  index = index + ice_icefutures_bgw_sbe_v7_0.stops_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.options_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.self_block_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.product_name.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.product_desc.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.product_group.size(buffer, offset + index)

  return index
end

-- Display: Security Definition Report Product Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Product Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: int32
  index, security_req_id = ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect(buffer, index, packet, parent)

  -- Security Response Type: SecurityResponseTypeEnum
  index, security_response_type = ice_icefutures_bgw_sbe_v7_0.security_response_type.dissect(buffer, index, packet, parent)

  -- Security Response Id: int32
  index, security_response_id = ice_icefutures_bgw_sbe_v7_0.security_response_id.dissect(buffer, index, packet, parent)

  -- Market Type Id: int32
  index, market_type_id = ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect(buffer, index, packet, parent)

  -- No Rpts: int32
  index, no_rpts = ice_icefutures_bgw_sbe_v7_0.no_rpts.dissect(buffer, index, packet, parent)

  -- List Seq No: int32
  index, list_seq_no = ice_icefutures_bgw_sbe_v7_0.list_seq_no.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = ice_icefutures_bgw_sbe_v7_0.product_id.dissect(buffer, index, packet, parent)

  -- Product Type: string12NULL
  index, product_type = ice_icefutures_bgw_sbe_v7_0.product_type.dissect(buffer, index, packet, parent)

  -- Mifid Regulated Market: BooleanEnum
  index, mifid_regulated_market = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.dissect(buffer, index, packet, parent)

  -- Test Market Indicator: BooleanEnum
  index, test_market_indicator = ice_icefutures_bgw_sbe_v7_0.test_market_indicator.dissect(buffer, index, packet, parent)

  -- Stops Allowed: BooleanEnumNULL
  index, stops_allowed = ice_icefutures_bgw_sbe_v7_0.stops_allowed.dissect(buffer, index, packet, parent)

  -- Options Allowed: BooleanEnumNULL
  index, options_allowed = ice_icefutures_bgw_sbe_v7_0.options_allowed.dissect(buffer, index, packet, parent)

  -- Uds Options Allowed: BooleanEnumNULL
  index, uds_options_allowed = ice_icefutures_bgw_sbe_v7_0.uds_options_allowed.dissect(buffer, index, packet, parent)

  -- Uds Futures Allowed: BooleanEnumNULL
  index, uds_futures_allowed = ice_icefutures_bgw_sbe_v7_0.uds_futures_allowed.dissect(buffer, index, packet, parent)

  -- Mass Quotes Allowed: BooleanEnumNULL
  index, mass_quotes_allowed = ice_icefutures_bgw_sbe_v7_0.mass_quotes_allowed.dissect(buffer, index, packet, parent)

  -- Rfq Futures Allowed: BooleanEnumNULL
  index, rfq_futures_allowed = ice_icefutures_bgw_sbe_v7_0.rfq_futures_allowed.dissect(buffer, index, packet, parent)

  -- Rfq Options Allowed: BooleanEnumNULL
  index, rfq_options_allowed = ice_icefutures_bgw_sbe_v7_0.rfq_options_allowed.dissect(buffer, index, packet, parent)

  -- Crossing Order Futures Allowed: BooleanEnumNULL
  index, crossing_order_futures_allowed = ice_icefutures_bgw_sbe_v7_0.crossing_order_futures_allowed.dissect(buffer, index, packet, parent)

  -- Crossing Order Options Allowed: BooleanEnumNULL
  index, crossing_order_options_allowed = ice_icefutures_bgw_sbe_v7_0.crossing_order_options_allowed.dissect(buffer, index, packet, parent)

  -- Self Block Allowed: BooleanEnumNULL
  index, self_block_allowed = ice_icefutures_bgw_sbe_v7_0.self_block_allowed.dissect(buffer, index, packet, parent)

  -- Product Name: Struct of 2 fields
  index, product_name = ice_icefutures_bgw_sbe_v7_0.product_name.dissect(buffer, index, packet, parent)

  -- Product Desc: Struct of 2 fields
  index, product_desc = ice_icefutures_bgw_sbe_v7_0.product_desc.dissect(buffer, index, packet, parent)

  -- Product Group: Struct of 2 fields
  index, product_group = ice_icefutures_bgw_sbe_v7_0.product_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Product Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_product_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Request Message

ice_icefutures_bgw_sbe_v7_0.security_definition_request_message = {}

-- Size: Security Definition Request Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.security_req_id.size + 
  ice_icefutures_bgw_sbe_v7_0.security_request_type.size + 
  ice_icefutures_bgw_sbe_v7_0.market_type_id.size

-- Display: Security Definition Request Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Request Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: int32
  index, security_req_id = ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect(buffer, index, packet, parent)

  -- Security Request Type: SecurityRequestTypeEnum
  index, security_request_type = ice_icefutures_bgw_sbe_v7_0.security_request_type.dissect(buffer, index, packet, parent)

  -- Market Type Id: int32
  index, market_type_id = ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Request Message
ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Reject Message

ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message = {}

-- Size: Security Definition Reject Message
ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.size =
  ice_icefutures_bgw_sbe_v7_0.security_req_id.size + 
  ice_icefutures_bgw_sbe_v7_0.security_response_type.size + 
  ice_icefutures_bgw_sbe_v7_0.security_request_type.size + 
  ice_icefutures_bgw_sbe_v7_0.market_type_id.size + 
  ice_icefutures_bgw_sbe_v7_0.security_type_optional.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Security Definition Reject Message
ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Reject Message
ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: int32
  index, security_req_id = ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect(buffer, index, packet, parent)

  -- Security Response Type: SecurityResponseTypeEnum
  index, security_response_type = ice_icefutures_bgw_sbe_v7_0.security_response_type.dissect(buffer, index, packet, parent)

  -- Security Request Type: SecurityRequestTypeEnum
  index, security_request_type = ice_icefutures_bgw_sbe_v7_0.security_request_type.dissect(buffer, index, packet, parent)

  -- Market Type Id: int32
  index, market_type_id = ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect(buffer, index, packet, parent)

  -- Security Type Optional: SecurityTypeEnumNULL
  index, security_type_optional = ice_icefutures_bgw_sbe_v7_0.security_type_optional.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Reject Message
ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_reject_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Home Exchange: homeExchange data struct

ice_icefutures_bgw_sbe_v7_0.home_exchange = {}

-- Calculate size of: Home Exchange
ice_icefutures_bgw_sbe_v7_0.home_exchange.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.home_exchange_length.size

  local home_exchange_length = buffer(offset + 0, 2):le_uint()

  if home_exchange_length > 0 then
    -- Parse runtime size of: Home Exchange Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Home Exchange
ice_icefutures_bgw_sbe_v7_0.home_exchange.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Home Exchange
ice_icefutures_bgw_sbe_v7_0.home_exchange.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Home Exchange Length: uint16
  index, home_exchange_length = ice_icefutures_bgw_sbe_v7_0.home_exchange_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Home Exchange Data
  local home_exchange_data = nil

  local home_exchange_data_exists = home_exchange_length > 0

  if home_exchange_data_exists then

    -- Runtime Size Of: Home Exchange Data
    index, home_exchange_data = ice_icefutures_bgw_sbe_v7_0.home_exchange_data.dissect(buffer, index, packet, parent, home_exchange_length)
  end

  -- Composite value
  local home_exchange = home_exchange_data

  return index, home_exchange
end

-- Dissect: Home Exchange
ice_icefutures_bgw_sbe_v7_0.home_exchange.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.home_exchange, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.home_exchange.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.home_exchange.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.home_exchange.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Physical Code: physicalCode data struct

ice_icefutures_bgw_sbe_v7_0.physical_code = {}

-- Calculate size of: Physical Code
ice_icefutures_bgw_sbe_v7_0.physical_code.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.physical_code_length.size

  local physical_code_length = buffer(offset + 0, 2):le_uint()

  if physical_code_length > 0 then
    -- Parse runtime size of: Physical Code Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Physical Code
ice_icefutures_bgw_sbe_v7_0.physical_code.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Physical Code
ice_icefutures_bgw_sbe_v7_0.physical_code.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Physical Code Length: uint16
  index, physical_code_length = ice_icefutures_bgw_sbe_v7_0.physical_code_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Physical Code Data
  local physical_code_data = nil

  local physical_code_data_exists = physical_code_length > 0

  if physical_code_data_exists then

    -- Runtime Size Of: Physical Code Data
    index, physical_code_data = ice_icefutures_bgw_sbe_v7_0.physical_code_data.dissect(buffer, index, packet, parent, physical_code_length)
  end

  -- Composite value
  local physical_code = physical_code_data

  return index, physical_code
end

-- Dissect: Physical Code
ice_icefutures_bgw_sbe_v7_0.physical_code.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.physical_code, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.physical_code.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.physical_code.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.physical_code.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Exchange: securityExchange data struct

ice_icefutures_bgw_sbe_v7_0.security_exchange = {}

-- Calculate size of: Security Exchange
ice_icefutures_bgw_sbe_v7_0.security_exchange.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.security_exchange_length.size

  local security_exchange_length = buffer(offset + 0, 2):le_uint()

  if security_exchange_length > 0 then
    -- Parse runtime size of: Security Exchange Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Security Exchange
ice_icefutures_bgw_sbe_v7_0.security_exchange.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Security Exchange
ice_icefutures_bgw_sbe_v7_0.security_exchange.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Exchange Length: uint16
  index, security_exchange_length = ice_icefutures_bgw_sbe_v7_0.security_exchange_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Security Exchange Data
  local security_exchange_data = nil

  local security_exchange_data_exists = security_exchange_length > 0

  if security_exchange_data_exists then

    -- Runtime Size Of: Security Exchange Data
    index, security_exchange_data = ice_icefutures_bgw_sbe_v7_0.security_exchange_data.dissect(buffer, index, packet, parent, security_exchange_length)
  end

  -- Composite value
  local security_exchange = security_exchange_data

  return index, security_exchange
end

-- Dissect: Security Exchange
ice_icefutures_bgw_sbe_v7_0.security_exchange.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_exchange, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.security_exchange.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_exchange.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_exchange.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Hub Alias: hubAlias data struct

ice_icefutures_bgw_sbe_v7_0.hub_alias = {}

-- Calculate size of: Hub Alias
ice_icefutures_bgw_sbe_v7_0.hub_alias.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_alias_length.size

  local hub_alias_length = buffer(offset + 0, 2):le_uint()

  if hub_alias_length > 0 then
    -- Parse runtime size of: Hub Alias Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Hub Alias
ice_icefutures_bgw_sbe_v7_0.hub_alias.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Hub Alias
ice_icefutures_bgw_sbe_v7_0.hub_alias.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Hub Alias Length: uint16
  index, hub_alias_length = ice_icefutures_bgw_sbe_v7_0.hub_alias_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Hub Alias Data
  local hub_alias_data = nil

  local hub_alias_data_exists = hub_alias_length > 0

  if hub_alias_data_exists then

    -- Runtime Size Of: Hub Alias Data
    index, hub_alias_data = ice_icefutures_bgw_sbe_v7_0.hub_alias_data.dissect(buffer, index, packet, parent, hub_alias_length)
  end

  -- Composite value
  local hub_alias = hub_alias_data

  return index, hub_alias
end

-- Dissect: Hub Alias
ice_icefutures_bgw_sbe_v7_0.hub_alias.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_alias, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.hub_alias.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.hub_alias.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.hub_alias.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Hub Name: hubName data struct

ice_icefutures_bgw_sbe_v7_0.hub_name = {}

-- Calculate size of: Hub Name
ice_icefutures_bgw_sbe_v7_0.hub_name.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_name_length.size

  local hub_name_length = buffer(offset + 0, 2):le_uint()

  if hub_name_length > 0 then
    -- Parse runtime size of: Hub Name Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Hub Name
ice_icefutures_bgw_sbe_v7_0.hub_name.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Hub Name
ice_icefutures_bgw_sbe_v7_0.hub_name.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Hub Name Length: uint16
  index, hub_name_length = ice_icefutures_bgw_sbe_v7_0.hub_name_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Hub Name Data
  local hub_name_data = nil

  local hub_name_data_exists = hub_name_length > 0

  if hub_name_data_exists then

    -- Runtime Size Of: Hub Name Data
    index, hub_name_data = ice_icefutures_bgw_sbe_v7_0.hub_name_data.dissect(buffer, index, packet, parent, hub_name_length)
  end

  -- Composite value
  local hub_name = hub_name_data

  return index, hub_name
end

-- Dissect: Hub Name
ice_icefutures_bgw_sbe_v7_0.hub_name.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.hub_name, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.hub_name.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.hub_name.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.hub_name.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strip Name: stripName data struct

ice_icefutures_bgw_sbe_v7_0.strip_name = {}

-- Calculate size of: Strip Name
ice_icefutures_bgw_sbe_v7_0.strip_name.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.strip_name_length.size

  local strip_name_length = buffer(offset + 0, 2):le_uint()

  if strip_name_length > 0 then
    -- Parse runtime size of: Strip Name Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Strip Name
ice_icefutures_bgw_sbe_v7_0.strip_name.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Strip Name
ice_icefutures_bgw_sbe_v7_0.strip_name.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Strip Name Length: uint16
  index, strip_name_length = ice_icefutures_bgw_sbe_v7_0.strip_name_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Strip Name Data
  local strip_name_data = nil

  local strip_name_data_exists = strip_name_length > 0

  if strip_name_data_exists then

    -- Runtime Size Of: Strip Name Data
    index, strip_name_data = ice_icefutures_bgw_sbe_v7_0.strip_name_data.dissect(buffer, index, packet, parent, strip_name_length)
  end

  -- Composite value
  local strip_name = strip_name_data

  return index, strip_name
end

-- Dissect: Strip Name
ice_icefutures_bgw_sbe_v7_0.strip_name.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strip_name, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.strip_name.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.strip_name.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.strip_name.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Unit: priceUnit data struct

ice_icefutures_bgw_sbe_v7_0.price_unit = {}

-- Calculate size of: Price Unit
ice_icefutures_bgw_sbe_v7_0.price_unit.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.price_unit_length.size

  local price_unit_length = buffer(offset + 0, 2):le_uint()

  if price_unit_length > 0 then
    -- Parse runtime size of: Price Unit Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Price Unit
ice_icefutures_bgw_sbe_v7_0.price_unit.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Price Unit
ice_icefutures_bgw_sbe_v7_0.price_unit.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Unit Length: uint16
  index, price_unit_length = ice_icefutures_bgw_sbe_v7_0.price_unit_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Price Unit Data
  local price_unit_data = nil

  local price_unit_data_exists = price_unit_length > 0

  if price_unit_data_exists then

    -- Runtime Size Of: Price Unit Data
    index, price_unit_data = ice_icefutures_bgw_sbe_v7_0.price_unit_data.dissect(buffer, index, packet, parent, price_unit_length)
  end

  -- Composite value
  local price_unit = price_unit_data

  return index, price_unit
end

-- Dissect: Price Unit
ice_icefutures_bgw_sbe_v7_0.price_unit.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_unit, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.price_unit.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.price_unit.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.price_unit.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Desc: securityDesc data struct

ice_icefutures_bgw_sbe_v7_0.security_desc = {}

-- Calculate size of: Security Desc
ice_icefutures_bgw_sbe_v7_0.security_desc.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.security_desc_length.size

  local security_desc_length = buffer(offset + 0, 2):le_uint()

  if security_desc_length > 0 then
    -- Parse runtime size of: Security Desc Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Security Desc
ice_icefutures_bgw_sbe_v7_0.security_desc.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Security Desc
ice_icefutures_bgw_sbe_v7_0.security_desc.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Desc Length: uint16
  index, security_desc_length = ice_icefutures_bgw_sbe_v7_0.security_desc_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Security Desc Data
  local security_desc_data = nil

  local security_desc_data_exists = security_desc_length > 0

  if security_desc_data_exists then

    -- Runtime Size Of: Security Desc Data
    index, security_desc_data = ice_icefutures_bgw_sbe_v7_0.security_desc_data.dissect(buffer, index, packet, parent, security_desc_length)
  end

  -- Composite value
  local security_desc = security_desc_data

  return index, security_desc
end

-- Dissect: Security Desc
ice_icefutures_bgw_sbe_v7_0.security_desc.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_desc, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.security_desc.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_desc.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_desc.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cleared Alias: clearedAlias data struct

ice_icefutures_bgw_sbe_v7_0.cleared_alias = {}

-- Calculate size of: Cleared Alias
ice_icefutures_bgw_sbe_v7_0.cleared_alias.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.size

  local cleared_alias_length = buffer(offset + 0, 2):le_uint()

  if cleared_alias_length > 0 then
    -- Parse runtime size of: Cleared Alias Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Cleared Alias
ice_icefutures_bgw_sbe_v7_0.cleared_alias.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Cleared Alias
ice_icefutures_bgw_sbe_v7_0.cleared_alias.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cleared Alias Length: uint16
  index, cleared_alias_length = ice_icefutures_bgw_sbe_v7_0.cleared_alias_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Cleared Alias Data
  local cleared_alias_data = nil

  local cleared_alias_data_exists = cleared_alias_length > 0

  if cleared_alias_data_exists then

    -- Runtime Size Of: Cleared Alias Data
    index, cleared_alias_data = ice_icefutures_bgw_sbe_v7_0.cleared_alias_data.dissect(buffer, index, packet, parent, cleared_alias_length)
  end

  -- Composite value
  local cleared_alias = cleared_alias_data

  return index, cleared_alias
end

-- Dissect: Cleared Alias
ice_icefutures_bgw_sbe_v7_0.cleared_alias.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.cleared_alias, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.cleared_alias.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.cleared_alias.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.cleared_alias.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Denomination: priceDenomination data struct

ice_icefutures_bgw_sbe_v7_0.price_denomination = {}

-- Calculate size of: Price Denomination
ice_icefutures_bgw_sbe_v7_0.price_denomination.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.price_denomination_length.size

  local price_denomination_length = buffer(offset + 0, 2):le_uint()

  if price_denomination_length > 0 then
    -- Parse runtime size of: Price Denomination Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Price Denomination
ice_icefutures_bgw_sbe_v7_0.price_denomination.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Price Denomination
ice_icefutures_bgw_sbe_v7_0.price_denomination.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Denomination Length: uint16
  index, price_denomination_length = ice_icefutures_bgw_sbe_v7_0.price_denomination_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Price Denomination Data
  local price_denomination_data = nil

  local price_denomination_data_exists = price_denomination_length > 0

  if price_denomination_data_exists then

    -- Runtime Size Of: Price Denomination Data
    index, price_denomination_data = ice_icefutures_bgw_sbe_v7_0.price_denomination_data.dissect(buffer, index, packet, parent, price_denomination_length)
  end

  -- Composite value
  local price_denomination = price_denomination_data

  return index, price_denomination
end

-- Dissect: Price Denomination
ice_icefutures_bgw_sbe_v7_0.price_denomination.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.price_denomination, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.price_denomination.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.price_denomination.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.price_denomination.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Of Measure: unitOfMeasure data struct

ice_icefutures_bgw_sbe_v7_0.unit_of_measure = {}

-- Calculate size of: Unit Of Measure
ice_icefutures_bgw_sbe_v7_0.unit_of_measure.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.size

  local unit_of_measure_length = buffer(offset + 0, 2):le_uint()

  if unit_of_measure_length > 0 then
    -- Parse runtime size of: Unit Of Measure Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Unit Of Measure
ice_icefutures_bgw_sbe_v7_0.unit_of_measure.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Unit Of Measure
ice_icefutures_bgw_sbe_v7_0.unit_of_measure.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Unit Of Measure Length: uint16
  index, unit_of_measure_length = ice_icefutures_bgw_sbe_v7_0.unit_of_measure_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Unit Of Measure Data
  local unit_of_measure_data = nil

  local unit_of_measure_data_exists = unit_of_measure_length > 0

  if unit_of_measure_data_exists then

    -- Runtime Size Of: Unit Of Measure Data
    index, unit_of_measure_data = ice_icefutures_bgw_sbe_v7_0.unit_of_measure_data.dissect(buffer, index, packet, parent, unit_of_measure_length)
  end

  -- Composite value
  local unit_of_measure = unit_of_measure_data

  return index, unit_of_measure
end

-- Dissect: Unit Of Measure
ice_icefutures_bgw_sbe_v7_0.unit_of_measure.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.unit_of_measure, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.unit_of_measure.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.unit_of_measure.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.unit_of_measure.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Id: securityID data struct

ice_icefutures_bgw_sbe_v7_0.security_id = {}

-- Calculate size of: Security Id
ice_icefutures_bgw_sbe_v7_0.security_id.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.security_id_length.size

  local security_id_length = buffer(offset + 0, 2):le_uint()

  if security_id_length > 0 then
    -- Parse runtime size of: Security Id Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Security Id
ice_icefutures_bgw_sbe_v7_0.security_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Security Id
ice_icefutures_bgw_sbe_v7_0.security_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id Length: uint16
  index, security_id_length = ice_icefutures_bgw_sbe_v7_0.security_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Security Id Data
  local security_id_data = nil

  local security_id_data_exists = security_id_length > 0

  if security_id_data_exists then

    -- Runtime Size Of: Security Id Data
    index, security_id_data = ice_icefutures_bgw_sbe_v7_0.security_id_data.dissect(buffer, index, packet, parent, security_id_length)
  end

  -- Composite value
  local security_id = security_id_data

  return index, security_id
end

-- Dissect: Security Id
ice_icefutures_bgw_sbe_v7_0.security_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_id, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.security_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Message No Security Alt I D Group: noSecurityAltID

ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group = {}

-- Size: Security Definition Report Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.size =
  ice_icefutures_bgw_sbe_v7_0.security_alt_id.size + 
  ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.size

-- Display: Security Definition Report Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.fields = function(buffer, offset, packet, parent, security_definition_report_message_no_security_alt_i_d_group_index)
  local index = offset

  -- Implicit Security Definition Report Message No Security Alt I D Group Index
  if security_definition_report_message_no_security_alt_i_d_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_security_alt_i_d_group_index, security_definition_report_message_no_security_alt_i_d_group_index)
    tree.set_generated(iteration)
  end

  -- Security Alt Id: string30NULL
  index, security_alt_id = ice_icefutures_bgw_sbe_v7_0.security_alt_id.dissect(buffer, index, packet, parent)

  -- Security Alt Id Source: string3NULL
  index, security_alt_id_source = ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.dissect = function(buffer, offset, packet, parent, security_definition_report_message_no_security_alt_i_d_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_security_alt_i_d_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.fields(buffer, offset, packet, parent, security_definition_report_message_no_security_alt_i_d_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.fields(buffer, offset, packet, parent, security_definition_report_message_no_security_alt_i_d_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Report Message No Security Alt I D Groups: noSecurityAltID Block

ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups = {}

-- Calculate size of: Security Definition Report Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_report_message_no_security_alt_i_d_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + security_definition_report_message_no_security_alt_i_d_group_count * 33

  return index
end

-- Display: Security Definition Report Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Security Definition Report Message No Security Alt I D Group
  for security_definition_report_message_no_security_alt_i_d_group_index = 1, num_in_group do
    index, security_definition_report_message_no_security_alt_i_d_group = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_group.dissect(buffer, index, packet, parent, security_definition_report_message_no_security_alt_i_d_group_index)
  end

  return index
end

-- Dissect: Security Definition Report Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_security_alt_i_d_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Message No Block Details Group: noBlockDetails

ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group = {}

-- Size: Security Definition Report Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.size =
  ice_icefutures_bgw_sbe_v7_0.block_details_block_type.size + 
  ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.size + 
  ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.size

-- Display: Security Definition Report Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.fields = function(buffer, offset, packet, parent, security_definition_report_message_no_block_details_group_index)
  local index = offset

  -- Implicit Security Definition Report Message No Block Details Group Index
  if security_definition_report_message_no_block_details_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_block_details_group_index, security_definition_report_message_no_block_details_group_index)
    tree.set_generated(iteration)
  end

  -- Block Details Block Type: BlockTypeEnum
  index, block_details_block_type = ice_icefutures_bgw_sbe_v7_0.block_details_block_type.dissect(buffer, index, packet, parent)

  -- Block Details Trade Type: string3NULL
  index, block_details_trade_type = ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.dissect(buffer, index, packet, parent)

  -- Block Details Min Qty: Decimal9
  index, block_details_min_qty = ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.dissect = function(buffer, offset, packet, parent, security_definition_report_message_no_block_details_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_block_details_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.fields(buffer, offset, packet, parent, security_definition_report_message_no_block_details_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.fields(buffer, offset, packet, parent, security_definition_report_message_no_block_details_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Report Message No Block Details Groups: noBlockDetails Block

ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups = {}

-- Calculate size of: Security Definition Report Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_report_message_no_block_details_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + security_definition_report_message_no_block_details_group_count * 12

  return index
end

-- Display: Security Definition Report Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Security Definition Report Message No Block Details Group
  for security_definition_report_message_no_block_details_group_index = 1, num_in_group do
    index, security_definition_report_message_no_block_details_group = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_group.dissect(buffer, index, packet, parent, security_definition_report_message_no_block_details_group_index)
  end

  return index
end

-- Dissect: Security Definition Report Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message_no_block_details_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Message

ice_icefutures_bgw_sbe_v7_0.security_definition_report_message = {}

-- Calculate size of: Security Definition Report Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.security_req_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_response_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_response_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.market_type_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.symbol.size

  index = index + ice_icefutures_bgw_sbe_v7_0.exchange_silo.size

  index = index + ice_icefutures_bgw_sbe_v7_0.no_rpts.size

  index = index + ice_icefutures_bgw_sbe_v7_0.list_seq_no.size

  index = index + ice_icefutures_bgw_sbe_v7_0.underlying_symbol.size

  index = index + ice_icefutures_bgw_sbe_v7_0.cfi_code.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.maturity_date.size

  index = index + ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.size

  index = index + ice_icefutures_bgw_sbe_v7_0.contract_multiplier.size

  index = index + ice_icefutures_bgw_sbe_v7_0.start_date.size

  index = index + ice_icefutures_bgw_sbe_v7_0.end_date.size

  index = index + ice_icefutures_bgw_sbe_v7_0.put_or_call.size

  index = index + ice_icefutures_bgw_sbe_v7_0.strike_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_trading_status.size

  index = index + ice_icefutures_bgw_sbe_v7_0.currency.size

  index = index + ice_icefutures_bgw_sbe_v7_0.settl_method.size

  index = index + ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.size

  index = index + ice_icefutures_bgw_sbe_v7_0.increment_qty.size

  index = index + ice_icefutures_bgw_sbe_v7_0.increment_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.min_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.max_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.size

  index = index + ice_icefutures_bgw_sbe_v7_0.screen_tick_value.size

  index = index + ice_icefutures_bgw_sbe_v7_0.block_tick_value.size

  index = index + ice_icefutures_bgw_sbe_v7_0.lot_size.size

  index = index + ice_icefutures_bgw_sbe_v7_0.contract_size.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.size

  index = index + ice_icefutures_bgw_sbe_v7_0.granularity.size

  index = index + ice_icefutures_bgw_sbe_v7_0.base_num_lots.size

  index = index + ice_icefutures_bgw_sbe_v7_0.tick_value.size

  index = index + ice_icefutures_bgw_sbe_v7_0.product_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.clearable.size

  index = index + ice_icefutures_bgw_sbe_v7_0.hedge_product_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.hedge_market_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.hedge_only.size

  index = index + ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.size

  index = index + ice_icefutures_bgw_sbe_v7_0.denominator.size

  index = index + ice_icefutures_bgw_sbe_v7_0.initial_margin.size

  index = index + ice_icefutures_bgw_sbe_v7_0.implied_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_cycles.size

  index = index + ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.size

  index = index + ice_icefutures_bgw_sbe_v7_0.strip_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.strip_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.block_only.size

  index = index + ice_icefutures_bgw_sbe_v7_0.flex_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.gt_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.aon_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.override_block_min.size

  index = index + ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.market_transparency_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_id.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.unit_of_measure.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.price_denomination.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.cleared_alias.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_desc.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.price_unit.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.strip_name.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_name.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_alias.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_exchange.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.physical_code.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.home_exchange.size(buffer, offset + index)

  return index
end

-- Display: Security Definition Report Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: int32
  index, security_req_id = ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect(buffer, index, packet, parent)

  -- Security Response Type: SecurityResponseTypeEnum
  index, security_response_type = ice_icefutures_bgw_sbe_v7_0.security_response_type.dissect(buffer, index, packet, parent)

  -- Security Response Id: int32
  index, security_response_id = ice_icefutures_bgw_sbe_v7_0.security_response_id.dissect(buffer, index, packet, parent)

  -- Market Type Id: int32
  index, market_type_id = ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Exchange Silo: ExchangeSiloEnum
  index, exchange_silo = ice_icefutures_bgw_sbe_v7_0.exchange_silo.dissect(buffer, index, packet, parent)

  -- No Rpts: int32
  index, no_rpts = ice_icefutures_bgw_sbe_v7_0.no_rpts.dissect(buffer, index, packet, parent)

  -- List Seq No: int32
  index, list_seq_no = ice_icefutures_bgw_sbe_v7_0.list_seq_no.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: int32
  index, underlying_symbol = ice_icefutures_bgw_sbe_v7_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Cfi Code: string12
  index, cfi_code = ice_icefutures_bgw_sbe_v7_0.cfi_code.dissect(buffer, index, packet, parent)

  -- Security Sub Type Optional: int16NULL
  index, security_sub_type_optional = ice_icefutures_bgw_sbe_v7_0.security_sub_type_optional.dissect(buffer, index, packet, parent)

  -- Maturity Date: UTCDateOnlyNULL
  index, maturity_date = ice_icefutures_bgw_sbe_v7_0.maturity_date.dissect(buffer, index, packet, parent)

  -- Screen Last Trade Date: UTCDateOnlyNULL
  index, screen_last_trade_date = ice_icefutures_bgw_sbe_v7_0.screen_last_trade_date.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: int32
  index, contract_multiplier = ice_icefutures_bgw_sbe_v7_0.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Start Date: UTCDateOnlyNULL
  index, start_date = ice_icefutures_bgw_sbe_v7_0.start_date.dissect(buffer, index, packet, parent)

  -- End Date: UTCDateOnlyNULL
  index, end_date = ice_icefutures_bgw_sbe_v7_0.end_date.dissect(buffer, index, packet, parent)

  -- Put Or Call: BooleanEnumNULL
  index, put_or_call = ice_icefutures_bgw_sbe_v7_0.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: Decimal9NULL
  index, strike_price = ice_icefutures_bgw_sbe_v7_0.strike_price.dissect(buffer, index, packet, parent)

  -- Security Trading Status: SecurityTradingStatusEnum
  index, security_trading_status = ice_icefutures_bgw_sbe_v7_0.security_trading_status.dissect(buffer, index, packet, parent)

  -- Currency: string12NULL
  index, currency = ice_icefutures_bgw_sbe_v7_0.currency.dissect(buffer, index, packet, parent)

  -- Settl Method: SettlMethodEnum
  index, settl_method = ice_icefutures_bgw_sbe_v7_0.settl_method.dissect(buffer, index, packet, parent)

  -- Strike Exercise Style: StrikeExerciseStyleEnumNULL
  index, strike_exercise_style = ice_icefutures_bgw_sbe_v7_0.strike_exercise_style.dissect(buffer, index, packet, parent)

  -- Increment Qty: Decimal9
  index, increment_qty = ice_icefutures_bgw_sbe_v7_0.increment_qty.dissect(buffer, index, packet, parent)

  -- Increment Price: Decimal9
  index, increment_price = ice_icefutures_bgw_sbe_v7_0.increment_price.dissect(buffer, index, packet, parent)

  -- Min Price: Decimal9
  index, min_price = ice_icefutures_bgw_sbe_v7_0.min_price.dissect(buffer, index, packet, parent)

  -- Max Price: Decimal9
  index, max_price = ice_icefutures_bgw_sbe_v7_0.max_price.dissect(buffer, index, packet, parent)

  -- Off Exchange Increment Price: Decimal9
  index, off_exchange_increment_price = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price.dissect(buffer, index, packet, parent)

  -- Off Exchange Increment Qty: Decimal9
  index, off_exchange_increment_qty = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty.dissect(buffer, index, packet, parent)

  -- Screen Tick Value: Decimal9
  index, screen_tick_value = ice_icefutures_bgw_sbe_v7_0.screen_tick_value.dissect(buffer, index, packet, parent)

  -- Block Tick Value: Decimal9
  index, block_tick_value = ice_icefutures_bgw_sbe_v7_0.block_tick_value.dissect(buffer, index, packet, parent)

  -- Lot Size: int32
  index, lot_size = ice_icefutures_bgw_sbe_v7_0.lot_size.dissect(buffer, index, packet, parent)

  -- Contract Size: int32
  index, contract_size = ice_icefutures_bgw_sbe_v7_0.contract_size.dissect(buffer, index, packet, parent)

  -- Num Of Decimal Price: int8
  index, num_of_decimal_price = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.dissect(buffer, index, packet, parent)

  -- Num Of Decimal Qty: int8
  index, num_of_decimal_qty = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.dissect(buffer, index, packet, parent)

  -- Granularity: string12
  index, granularity = ice_icefutures_bgw_sbe_v7_0.granularity.dissect(buffer, index, packet, parent)

  -- Base Num Lots: int32NULL
  index, base_num_lots = ice_icefutures_bgw_sbe_v7_0.base_num_lots.dissect(buffer, index, packet, parent)

  -- Tick Value: Decimal9
  index, tick_value = ice_icefutures_bgw_sbe_v7_0.tick_value.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = ice_icefutures_bgw_sbe_v7_0.product_id.dissect(buffer, index, packet, parent)

  -- Clearable: BooleanEnum
  index, clearable = ice_icefutures_bgw_sbe_v7_0.clearable.dissect(buffer, index, packet, parent)

  -- Hedge Product Id: int32NULL
  index, hedge_product_id = ice_icefutures_bgw_sbe_v7_0.hedge_product_id.dissect(buffer, index, packet, parent)

  -- Hedge Market Id: int32NULL
  index, hedge_market_id = ice_icefutures_bgw_sbe_v7_0.hedge_market_id.dissect(buffer, index, packet, parent)

  -- Hedge Only: BooleanEnumNULL
  index, hedge_only = ice_icefutures_bgw_sbe_v7_0.hedge_only.dissect(buffer, index, packet, parent)

  -- Is Dividend Adjusted: BooleanEnumNULL
  index, is_dividend_adjusted = ice_icefutures_bgw_sbe_v7_0.is_dividend_adjusted.dissect(buffer, index, packet, parent)

  -- Denominator: int32
  index, denominator = ice_icefutures_bgw_sbe_v7_0.denominator.dissect(buffer, index, packet, parent)

  -- Initial Margin: int32
  index, initial_margin = ice_icefutures_bgw_sbe_v7_0.initial_margin.dissect(buffer, index, packet, parent)

  -- Implied Type: charTypeNULL
  index, implied_type = ice_icefutures_bgw_sbe_v7_0.implied_type.dissect(buffer, index, packet, parent)

  -- Num Of Decimal Strike Price: int8NULL
  index, num_of_decimal_strike_price = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.dissect(buffer, index, packet, parent)

  -- Num Of Cycles: int16
  index, num_of_cycles = ice_icefutures_bgw_sbe_v7_0.num_of_cycles.dissect(buffer, index, packet, parent)

  -- Lot Size Multiplier: Decimal9
  index, lot_size_multiplier = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier.dissect(buffer, index, packet, parent)

  -- Strip Type: int16
  index, strip_type = ice_icefutures_bgw_sbe_v7_0.strip_type.dissect(buffer, index, packet, parent)

  -- Strip Id: int32
  index, strip_id = ice_icefutures_bgw_sbe_v7_0.strip_id.dissect(buffer, index, packet, parent)

  -- Block Only: BooleanEnumNULL
  index, block_only = ice_icefutures_bgw_sbe_v7_0.block_only.dissect(buffer, index, packet, parent)

  -- Flex Allowed: BooleanEnumNULL
  index, flex_allowed = ice_icefutures_bgw_sbe_v7_0.flex_allowed.dissect(buffer, index, packet, parent)

  -- Gt Allowed: BooleanEnumNULL
  index, gt_allowed = ice_icefutures_bgw_sbe_v7_0.gt_allowed.dissect(buffer, index, packet, parent)

  -- Aon Allowed: BooleanEnumNULL
  index, aon_allowed = ice_icefutures_bgw_sbe_v7_0.aon_allowed.dissect(buffer, index, packet, parent)

  -- Mifid Regulated Market Optional: BooleanEnumNULL
  index, mifid_regulated_market_optional = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market_optional.dissect(buffer, index, packet, parent)

  -- Flex Strike Allowed: BooleanEnumNULL
  index, flex_strike_allowed = ice_icefutures_bgw_sbe_v7_0.flex_strike_allowed.dissect(buffer, index, packet, parent)

  -- Hub Id: int32
  index, hub_id = ice_icefutures_bgw_sbe_v7_0.hub_id.dissect(buffer, index, packet, parent)

  -- Override Block Min: BooleanEnumNULL
  index, override_block_min = ice_icefutures_bgw_sbe_v7_0.override_block_min.dissect(buffer, index, packet, parent)

  -- Test Market Indicator Optional: BooleanEnumNULL
  index, test_market_indicator_optional = ice_icefutures_bgw_sbe_v7_0.test_market_indicator_optional.dissect(buffer, index, packet, parent)

  -- Ref Sprd Product Id: int32NULL
  index, ref_sprd_product_id = ice_icefutures_bgw_sbe_v7_0.ref_sprd_product_id.dissect(buffer, index, packet, parent)

  -- Market Transparency Type: BooleanEnumNULL
  index, market_transparency_type = ice_icefutures_bgw_sbe_v7_0.market_transparency_type.dissect(buffer, index, packet, parent)

  -- Non Commoditized Market: BooleanEnumNULL
  index, non_commoditized_market = ice_icefutures_bgw_sbe_v7_0.non_commoditized_market.dissect(buffer, index, packet, parent)

  -- Security Definition Report Message No Block Details Groups: Struct of 2 fields
  index, security_definition_report_message_no_block_details_groups = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_block_details_groups.dissect(buffer, index, packet, parent)

  -- Security Definition Report Message No Security Alt I D Groups: Struct of 2 fields
  index, security_definition_report_message_no_security_alt_i_d_groups = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message_no_security_alt_i_d_groups.dissect(buffer, index, packet, parent)

  -- Security Id: Struct of 2 fields
  index, security_id = ice_icefutures_bgw_sbe_v7_0.security_id.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: Struct of 2 fields
  index, unit_of_measure = ice_icefutures_bgw_sbe_v7_0.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Price Denomination: Struct of 2 fields
  index, price_denomination = ice_icefutures_bgw_sbe_v7_0.price_denomination.dissect(buffer, index, packet, parent)

  -- Cleared Alias: Struct of 2 fields
  index, cleared_alias = ice_icefutures_bgw_sbe_v7_0.cleared_alias.dissect(buffer, index, packet, parent)

  -- Security Desc: Struct of 2 fields
  index, security_desc = ice_icefutures_bgw_sbe_v7_0.security_desc.dissect(buffer, index, packet, parent)

  -- Price Unit: Struct of 2 fields
  index, price_unit = ice_icefutures_bgw_sbe_v7_0.price_unit.dissect(buffer, index, packet, parent)

  -- Strip Name: Struct of 2 fields
  index, strip_name = ice_icefutures_bgw_sbe_v7_0.strip_name.dissect(buffer, index, packet, parent)

  -- Hub Name: Struct of 2 fields
  index, hub_name = ice_icefutures_bgw_sbe_v7_0.hub_name.dissect(buffer, index, packet, parent)

  -- Hub Alias: Struct of 2 fields
  index, hub_alias = ice_icefutures_bgw_sbe_v7_0.hub_alias.dissect(buffer, index, packet, parent)

  -- Security Exchange: Struct of 2 fields
  index, security_exchange = ice_icefutures_bgw_sbe_v7_0.security_exchange.dissect(buffer, index, packet, parent)

  -- Physical Code: Struct of 2 fields
  index, physical_code = ice_icefutures_bgw_sbe_v7_0.physical_code.dissect(buffer, index, packet, parent)

  -- Home Exchange: Struct of 2 fields
  index, home_exchange = ice_icefutures_bgw_sbe_v7_0.home_exchange.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Security Id: strategySecurityID data struct

ice_icefutures_bgw_sbe_v7_0.strategy_security_id = {}

-- Calculate size of: Strategy Security Id
ice_icefutures_bgw_sbe_v7_0.strategy_security_id.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.size

  local strategy_security_id_length = buffer(offset + 0, 2):le_uint()

  if strategy_security_id_length > 0 then
    -- Parse runtime size of: Strategy Security Id Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Strategy Security Id
ice_icefutures_bgw_sbe_v7_0.strategy_security_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Strategy Security Id
ice_icefutures_bgw_sbe_v7_0.strategy_security_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Strategy Security Id Length: uint16
  index, strategy_security_id_length = ice_icefutures_bgw_sbe_v7_0.strategy_security_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Strategy Security Id Data
  local strategy_security_id_data = nil

  local strategy_security_id_data_exists = strategy_security_id_length > 0

  if strategy_security_id_data_exists then

    -- Runtime Size Of: Strategy Security Id Data
    index, strategy_security_id_data = ice_icefutures_bgw_sbe_v7_0.strategy_security_id_data.dissect(buffer, index, packet, parent, strategy_security_id_length)
  end

  -- Composite value
  local strategy_security_id = strategy_security_id_data

  return index, strategy_security_id
end

-- Dissect: Strategy Security Id
ice_icefutures_bgw_sbe_v7_0.strategy_security_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.strategy_security_id, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.strategy_security_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.strategy_security_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.strategy_security_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Strategy Message No Legs Group: noLegs

ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group = {}

-- Size: Security Definition Report Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.size =
  ice_icefutures_bgw_sbe_v7_0.leg_symbol.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_security_type.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_side.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_price.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_option_delta.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.size + 
  ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.size

-- Display: Security Definition Report Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.fields = function(buffer, offset, packet, parent, security_definition_report_strategy_message_no_legs_group_index)
  local index = offset

  -- Implicit Security Definition Report Strategy Message No Legs Group Index
  if security_definition_report_strategy_message_no_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_legs_group_index, security_definition_report_strategy_message_no_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: int32
  index, leg_symbol = ice_icefutures_bgw_sbe_v7_0.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Security Type: SecurityTypeEnum
  index, leg_security_type = ice_icefutures_bgw_sbe_v7_0.leg_security_type.dissect(buffer, index, packet, parent)

  -- Leg Security Sub Type: int16NULL
  index, leg_security_sub_type = ice_icefutures_bgw_sbe_v7_0.leg_security_sub_type.dissect(buffer, index, packet, parent)

  -- Leg Side: SideEnum
  index, leg_side = ice_icefutures_bgw_sbe_v7_0.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Price: Decimal9NULL
  index, leg_price = ice_icefutures_bgw_sbe_v7_0.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Option Delta: int32NULL
  index, leg_option_delta = ice_icefutures_bgw_sbe_v7_0.leg_option_delta.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty Denominator: int16
  index, leg_ratio_qty_denominator = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_denominator.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty Numerator: int16
  index, leg_ratio_qty_numerator = ice_icefutures_bgw_sbe_v7_0.leg_ratio_qty_numerator.dissect(buffer, index, packet, parent)

  -- Leg Ratio Price Denominator: int16
  index, leg_ratio_price_denominator = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_denominator.dissect(buffer, index, packet, parent)

  -- Leg Ratio Price Numerator: int16
  index, leg_ratio_price_numerator = ice_icefutures_bgw_sbe_v7_0.leg_ratio_price_numerator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Strategy Message No Legs Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.dissect = function(buffer, offset, packet, parent, security_definition_report_strategy_message_no_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_legs_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.fields(buffer, offset, packet, parent, security_definition_report_strategy_message_no_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.fields(buffer, offset, packet, parent, security_definition_report_strategy_message_no_legs_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Report Strategy Message No Legs Groups: noLegs Block

ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups = {}

-- Calculate size of: Security Definition Report Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_report_strategy_message_no_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + security_definition_report_strategy_message_no_legs_group_count * 28

  return index
end

-- Display: Security Definition Report Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Security Definition Report Strategy Message No Legs Group
  for security_definition_report_strategy_message_no_legs_group_index = 1, num_in_group do
    index, security_definition_report_strategy_message_no_legs_group = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_group.dissect(buffer, index, packet, parent, security_definition_report_strategy_message_no_legs_group_index)
  end

  return index
end

-- Dissect: Security Definition Report Strategy Message No Legs Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_legs_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Strategy Message No Security Alt I D Group: noSecurityAltID

ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group = {}

-- Size: Security Definition Report Strategy Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.size =
  ice_icefutures_bgw_sbe_v7_0.security_alt_id.size + 
  ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.size

-- Display: Security Definition Report Strategy Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Strategy Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.fields = function(buffer, offset, packet, parent, security_definition_report_strategy_message_no_security_alt_i_d_group_index)
  local index = offset

  -- Implicit Security Definition Report Strategy Message No Security Alt I D Group Index
  if security_definition_report_strategy_message_no_security_alt_i_d_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_security_alt_i_d_group_index, security_definition_report_strategy_message_no_security_alt_i_d_group_index)
    tree.set_generated(iteration)
  end

  -- Security Alt Id: string30NULL
  index, security_alt_id = ice_icefutures_bgw_sbe_v7_0.security_alt_id.dissect(buffer, index, packet, parent)

  -- Security Alt Id Source: string3NULL
  index, security_alt_id_source = ice_icefutures_bgw_sbe_v7_0.security_alt_id_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Strategy Message No Security Alt I D Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.dissect = function(buffer, offset, packet, parent, security_definition_report_strategy_message_no_security_alt_i_d_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_security_alt_i_d_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.fields(buffer, offset, packet, parent, security_definition_report_strategy_message_no_security_alt_i_d_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.fields(buffer, offset, packet, parent, security_definition_report_strategy_message_no_security_alt_i_d_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Report Strategy Message No Security Alt I D Groups: noSecurityAltID Block

ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups = {}

-- Calculate size of: Security Definition Report Strategy Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_report_strategy_message_no_security_alt_i_d_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + security_definition_report_strategy_message_no_security_alt_i_d_group_count * 33

  return index
end

-- Display: Security Definition Report Strategy Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Strategy Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Security Definition Report Strategy Message No Security Alt I D Group
  for security_definition_report_strategy_message_no_security_alt_i_d_group_index = 1, num_in_group do
    index, security_definition_report_strategy_message_no_security_alt_i_d_group = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_group.dissect(buffer, index, packet, parent, security_definition_report_strategy_message_no_security_alt_i_d_group_index)
  end

  return index
end

-- Dissect: Security Definition Report Strategy Message No Security Alt I D Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_security_alt_i_d_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Strategy Message No Block Details Group: noBlockDetails

ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group = {}

-- Size: Security Definition Report Strategy Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.size =
  ice_icefutures_bgw_sbe_v7_0.block_details_block_type.size + 
  ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.size + 
  ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.size

-- Display: Security Definition Report Strategy Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Strategy Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.fields = function(buffer, offset, packet, parent, security_definition_report_strategy_message_no_block_details_group_index)
  local index = offset

  -- Implicit Security Definition Report Strategy Message No Block Details Group Index
  if security_definition_report_strategy_message_no_block_details_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_block_details_group_index, security_definition_report_strategy_message_no_block_details_group_index)
    tree.set_generated(iteration)
  end

  -- Block Details Block Type: BlockTypeEnum
  index, block_details_block_type = ice_icefutures_bgw_sbe_v7_0.block_details_block_type.dissect(buffer, index, packet, parent)

  -- Block Details Trade Type: string3NULL
  index, block_details_trade_type = ice_icefutures_bgw_sbe_v7_0.block_details_trade_type.dissect(buffer, index, packet, parent)

  -- Block Details Min Qty: Decimal9
  index, block_details_min_qty = ice_icefutures_bgw_sbe_v7_0.block_details_min_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Strategy Message No Block Details Group
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.dissect = function(buffer, offset, packet, parent, security_definition_report_strategy_message_no_block_details_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_block_details_group, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.fields(buffer, offset, packet, parent, security_definition_report_strategy_message_no_block_details_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.fields(buffer, offset, packet, parent, security_definition_report_strategy_message_no_block_details_group_index)
  end
end

-- ***********************************************************************
-- Security Definition Report Strategy Message No Block Details Groups: noBlockDetails Block

ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups = {}

-- Calculate size of: Security Definition Report Strategy Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.group_size_encoding.size

  -- Calculate field size from count
  local security_definition_report_strategy_message_no_block_details_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + security_definition_report_strategy_message_no_block_details_group_count * 12

  return index
end

-- Display: Security Definition Report Strategy Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Strategy Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = ice_icefutures_bgw_sbe_v7_0.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Security Definition Report Strategy Message No Block Details Group
  for security_definition_report_strategy_message_no_block_details_group_index = 1, num_in_group do
    index, security_definition_report_strategy_message_no_block_details_group = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_group.dissect(buffer, index, packet, parent, security_definition_report_strategy_message_no_block_details_group_index)
  end

  return index
end

-- Dissect: Security Definition Report Strategy Message No Block Details Groups
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message_no_block_details_groups, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Report Strategy Message: SecurityDefinitionReport_StrategyMessage

ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message = {}

-- Calculate size of: Security Definition Report Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.security_req_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_response_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_response_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.market_type_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.no_rpts.size

  index = index + ice_icefutures_bgw_sbe_v7_0.list_seq_no.size

  index = index + ice_icefutures_bgw_sbe_v7_0.symbol.size

  index = index + ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.size

  index = index + ice_icefutures_bgw_sbe_v7_0.maturity_date.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_trading_status.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_sub_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.exchange_silo.size

  index = index + ice_icefutures_bgw_sbe_v7_0.transact_time.size

  index = index + ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.increment_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.increment_qty.size

  index = index + ice_icefutures_bgw_sbe_v7_0.min_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.max_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.size

  index = index + ice_icefutures_bgw_sbe_v7_0.product_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.base_num_lots.size

  index = index + ice_icefutures_bgw_sbe_v7_0.denominator.size

  index = index + ice_icefutures_bgw_sbe_v7_0.implied_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.size

  index = index + ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.size

  index = index + ice_icefutures_bgw_sbe_v7_0.block_only.size

  index = index + ice_icefutures_bgw_sbe_v7_0.flex_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.gt_allowed.size

  index = index + ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.size

  index = index + ice_icefutures_bgw_sbe_v7_0.strip_type.size

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.override_block_min.size

  index = index + ice_icefutures_bgw_sbe_v7_0.test_market_indicator.size

  index = index + ice_icefutures_bgw_sbe_v7_0.screen_tick_value.size

  index = index + ice_icefutures_bgw_sbe_v7_0.block_tick_value.size

  index = index + ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_id.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.unit_of_measure.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.price_denomination.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.cleared_alias.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_desc.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.price_unit.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.strip_name.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_name.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.hub_alias.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.security_exchange.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.strategy_security_id.size(buffer, offset + index)

  index = index + ice_icefutures_bgw_sbe_v7_0.physical_code.size(buffer, offset + index)

  return index
end

-- Display: Security Definition Report Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Report Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Req Id: int32
  index, security_req_id = ice_icefutures_bgw_sbe_v7_0.security_req_id.dissect(buffer, index, packet, parent)

  -- Security Response Type: SecurityResponseTypeEnum
  index, security_response_type = ice_icefutures_bgw_sbe_v7_0.security_response_type.dissect(buffer, index, packet, parent)

  -- Security Response Id: int32
  index, security_response_id = ice_icefutures_bgw_sbe_v7_0.security_response_id.dissect(buffer, index, packet, parent)

  -- Market Type Id: int32
  index, market_type_id = ice_icefutures_bgw_sbe_v7_0.market_type_id.dissect(buffer, index, packet, parent)

  -- No Rpts: int32
  index, no_rpts = ice_icefutures_bgw_sbe_v7_0.no_rpts.dissect(buffer, index, packet, parent)

  -- List Seq No: int32
  index, list_seq_no = ice_icefutures_bgw_sbe_v7_0.list_seq_no.dissect(buffer, index, packet, parent)

  -- Symbol: int32
  index, symbol = ice_icefutures_bgw_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Underlying Strategy Symbol: int32
  index, underlying_strategy_symbol = ice_icefutures_bgw_sbe_v7_0.underlying_strategy_symbol.dissect(buffer, index, packet, parent)

  -- Maturity Date: UTCDateOnlyNULL
  index, maturity_date = ice_icefutures_bgw_sbe_v7_0.maturity_date.dissect(buffer, index, packet, parent)

  -- Security Trading Status: SecurityTradingStatusEnum
  index, security_trading_status = ice_icefutures_bgw_sbe_v7_0.security_trading_status.dissect(buffer, index, packet, parent)

  -- Security Sub Type: int16
  index, security_sub_type = ice_icefutures_bgw_sbe_v7_0.security_sub_type.dissect(buffer, index, packet, parent)

  -- Exchange Silo: ExchangeSiloEnum
  index, exchange_silo = ice_icefutures_bgw_sbe_v7_0.exchange_silo.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = ice_icefutures_bgw_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Leg Deals Suppressed: BooleanEnum
  index, leg_deals_suppressed = ice_icefutures_bgw_sbe_v7_0.leg_deals_suppressed.dissect(buffer, index, packet, parent)

  -- Increment Price: Decimal9
  index, increment_price = ice_icefutures_bgw_sbe_v7_0.increment_price.dissect(buffer, index, packet, parent)

  -- Increment Qty: Decimal9
  index, increment_qty = ice_icefutures_bgw_sbe_v7_0.increment_qty.dissect(buffer, index, packet, parent)

  -- Min Price: Decimal9
  index, min_price = ice_icefutures_bgw_sbe_v7_0.min_price.dissect(buffer, index, packet, parent)

  -- Max Price: Decimal9
  index, max_price = ice_icefutures_bgw_sbe_v7_0.max_price.dissect(buffer, index, packet, parent)

  -- Num Of Decimal Price: int8
  index, num_of_decimal_price = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_price.dissect(buffer, index, packet, parent)

  -- Num Of Decimal Qty: int8
  index, num_of_decimal_qty = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_qty.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = ice_icefutures_bgw_sbe_v7_0.product_id.dissect(buffer, index, packet, parent)

  -- Base Num Lots: int32NULL
  index, base_num_lots = ice_icefutures_bgw_sbe_v7_0.base_num_lots.dissect(buffer, index, packet, parent)

  -- Denominator: int32
  index, denominator = ice_icefutures_bgw_sbe_v7_0.denominator.dissect(buffer, index, packet, parent)

  -- Implied Type: charTypeNULL
  index, implied_type = ice_icefutures_bgw_sbe_v7_0.implied_type.dissect(buffer, index, packet, parent)

  -- Off Exchange Increment Price Optional: Decimal9NULL
  index, off_exchange_increment_price_optional = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_price_optional.dissect(buffer, index, packet, parent)

  -- Off Exchange Increment Qty Optional: Decimal9NULL
  index, off_exchange_increment_qty_optional = ice_icefutures_bgw_sbe_v7_0.off_exchange_increment_qty_optional.dissect(buffer, index, packet, parent)

  -- Num Of Decimal Strike Price: int8NULL
  index, num_of_decimal_strike_price = ice_icefutures_bgw_sbe_v7_0.num_of_decimal_strike_price.dissect(buffer, index, packet, parent)

  -- Num Of Cycles Optional: int16NULL
  index, num_of_cycles_optional = ice_icefutures_bgw_sbe_v7_0.num_of_cycles_optional.dissect(buffer, index, packet, parent)

  -- Lot Size Multiplier Optional: Decimal9NULL
  index, lot_size_multiplier_optional = ice_icefutures_bgw_sbe_v7_0.lot_size_multiplier_optional.dissect(buffer, index, packet, parent)

  -- Block Only: BooleanEnumNULL
  index, block_only = ice_icefutures_bgw_sbe_v7_0.block_only.dissect(buffer, index, packet, parent)

  -- Flex Allowed: BooleanEnumNULL
  index, flex_allowed = ice_icefutures_bgw_sbe_v7_0.flex_allowed.dissect(buffer, index, packet, parent)

  -- Gt Allowed: BooleanEnumNULL
  index, gt_allowed = ice_icefutures_bgw_sbe_v7_0.gt_allowed.dissect(buffer, index, packet, parent)

  -- Mifid Regulated Market: BooleanEnum
  index, mifid_regulated_market = ice_icefutures_bgw_sbe_v7_0.mifid_regulated_market.dissect(buffer, index, packet, parent)

  -- Strip Type: int16
  index, strip_type = ice_icefutures_bgw_sbe_v7_0.strip_type.dissect(buffer, index, packet, parent)

  -- Hub Id: int32
  index, hub_id = ice_icefutures_bgw_sbe_v7_0.hub_id.dissect(buffer, index, packet, parent)

  -- Override Block Min: BooleanEnumNULL
  index, override_block_min = ice_icefutures_bgw_sbe_v7_0.override_block_min.dissect(buffer, index, packet, parent)

  -- Test Market Indicator: BooleanEnum
  index, test_market_indicator = ice_icefutures_bgw_sbe_v7_0.test_market_indicator.dissect(buffer, index, packet, parent)

  -- Screen Tick Value: Decimal9
  index, screen_tick_value = ice_icefutures_bgw_sbe_v7_0.screen_tick_value.dissect(buffer, index, packet, parent)

  -- Block Tick Value: Decimal9
  index, block_tick_value = ice_icefutures_bgw_sbe_v7_0.block_tick_value.dissect(buffer, index, packet, parent)

  -- Security Definition Report Strategy Message No Block Details Groups: Struct of 2 fields
  index, security_definition_report_strategy_message_no_block_details_groups = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_block_details_groups.dissect(buffer, index, packet, parent)

  -- Security Definition Report Strategy Message No Security Alt I D Groups: Struct of 2 fields
  index, security_definition_report_strategy_message_no_security_alt_i_d_groups = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_security_alt_i_d_groups.dissect(buffer, index, packet, parent)

  -- Security Definition Report Strategy Message No Legs Groups: Struct of 2 fields
  index, security_definition_report_strategy_message_no_legs_groups = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message_no_legs_groups.dissect(buffer, index, packet, parent)

  -- Security Id: Struct of 2 fields
  index, security_id = ice_icefutures_bgw_sbe_v7_0.security_id.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: Struct of 2 fields
  index, unit_of_measure = ice_icefutures_bgw_sbe_v7_0.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Price Denomination: Struct of 2 fields
  index, price_denomination = ice_icefutures_bgw_sbe_v7_0.price_denomination.dissect(buffer, index, packet, parent)

  -- Cleared Alias: Struct of 2 fields
  index, cleared_alias = ice_icefutures_bgw_sbe_v7_0.cleared_alias.dissect(buffer, index, packet, parent)

  -- Security Desc: Struct of 2 fields
  index, security_desc = ice_icefutures_bgw_sbe_v7_0.security_desc.dissect(buffer, index, packet, parent)

  -- Price Unit: Struct of 2 fields
  index, price_unit = ice_icefutures_bgw_sbe_v7_0.price_unit.dissect(buffer, index, packet, parent)

  -- Strip Name: Struct of 2 fields
  index, strip_name = ice_icefutures_bgw_sbe_v7_0.strip_name.dissect(buffer, index, packet, parent)

  -- Hub Name: Struct of 2 fields
  index, hub_name = ice_icefutures_bgw_sbe_v7_0.hub_name.dissect(buffer, index, packet, parent)

  -- Hub Alias: Struct of 2 fields
  index, hub_alias = ice_icefutures_bgw_sbe_v7_0.hub_alias.dissect(buffer, index, packet, parent)

  -- Security Exchange: Struct of 2 fields
  index, security_exchange = ice_icefutures_bgw_sbe_v7_0.security_exchange.dissect(buffer, index, packet, parent)

  -- Strategy Security Id: Struct of 2 fields
  index, strategy_security_id = ice_icefutures_bgw_sbe_v7_0.strategy_security_id.dissect(buffer, index, packet, parent)

  -- Physical Code: Struct of 2 fields
  index, physical_code = ice_icefutures_bgw_sbe_v7_0.physical_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Report Strategy Message
ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.security_definition_report_strategy_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Text var String 16 Null: text data struct

ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null = {}

-- Calculate size of: Text var String 16 Null
ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.text_length.size

  local text_length = buffer(offset + 0, 2):le_uint()

  if text_length > 0 then
    -- Parse runtime size of: Text Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Text var String 16 Null
ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Text var String 16 Null
ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text Length: uint16
  index, text_length = ice_icefutures_bgw_sbe_v7_0.text_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Text Data
  local text_data = nil

  local text_data_exists = text_length > 0

  if text_data_exists then

    -- Runtime Size Of: Text Data
    index, text_data = ice_icefutures_bgw_sbe_v7_0.text_data.dissect(buffer, index, packet, parent, text_length)
  end

  -- Composite value
  local text_var_string_16_null = text_data

  return index, text_var_string_16_null
end

-- Dissect: Text var String 16 Null
ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.text_var_string_16_null, buffer(offset, 0))
    local index, value = ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- News Message

ice_icefutures_bgw_sbe_v7_0.news_message = {}

-- Calculate size of: News Message
ice_icefutures_bgw_sbe_v7_0.news_message.size = function(buffer, offset)
  local index = 0

  index = index + ice_icefutures_bgw_sbe_v7_0.user_id.size

  index = index + ice_icefutures_bgw_sbe_v7_0.exchange_code.size

  index = index + ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.size(buffer, offset + index)

  return index
end

-- Display: News Message
ice_icefutures_bgw_sbe_v7_0.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
ice_icefutures_bgw_sbe_v7_0.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: string20
  index, user_id = ice_icefutures_bgw_sbe_v7_0.user_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text var String 16 Null: Struct of 2 fields
  index, text_var_string_16_null = ice_icefutures_bgw_sbe_v7_0.text_var_string_16_null.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Message
ice_icefutures_bgw_sbe_v7_0.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.news_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.news_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Message

ice_icefutures_bgw_sbe_v7_0.error_message = {}

-- Size: Error Message
ice_icefutures_bgw_sbe_v7_0.error_message.size =
  ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.size + 
  ice_icefutures_bgw_sbe_v7_0.severity_level.size + 
  ice_icefutures_bgw_sbe_v7_0.supported_schema_version.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Error Message
ice_icefutures_bgw_sbe_v7_0.error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Message
ice_icefutures_bgw_sbe_v7_0.error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ref Sequence Id: uint32
  index, ref_sequence_id = ice_icefutures_bgw_sbe_v7_0.ref_sequence_id.dissect(buffer, index, packet, parent)

  -- Severity Level: SeverityLevelEnumNULL
  index, severity_level = ice_icefutures_bgw_sbe_v7_0.severity_level.dissect(buffer, index, packet, parent)

  -- Supported Schema Version: string20
  index, supported_schema_version = ice_icefutures_bgw_sbe_v7_0.supported_schema_version.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Message
ice_icefutures_bgw_sbe_v7_0.error_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.error_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heart Beat Message

ice_icefutures_bgw_sbe_v7_0.heart_beat_message = {}

-- Display: Heart Beat Message
ice_icefutures_bgw_sbe_v7_0.heart_beat_message.display = function(packet, parent, length)
  return "Heart Beat Message"
end


-- Dissect: Heart Beat Message
ice_icefutures_bgw_sbe_v7_0.heart_beat_message.dissect = function(buffer, offset, packet, parent)
  local display = ice_icefutures_bgw_sbe_v7_0.heart_beat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Logout Report Message

ice_icefutures_bgw_sbe_v7_0.logout_report_message = {}

-- Size: Logout Report Message
ice_icefutures_bgw_sbe_v7_0.logout_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Logout Report Message
ice_icefutures_bgw_sbe_v7_0.logout_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Report Message
ice_icefutures_bgw_sbe_v7_0.logout_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: string20
  index, user_id = ice_icefutures_bgw_sbe_v7_0.user_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Report Message
ice_icefutures_bgw_sbe_v7_0.logout_report_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.logout_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.logout_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.logout_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.logout_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request Message

ice_icefutures_bgw_sbe_v7_0.logout_request_message = {}

-- Size: Logout Request Message
ice_icefutures_bgw_sbe_v7_0.logout_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.user_id.size

-- Display: Logout Request Message
ice_icefutures_bgw_sbe_v7_0.logout_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request Message
ice_icefutures_bgw_sbe_v7_0.logout_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: string20
  index, user_id = ice_icefutures_bgw_sbe_v7_0.user_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Request Message
ice_icefutures_bgw_sbe_v7_0.logout_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.logout_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.logout_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.logout_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.logout_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Report Message

ice_icefutures_bgw_sbe_v7_0.logon_report_message = {}

-- Size: Logon Report Message
ice_icefutures_bgw_sbe_v7_0.logon_report_message.size =
  ice_icefutures_bgw_sbe_v7_0.user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.size + 
  ice_icefutures_bgw_sbe_v7_0.severity_level.size + 
  ice_icefutures_bgw_sbe_v7_0.exchange_code.size + 
  ice_icefutures_bgw_sbe_v7_0.text.size

-- Display: Logon Report Message
ice_icefutures_bgw_sbe_v7_0.logon_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Report Message
ice_icefutures_bgw_sbe_v7_0.logon_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: string20
  index, user_id = ice_icefutures_bgw_sbe_v7_0.user_id.dissect(buffer, index, packet, parent)

  -- Heart Beat Interval: uint16NULL
  index, heart_beat_interval = ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.dissect(buffer, index, packet, parent)

  -- Severity Level: SeverityLevelEnumNULL
  index, severity_level = ice_icefutures_bgw_sbe_v7_0.severity_level.dissect(buffer, index, packet, parent)

  -- Exchange Code: int32NULL
  index, exchange_code = ice_icefutures_bgw_sbe_v7_0.exchange_code.dissect(buffer, index, packet, parent)

  -- Text: string100NULL
  index, text = ice_icefutures_bgw_sbe_v7_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Report Message
ice_icefutures_bgw_sbe_v7_0.logon_report_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.logon_report_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.logon_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.logon_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.logon_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Request Message

ice_icefutures_bgw_sbe_v7_0.logon_request_message = {}

-- Size: Logon Request Message
ice_icefutures_bgw_sbe_v7_0.logon_request_message.size =
  ice_icefutures_bgw_sbe_v7_0.user_id.size + 
  ice_icefutures_bgw_sbe_v7_0.client_id.size + 
  ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.size + 
  ice_icefutures_bgw_sbe_v7_0.application_name.size + 
  ice_icefutures_bgw_sbe_v7_0.application_version.size + 
  ice_icefutures_bgw_sbe_v7_0.application_vendor.size + 
  ice_icefutures_bgw_sbe_v7_0.raw_data.size + 
  ice_icefutures_bgw_sbe_v7_0.ip_session_token.size

-- Display: Logon Request Message
ice_icefutures_bgw_sbe_v7_0.logon_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Request Message
ice_icefutures_bgw_sbe_v7_0.logon_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: string20
  index, user_id = ice_icefutures_bgw_sbe_v7_0.user_id.dissect(buffer, index, packet, parent)

  -- Client Id: int32
  index, client_id = ice_icefutures_bgw_sbe_v7_0.client_id.dissect(buffer, index, packet, parent)

  -- Heart Beat Interval: uint16NULL
  index, heart_beat_interval = ice_icefutures_bgw_sbe_v7_0.heart_beat_interval.dissect(buffer, index, packet, parent)

  -- Application Name: string30
  index, application_name = ice_icefutures_bgw_sbe_v7_0.application_name.dissect(buffer, index, packet, parent)

  -- Application Version: string50
  index, application_version = ice_icefutures_bgw_sbe_v7_0.application_version.dissect(buffer, index, packet, parent)

  -- Application Vendor: string30
  index, application_vendor = ice_icefutures_bgw_sbe_v7_0.application_vendor.dissect(buffer, index, packet, parent)

  -- Raw Data: string50
  index, raw_data = ice_icefutures_bgw_sbe_v7_0.raw_data.dissect(buffer, index, packet, parent)

  -- Ip Session Token: string50NULL
  index, ip_session_token = ice_icefutures_bgw_sbe_v7_0.ip_session_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Request Message
ice_icefutures_bgw_sbe_v7_0.logon_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.logon_request_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.logon_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.logon_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.logon_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Framing Header: SimpleOpenFramingHeaderMessage

ice_icefutures_bgw_sbe_v7_0.framing_header = {}

-- Size: Framing Header
ice_icefutures_bgw_sbe_v7_0.framing_header.size =
  ice_icefutures_bgw_sbe_v7_0.message_length.size + 
  ice_icefutures_bgw_sbe_v7_0.encoding_type.size

-- Display: Framing Header
ice_icefutures_bgw_sbe_v7_0.framing_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Framing Header
ice_icefutures_bgw_sbe_v7_0.framing_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: uint16
  index, message_length = ice_icefutures_bgw_sbe_v7_0.message_length.dissect(buffer, index, packet, parent)

  -- Encoding Type: uint16
  index, encoding_type = ice_icefutures_bgw_sbe_v7_0.encoding_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Framing Header
ice_icefutures_bgw_sbe_v7_0.framing_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.framing_header, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.framing_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.framing_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.framing_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Open Framing Header Message

ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message = {}

-- Size: Simple Open Framing Header Message
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.size =
  ice_icefutures_bgw_sbe_v7_0.framing_header.size

-- Display: Simple Open Framing Header Message
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Open Framing Header Message
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Framing Header: Struct of 2 fields
  index, framing_header = ice_icefutures_bgw_sbe_v7_0.framing_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Open Framing Header Message
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.simple_open_framing_header_message, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

ice_icefutures_bgw_sbe_v7_0.payload = {}

-- Dispatch: Payload
ice_icefutures_bgw_sbe_v7_0.payload.dispatch = {
  [0] = ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header_message.dissect,
  [1] = ice_icefutures_bgw_sbe_v7_0.logon_request_message.dissect,
  [101] = ice_icefutures_bgw_sbe_v7_0.logon_report_message.dissect,
  [13] = ice_icefutures_bgw_sbe_v7_0.logout_request_message.dissect,
  [113] = ice_icefutures_bgw_sbe_v7_0.logout_report_message.dissect,
  [51] = ice_icefutures_bgw_sbe_v7_0.heart_beat_message.dissect,
  [114] = ice_icefutures_bgw_sbe_v7_0.error_message.dissect,
  [116] = ice_icefutures_bgw_sbe_v7_0.news_message.dissect,
  [112] = ice_icefutures_bgw_sbe_v7_0.security_definition_report_strategy_message.dissect,
  [115] = ice_icefutures_bgw_sbe_v7_0.security_definition_report_message.dissect,
  [155] = ice_icefutures_bgw_sbe_v7_0.security_definition_reject_message.dissect,
  [15] = ice_icefutures_bgw_sbe_v7_0.security_definition_request_message.dissect,
  [154] = ice_icefutures_bgw_sbe_v7_0.security_definition_report_product_message.dissect,
  [2001] = ice_icefutures_bgw_sbe_v7_0.ip_request_message.dissect,
  [2002] = ice_icefutures_bgw_sbe_v7_0.ip_report_message.dissect,
  [2] = ice_icefutures_bgw_sbe_v7_0.trader_logon_request_message.dissect,
  [102] = ice_icefutures_bgw_sbe_v7_0.trader_logon_report_message.dissect,
  [3] = ice_icefutures_bgw_sbe_v7_0.trader_logout_request_message.dissect,
  [103] = ice_icefutures_bgw_sbe_v7_0.trader_logout_report_message.dissect,
  [4] = ice_icefutures_bgw_sbe_v7_0.new_order_request_message.dissect,
  [5] = ice_icefutures_bgw_sbe_v7_0.cancel_replace_request_message.dissect,
  [6] = ice_icefutures_bgw_sbe_v7_0.cancel_request_message.dissect,
  [7] = ice_icefutures_bgw_sbe_v7_0.quote_request_message.dissect,
  [8] = ice_icefutures_bgw_sbe_v7_0.new_order_cross_request_message.dissect,
  [9] = ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_request_message.dissect,
  [10] = ice_icefutures_bgw_sbe_v7_0.mass_quote_request_message.dissect,
  [11] = ice_icefutures_bgw_sbe_v7_0.quote_cancel_request_message.dissect,
  [12] = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_strategy_message.dissect,
  [14] = ice_icefutures_bgw_sbe_v7_0.security_definition_request_create_flex_message.dissect,
  [104] = ice_icefutures_bgw_sbe_v7_0.execution_report_new_message.dissect,
  [105] = ice_icefutures_bgw_sbe_v7_0.execution_report_modify_message.dissect,
  [106] = ice_icefutures_bgw_sbe_v7_0.execution_report_cancel_message.dissect,
  [151] = ice_icefutures_bgw_sbe_v7_0.execution_report_reject_message.dissect,
  [152] = ice_icefutures_bgw_sbe_v7_0.execution_report_snapshot_message.dissect,
  [153] = ice_icefutures_bgw_sbe_v7_0.execution_report_trade_message.dissect,
  [107] = ice_icefutures_bgw_sbe_v7_0.quote_report_message.dissect,
  [108] = ice_icefutures_bgw_sbe_v7_0.new_order_cross_report_message.dissect,
  [109] = ice_icefutures_bgw_sbe_v7_0.order_mass_cancel_report_message.dissect,
  [110] = ice_icefutures_bgw_sbe_v7_0.mass_quote_report_message.dissect,
  [16] = ice_icefutures_bgw_sbe_v7_0.resend_request_message.dissect,
  [117] = ice_icefutures_bgw_sbe_v7_0.resend_report_message.dissect,
  [111] = ice_icefutures_bgw_sbe_v7_0.sequence_reset_message.dissect,
}

-- Dissect: Payload
ice_icefutures_bgw_sbe_v7_0.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = ice_icefutures_bgw_sbe_v7_0.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Header Flags: Uint8 bit set carrying possDupe and possResend indicators

ice_icefutures_bgw_sbe_v7_0.header_flags = {}

-- Size: Header Flags
ice_icefutures_bgw_sbe_v7_0.header_flags.size = 1

-- Parse: Header Flags
ice_icefutures_bgw_sbe_v7_0.header_flags.parse = TvbRange.le_uint

-- Display: Header Flags
ice_icefutures_bgw_sbe_v7_0.header_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Poss Dupe flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Poss Dupe"
  end
  -- Is Poss Resend flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Poss Resend"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Header Flags
ice_icefutures_bgw_sbe_v7_0.header_flags.bits = function(range, value, packet, parent)

  -- Poss Dupe: 1 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.poss_dupe, range, value)

  -- Poss Resend: 1 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.poss_resend, range, value)

  -- Reserved Bits: 6 Bit
  tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.reserved_bits, range, value)
end

-- Dissect: Header Flags
ice_icefutures_bgw_sbe_v7_0.header_flags.dissect = function(buffer, offset, packet, parent)
  local size = ice_icefutures_bgw_sbe_v7_0.header_flags.size
  local range = buffer(offset, size)
  local value = ice_icefutures_bgw_sbe_v7_0.header_flags.parse(range)
  local display = ice_icefutures_bgw_sbe_v7_0.header_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.header_flags, range, display)

  if show.structs then
    ice_icefutures_bgw_sbe_v7_0.header_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Message Header: Ice Binary Order Gateway Sbe message header

ice_icefutures_bgw_sbe_v7_0.message_header = {}

-- Size: Message Header
ice_icefutures_bgw_sbe_v7_0.message_header.size =
  ice_icefutures_bgw_sbe_v7_0.block_length.size + 
  ice_icefutures_bgw_sbe_v7_0.template_id.size + 
  ice_icefutures_bgw_sbe_v7_0.schema_id.size + 
  ice_icefutures_bgw_sbe_v7_0.version.size + 
  ice_icefutures_bgw_sbe_v7_0.sequence_id.size + 
  ice_icefutures_bgw_sbe_v7_0.send_time.size + 
  ice_icefutures_bgw_sbe_v7_0.header_flags.size

-- Display: Message Header
ice_icefutures_bgw_sbe_v7_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
ice_icefutures_bgw_sbe_v7_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = ice_icefutures_bgw_sbe_v7_0.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = ice_icefutures_bgw_sbe_v7_0.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = ice_icefutures_bgw_sbe_v7_0.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = ice_icefutures_bgw_sbe_v7_0.version.dissect(buffer, index, packet, parent)

  -- Sequence Id: uint32
  index, sequence_id = ice_icefutures_bgw_sbe_v7_0.sequence_id.dissect(buffer, index, packet, parent)

  -- Send Time: UTCTimestamp
  index, send_time = ice_icefutures_bgw_sbe_v7_0.send_time.dissect(buffer, index, packet, parent)

  -- Header Flags: Struct of 3 fields
  index, header_flags = ice_icefutures_bgw_sbe_v7_0.header_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
ice_icefutures_bgw_sbe_v7_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.message_header, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Open Framing Header

ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header = {}

-- Size: Simple Open Framing Header
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.size =
  ice_icefutures_bgw_sbe_v7_0.message_length.size + 
  ice_icefutures_bgw_sbe_v7_0.encoding_type.size

-- Display: Simple Open Framing Header
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Open Framing Header
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: uint16
  index, message_length = ice_icefutures_bgw_sbe_v7_0.message_length.dissect(buffer, index, packet, parent)

  -- Encoding Type: uint16
  index, encoding_type = ice_icefutures_bgw_sbe_v7_0.encoding_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Open Framing Header
ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.simple_open_framing_header, buffer(offset, 0))
    local index = ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Open Frame

ice_icefutures_bgw_sbe_v7_0.simple_open_frame = {}

-- Display: Simple Open Frame
ice_icefutures_bgw_sbe_v7_0.simple_open_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Open Frame
ice_icefutures_bgw_sbe_v7_0.simple_open_frame.fields = function(buffer, offset, packet, parent, size_of_simple_open_frame)
  local index = offset

  -- Simple Open Framing Header: Struct of 2 fields
  index, simple_open_framing_header = ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 7 fields
  index, message_header = ice_icefutures_bgw_sbe_v7_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 19, 2):le_uint()

  -- Payload: Runtime Type with 42 branches
  index = ice_icefutures_bgw_sbe_v7_0.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Simple Open Frame
ice_icefutures_bgw_sbe_v7_0.simple_open_frame.dissect = function(buffer, offset, packet, parent, size_of_simple_open_frame)
  local index = offset + size_of_simple_open_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0.fields.simple_open_frame, buffer(offset, 0))
    local decoded, failure = pcall(ice_icefutures_bgw_sbe_v7_0.simple_open_frame.fields, bounded, offset, packet, parent, size_of_simple_open_frame)
    if not decoded then
      undecoded(failure, parent, omi_ice_icefutures_bgw_sbe_v7_0.experts.undecoded, "Simple Open Frame does not decode within its "..size_of_simple_open_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_ice_icefutures_bgw_sbe_v7_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Simple Open Frame reads "..(failure - offset).." of its "..size_of_simple_open_frame.." bytes")
    end
    tree.set_len(parent, size_of_simple_open_frame)
    local display = ice_icefutures_bgw_sbe_v7_0.simple_open_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(ice_icefutures_bgw_sbe_v7_0.simple_open_frame.fields, bounded, offset, packet, parent, size_of_simple_open_frame)
    if not decoded then
      undecoded(failure, parent, omi_ice_icefutures_bgw_sbe_v7_0.experts.undecoded, "Simple Open Frame does not decode within its "..size_of_simple_open_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_ice_icefutures_bgw_sbe_v7_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Simple Open Frame reads "..(failure - offset).." of its "..size_of_simple_open_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Simple Open Frame
local simple_open_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Simple Open Frame Packet

ice_icefutures_bgw_sbe_v7_0.packet = {}

-- Verify required size of Tcp packet
ice_icefutures_bgw_sbe_v7_0.packet.requiredsize = function(buffer)
  return buffer:len() >= ice_icefutures_bgw_sbe_v7_0.simple_open_framing_header.size + ice_icefutures_bgw_sbe_v7_0.message_header.size
end

-- Dissect Packet
ice_icefutures_bgw_sbe_v7_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Simple Open Frame
  local end_of_payload = buffer:len()

  -- Simple Open Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_simple_open_frame = simple_open_frame_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_simple_open_frame < 4 then
      parent:add_proto_expert_info(omi_ice_icefutures_bgw_sbe_v7_0.experts.message_length_too_small, "Simple Open Frame of "..size_of_simple_open_frame.." bytes ends inside its Simple Open Framing Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_simple_open_frame):tvb()
      index = ice_icefutures_bgw_sbe_v7_0.simple_open_frame.dissect(frame, index, packet, parent, size_of_simple_open_frame)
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
function omi_ice_icefutures_bgw_sbe_v7_0.init()
end

-- Dissector for Ice IceFutures Bgw Sbe 7.0
function omi_ice_icefutures_bgw_sbe_v7_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_ice_icefutures_bgw_sbe_v7_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_ice_icefutures_bgw_sbe_v7_0, buffer(), omi_ice_icefutures_bgw_sbe_v7_0.description, "("..buffer:len().." Bytes)")
  return ice_icefutures_bgw_sbe_v7_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
ice_icefutures_bgw_sbe_v7_0.packet.fingerprint = function(buffer)
  if buffer:len() < 8 then
    return false
  end

  local template_id = buffer(6, 2):le_uint()

  -- Simple Open Framing Header Message
  if template_id == 0 then
    return true
  end

  -- Logon Request Message
  if template_id == 1 then
    return true
  end

  -- Logon Report Message
  if template_id == 101 then
    return true
  end

  -- Logout Request Message
  if template_id == 13 then
    return true
  end

  -- Logout Report Message
  if template_id == 113 then
    return true
  end

  -- Heart Beat Message
  if template_id == 51 then
    return true
  end

  -- Error Message
  if template_id == 114 then
    return true
  end

  -- News Message
  if template_id == 116 then
    return true
  end

  -- Security Definition Report Strategy Message
  if template_id == 112 then
    return true
  end

  -- Security Definition Report Message
  if template_id == 115 then
    return true
  end

  -- Security Definition Reject Message
  if template_id == 155 then
    return true
  end

  -- Security Definition Request Message
  if template_id == 15 then
    return true
  end

  -- Security Definition Report Product Message
  if template_id == 154 then
    return true
  end

  -- Ip Request Message
  if template_id == 2001 then
    return true
  end

  -- Ip Report Message
  if template_id == 2002 then
    return true
  end

  -- Trader Logon Request Message
  if template_id == 2 then
    return true
  end

  -- Trader Logon Report Message
  if template_id == 102 then
    return true
  end

  -- Trader Logout Request Message
  if template_id == 3 then
    return true
  end

  -- Trader Logout Report Message
  if template_id == 103 then
    return true
  end

  -- New Order Request Message
  if template_id == 4 then
    return true
  end

  -- Cancel Replace Request Message
  if template_id == 5 then
    return true
  end

  -- Cancel Request Message
  if template_id == 6 then
    return true
  end

  -- Quote Request Message
  if template_id == 7 then
    return true
  end

  -- New Order Cross Request Message
  if template_id == 8 then
    return true
  end

  -- Order Mass Cancel Request Message
  if template_id == 9 then
    return true
  end

  -- Mass Quote Request Message
  if template_id == 10 then
    return true
  end

  -- Quote Cancel Request Message
  if template_id == 11 then
    return true
  end

  -- Security Definition Request Create Strategy Message
  if template_id == 12 then
    return true
  end

  -- Security Definition Request Create Flex Message
  if template_id == 14 then
    return true
  end

  -- Execution Report New Message
  if template_id == 104 then
    return true
  end

  -- Execution Report Modify Message
  if template_id == 105 then
    return true
  end

  -- Execution Report Cancel Message
  if template_id == 106 then
    return true
  end

  -- Execution Report Reject Message
  if template_id == 151 then
    return true
  end

  -- Execution Report Snapshot Message
  if template_id == 152 then
    return true
  end

  -- Execution Report Trade Message
  if template_id == 153 then
    return true
  end

  -- Quote Report Message
  if template_id == 107 then
    return true
  end

  -- New Order Cross Report Message
  if template_id == 108 then
    return true
  end

  -- Order Mass Cancel Report Message
  if template_id == 109 then
    return true
  end

  -- Mass Quote Report Message
  if template_id == 110 then
    return true
  end

  -- Resend Request Message
  if template_id == 16 then
    return true
  end

  -- Resend Report Message
  if template_id == 117 then
    return true
  end

  -- Sequence Reset Message
  if template_id == 111 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
ice_icefutures_bgw_sbe_v7_0.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 8 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(8, 2):le_uint()

  if value == 7 then
    return true
  end

  return false
end

-- Verify Version Field
ice_icefutures_bgw_sbe_v7_0.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 10 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(10, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Dissector Heuristic for Ice IceFutures Bgw Sbe 7.0 (Tcp)
local function omi_ice_icefutures_bgw_sbe_v7_0_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not ice_icefutures_bgw_sbe_v7_0.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not ice_icefutures_bgw_sbe_v7_0.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not ice_icefutures_bgw_sbe_v7_0.version.verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not ice_icefutures_bgw_sbe_v7_0.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_ice_icefutures_bgw_sbe_v7_0
  omi_ice_icefutures_bgw_sbe_v7_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Ice IceFutures Bgw Sbe 7.0
omi_ice_icefutures_bgw_sbe_v7_0:register_heuristic("tcp", omi_ice_icefutures_bgw_sbe_v7_0_tcp_heuristic)

-- Register Ice IceFutures Bgw Sbe 7.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_ice_icefutures_bgw_sbe_v7_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Intercontinental Exchange
--   Version: 7.0
--   Date: Friday, October 24, 2025
--   Specification: ICE Binary Order and Utility Service API Message Specification - Version 2.6.3 - Final - 10.24.2025.pdf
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
