-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Binance BinanceSpot FixApi Sbe 1.2 Protocol
local omi_binance_binancespot_fixapi_sbe_v1_2 = Proto("Omi.Binance.BinanceSpot.FixApi.Sbe.v1.2", "Binance BinanceSpot FixApi Sbe 1.2")

-- Protocol table
local binance_binancespot_fixapi_sbe_v1_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Binance BinanceSpot FixApi Sbe 1.2 Fields
omi_binance_binancespot_fixapi_sbe_v1_2.fields.aggregated_book = ProtoField.new("Aggregated Book", "binance.binancespot.fixapi.sbe.v1.2.aggregatedbook", ftypes.UINT8, nil, nil, nil, "AggregatedBook")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.aggressor_indicator = ProtoField.new("Aggressor Indicator", "binance.binancespot.fixapi.sbe.v1.2.aggressorindicator", ftypes.UINT8, nil, nil, nil, "AggressorIndicator")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.aggressor_side = ProtoField.new("Aggressor Side", "binance.binancespot.fixapi.sbe.v1.2.aggressorside", ftypes.STRING, nil, nil, nil, "AggressorSide")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.alloc_id = ProtoField.new("Alloc Id", "binance.binancespot.fixapi.sbe.v1.2.allocid", ftypes.INT64, nil, nil, nil, "AllocID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.block_length = ProtoField.new("Block Length", "binance.binancespot.fixapi.sbe.v1.2.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the root block of the message")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.block_length_uint_16 = ProtoField.new("Block Length uint 16", "binance.binancespot.fixapi.sbe.v1.2.blocklengthuint16", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.block_length_uint_8 = ProtoField.new("Block Length uint 8", "binance.binancespot.fixapi.sbe.v1.2.blocklengthuint8", ftypes.UINT8, nil, nil, nil, "blockLength")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_cl_ord_id = ProtoField.new("Cancel Cl Ord Id", "binance.binancespot.fixapi.sbe.v1.2.cancelclordid", ftypes.STRING, nil, nil, nil, "CancelClOrdID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_cl_ord_id_data = ProtoField.new("Cancel Cl Ord Id Data", "binance.binancespot.fixapi.sbe.v1.2.cancelclordiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_cl_ord_id_length = ProtoField.new("Cancel Cl Ord Id Length", "binance.binancespot.fixapi.sbe.v1.2.cancelclordidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_restrictions = ProtoField.new("Cancel Restrictions", "binance.binancespot.fixapi.sbe.v1.2.cancelrestrictions", ftypes.UINT8, nil, nil, nil, "CancelRestrictions")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cash_order_qty = ProtoField.new("Cash Order Qty", "binance.binancespot.fixapi.sbe.v1.2.cashorderqty", ftypes.INT64, nil, nil, nil, "CashOrderQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_list_id = ProtoField.new("Cl List Id", "binance.binancespot.fixapi.sbe.v1.2.cllistid", ftypes.STRING, nil, nil, nil, "ClListID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_list_id_data = ProtoField.new("Cl List Id Data", "binance.binancespot.fixapi.sbe.v1.2.cllistiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_list_id_length = ProtoField.new("Cl List Id Length", "binance.binancespot.fixapi.sbe.v1.2.cllistidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "binance.binancespot.fixapi.sbe.v1.2.clordid", ftypes.STRING, nil, nil, nil, "ClOrdID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_ord_id_data = ProtoField.new("Cl Ord Id Data", "binance.binancespot.fixapi.sbe.v1.2.clordiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_ord_id_length = ProtoField.new("Cl Ord Id Length", "binance.binancespot.fixapi.sbe.v1.2.clordidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.contingency_type = ProtoField.new("Contingency Type", "binance.binancespot.fixapi.sbe.v1.2.contingencytype", ftypes.UINT8, nil, nil, nil, "ContingencyType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.contingency_type_optional = ProtoField.new("Contingency Type Optional", "binance.binancespot.fixapi.sbe.v1.2.contingencytypeoptional", ftypes.UINT8, nil, nil, nil, "ContingencyType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_order_id = ProtoField.new("Counter Order Id", "binance.binancespot.fixapi.sbe.v1.2.counterorderid", ftypes.INT64, nil, nil, nil, "CounterOrderID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_symbol = ProtoField.new("Counter Symbol", "binance.binancespot.fixapi.sbe.v1.2.countersymbol", ftypes.STRING, nil, nil, nil, "CounterSymbol data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_symbol_data = ProtoField.new("Counter Symbol Data", "binance.binancespot.fixapi.sbe.v1.2.countersymboldata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_symbol_length = ProtoField.new("Counter Symbol Length", "binance.binancespot.fixapi.sbe.v1.2.countersymbollength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_qty = ProtoField.new("Cum Qty", "binance.binancespot.fixapi.sbe.v1.2.cumqty", ftypes.INT64, nil, nil, nil, "CumQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_quote_qty = ProtoField.new("Cum Quote Qty", "binance.binancespot.fixapi.sbe.v1.2.cumquoteqty", ftypes.INT64, nil, nil, nil, "CumQuoteQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.currency = ProtoField.new("Currency", "binance.binancespot.fixapi.sbe.v1.2.currency", ftypes.STRING, nil, nil, nil, "Currency data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.currency_data = ProtoField.new("Currency Data", "binance.binancespot.fixapi.sbe.v1.2.currencydata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.currency_length = ProtoField.new("Currency Length", "binance.binancespot.fixapi.sbe.v1.2.currencylength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cxl_rej_response_to = ProtoField.new("Cxl Rej Response To", "binance.binancespot.fixapi.sbe.v1.2.cxlrejresponseto", ftypes.STRING, nil, nil, nil, "CxlRejResponseTo")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.drop_copy_flag = ProtoField.new("Drop Copy Flag", "binance.binancespot.fixapi.sbe.v1.2.dropcopyflag", ftypes.UINT8, nil, nil, nil, "DropCopyFlag")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.effective_self_trade_prevention_mode = ProtoField.new("Effective Self Trade Prevention Mode", "binance.binancespot.fixapi.sbe.v1.2.effectiveselftradepreventionmode", ftypes.STRING, nil, nil, nil, "EffectiveSelfTradePreventionMode")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.encoding_type = ProtoField.new("Encoding Type", "binance.binancespot.fixapi.sbe.v1.2.encodingtype", ftypes.UINT16, nil, nil, nil, "Sbe little endian encoding type: only 0xEB50 is supported")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.encrypt_method = ProtoField.new("Encrypt Method", "binance.binancespot.fixapi.sbe.v1.2.encryptmethod", ftypes.UINT8, nil, nil, nil, "EncryptMethod")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.end_price_range = ProtoField.new("End Price Range", "binance.binancespot.fixapi.sbe.v1.2.endpricerange", ftypes.INT64, nil, nil, nil, "EndPriceRange")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_code = ProtoField.new("Error Code", "binance.binancespot.fixapi.sbe.v1.2.errorcode", ftypes.INT32, nil, nil, nil, "ErrorCode")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_code_optional = ProtoField.new("Error Code Optional", "binance.binancespot.fixapi.sbe.v1.2.errorcodeoptional", ftypes.INT32, nil, nil, nil, "ErrorCode")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_text = ProtoField.new("Error Text", "binance.binancespot.fixapi.sbe.v1.2.errortext", ftypes.STRING, nil, nil, nil, "ErrorText data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_text_data = ProtoField.new("Error Text Data", "binance.binancespot.fixapi.sbe.v1.2.errortextdata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_text_length = ProtoField.new("Error Text Length", "binance.binancespot.fixapi.sbe.v1.2.errortextlength", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.exec_id = ProtoField.new("Exec Id", "binance.binancespot.fixapi.sbe.v1.2.execid", ftypes.INT64, nil, nil, nil, "ExecID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.exec_inst = ProtoField.new("Exec Inst", "binance.binancespot.fixapi.sbe.v1.2.execinst", ftypes.STRING, nil, nil, nil, "ExecInst")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.exec_type = ProtoField.new("Exec Type", "binance.binancespot.fixapi.sbe.v1.2.exectype", ftypes.STRING, nil, nil, nil, "ExecType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message_misc_fees_group = ProtoField.new("Execution Report Message Misc Fees Group", "binance.binancespot.fixapi.sbe.v1.2.executionreportmessagemiscfeesgroup", ftypes.STRING, nil, nil, nil, "MiscFees")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message_misc_fees_groups = ProtoField.new("Execution Report Message Misc Fees Groups", "binance.binancespot.fixapi.sbe.v1.2.executionreportmessagemiscfeesgroups", ftypes.STRING, nil, nil, nil, "MiscFees Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_type = ProtoField.new("Execution Report Type", "binance.binancespot.fixapi.sbe.v1.2.executionreporttype", ftypes.UINT8, nil, nil, nil, "ExecutionReportType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.expiry_reason = ProtoField.new("Expiry Reason", "binance.binancespot.fixapi.sbe.v1.2.expiryreason", ftypes.UINT8, nil, nil, nil, "ExpiryReason")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.exponent = ProtoField.new("Exponent", "binance.binancespot.fixapi.sbe.v1.2.exponent", ftypes.INT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.first_book_update_id = ProtoField.new("First Book Update Id", "binance.binancespot.fixapi.sbe.v1.2.firstbookupdateid", ftypes.INT64, nil, nil, nil, "FirstBookUpdateID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.group_size_16_encoding = ProtoField.new("Group Size 16 Encoding", "binance.binancespot.fixapi.sbe.v1.2.groupsize16encoding", ftypes.STRING, nil, nil, nil, "groupSize16Encoding")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.group_size_32_encoding = ProtoField.new("Group Size 32 Encoding", "binance.binancespot.fixapi.sbe.v1.2.groupsize32encoding", ftypes.STRING, nil, nil, nil, "groupSize32Encoding")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.group_size_8_encoding = ProtoField.new("Group Size 8 Encoding", "binance.binancespot.fixapi.sbe.v1.2.groupsize8encoding", ftypes.STRING, nil, nil, nil, "groupSize8Encoding")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.headline = ProtoField.new("Headline", "binance.binancespot.fixapi.sbe.v1.2.headline", ftypes.STRING, nil, nil, nil, "Headline data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.headline_data = ProtoField.new("Headline Data", "binance.binancespot.fixapi.sbe.v1.2.headlinedata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.headline_length = ProtoField.new("Headline Length", "binance.binancespot.fixapi.sbe.v1.2.headlinelength", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "binance.binancespot.fixapi.sbe.v1.2.heartbtint", ftypes.UINT32, nil, nil, nil, "HeartBtInt")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message_related_sym_group = ProtoField.new("Instrument List Message Related Sym Group", "binance.binancespot.fixapi.sbe.v1.2.instrumentlistmessagerelatedsymgroup", ftypes.STRING, nil, nil, nil, "RelatedSym")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message_related_sym_groups = ProtoField.new("Instrument List Message Related Sym Groups", "binance.binancespot.fixapi.sbe.v1.2.instrumentlistmessagerelatedsymgroups", ftypes.STRING, nil, nil, nil, "RelatedSym Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_request_type = ProtoField.new("Instrument List Request Type", "binance.binancespot.fixapi.sbe.v1.2.instrumentlistrequesttype", ftypes.UINT8, nil, nil, nil, "InstrumentListRequestType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_req_id = ProtoField.new("Instrument Req Id", "binance.binancespot.fixapi.sbe.v1.2.instrumentreqid", ftypes.STRING, nil, nil, nil, "InstrumentReqID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_req_id_data = ProtoField.new("Instrument Req Id Data", "binance.binancespot.fixapi.sbe.v1.2.instrumentreqiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_req_id_length = ProtoField.new("Instrument Req Id Length", "binance.binancespot.fixapi.sbe.v1.2.instrumentreqidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_book_update_id = ProtoField.new("Last Book Update Id", "binance.binancespot.fixapi.sbe.v1.2.lastbookupdateid", ftypes.INT64, nil, nil, nil, "LastBookUpdateID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_book_update_id_optional = ProtoField.new("Last Book Update Id Optional", "binance.binancespot.fixapi.sbe.v1.2.lastbookupdateidoptional", ftypes.INT64, nil, nil, nil, "LastBookUpdateID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_prevented_qty = ProtoField.new("Last Prevented Qty", "binance.binancespot.fixapi.sbe.v1.2.lastpreventedqty", ftypes.INT64, nil, nil, nil, "LastPreventedQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_px = ProtoField.new("Last Px", "binance.binancespot.fixapi.sbe.v1.2.lastpx", ftypes.INT64, nil, nil, nil, "LastPx")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_qty = ProtoField.new("Last Qty", "binance.binancespot.fixapi.sbe.v1.2.lastqty", ftypes.INT64, nil, nil, nil, "LastQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.leaves_qty = ProtoField.new("Leaves Qty", "binance.binancespot.fixapi.sbe.v1.2.leavesqty", ftypes.INT64, nil, nil, nil, "LeavesQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_count = ProtoField.new("Limit Count", "binance.binancespot.fixapi.sbe.v1.2.limitcount", ftypes.UINT64, nil, nil, nil, "LimitCount")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_max = ProtoField.new("Limit Max", "binance.binancespot.fixapi.sbe.v1.2.limitmax", ftypes.UINT64, nil, nil, nil, "LimitMax")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_reset_interval = ProtoField.new("Limit Reset Interval", "binance.binancespot.fixapi.sbe.v1.2.limitresetinterval", ftypes.UINT32, nil, nil, nil, "LimitResetInterval")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_reset_interval_resolution = ProtoField.new("Limit Reset Interval Resolution", "binance.binancespot.fixapi.sbe.v1.2.limitresetintervalresolution", ftypes.STRING, nil, nil, nil, "LimitResetIntervalResolution")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message_limit_indicators_group = ProtoField.new("Limit Response Message Limit Indicators Group", "binance.binancespot.fixapi.sbe.v1.2.limitresponsemessagelimitindicatorsgroup", ftypes.STRING, nil, nil, nil, "LimitIndicators")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message_limit_indicators_groups = ProtoField.new("Limit Response Message Limit Indicators Groups", "binance.binancespot.fixapi.sbe.v1.2.limitresponsemessagelimitindicatorsgroups", ftypes.STRING, nil, nil, nil, "LimitIndicators Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_type = ProtoField.new("Limit Type", "binance.binancespot.fixapi.sbe.v1.2.limittype", ftypes.STRING, nil, nil, nil, "LimitType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_id = ProtoField.new("List Id", "binance.binancespot.fixapi.sbe.v1.2.listid", ftypes.INT64, nil, nil, nil, "ListID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_order_status = ProtoField.new("List Order Status", "binance.binancespot.fixapi.sbe.v1.2.listorderstatus", ftypes.UINT8, nil, nil, nil, "ListOrderStatus")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_reject_reason = ProtoField.new("List Reject Reason", "binance.binancespot.fixapi.sbe.v1.2.listrejectreason", ftypes.UINT8, nil, nil, nil, "ListRejectReason")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_list_triggering_instructions_group = ProtoField.new("List Status Message List Triggering Instructions Group", "binance.binancespot.fixapi.sbe.v1.2.liststatusmessagelisttriggeringinstructionsgroup", ftypes.STRING, nil, nil, nil, "ListTriggeringInstructions")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_list_triggering_instructions_groups = ProtoField.new("List Status Message List Triggering Instructions Groups", "binance.binancespot.fixapi.sbe.v1.2.liststatusmessagelisttriggeringinstructionsgroups", ftypes.STRING, nil, nil, nil, "ListTriggeringInstructions Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_orders_group = ProtoField.new("List Status Message Orders Group", "binance.binancespot.fixapi.sbe.v1.2.liststatusmessageordersgroup", ftypes.STRING, nil, nil, nil, "Orders")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_orders_groups = ProtoField.new("List Status Message Orders Groups", "binance.binancespot.fixapi.sbe.v1.2.liststatusmessageordersgroups", ftypes.STRING, nil, nil, nil, "Orders Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_type = ProtoField.new("List Status Type", "binance.binancespot.fixapi.sbe.v1.2.liststatustype", ftypes.UINT8, nil, nil, nil, "ListStatusType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_trigger_action = ProtoField.new("List Trigger Action", "binance.binancespot.fixapi.sbe.v1.2.listtriggeraction", ftypes.STRING, nil, nil, nil, "ListTriggerAction")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_trigger_trigger_index = ProtoField.new("List Trigger Trigger Index", "binance.binancespot.fixapi.sbe.v1.2.listtriggertriggerindex", ftypes.UINT8, nil, nil, nil, "ListTriggerTriggerIndex")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_trigger_type = ProtoField.new("List Trigger Type", "binance.binancespot.fixapi.sbe.v1.2.listtriggertype", ftypes.STRING, nil, nil, nil, "ListTriggerType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_asks_group = ProtoField.new("Market Data Incremental Book Ticker Message M D Entries Asks Group", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementalbooktickermessagemdentriesasksgroup", ftypes.STRING, nil, nil, nil, "MDEntriesAsks")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_asks_groups = ProtoField.new("Market Data Incremental Book Ticker Message M D Entries Asks Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementalbooktickermessagemdentriesasksgroups", ftypes.STRING, nil, nil, nil, "MDEntriesAsks Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_bids_group = ProtoField.new("Market Data Incremental Book Ticker Message M D Entries Bids Group", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementalbooktickermessagemdentriesbidsgroup", ftypes.STRING, nil, nil, nil, "MDEntriesBids")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_bids_groups = ProtoField.new("Market Data Incremental Book Ticker Message M D Entries Bids Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementalbooktickermessagemdentriesbidsgroups", ftypes.STRING, nil, nil, nil, "MDEntriesBids Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_asks_group = ProtoField.new("Market Data Incremental Depth Message M D Entries Asks Group", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaldepthmessagemdentriesasksgroup", ftypes.STRING, nil, nil, nil, "MDEntriesAsks")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_asks_groups = ProtoField.new("Market Data Incremental Depth Message M D Entries Asks Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaldepthmessagemdentriesasksgroups", ftypes.STRING, nil, nil, nil, "MDEntriesAsks Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_bids_group = ProtoField.new("Market Data Incremental Depth Message M D Entries Bids Group", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaldepthmessagemdentriesbidsgroup", ftypes.STRING, nil, nil, nil, "MDEntriesBids")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_bids_groups = ProtoField.new("Market Data Incremental Depth Message M D Entries Bids Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaldepthmessagemdentriesbidsgroups", ftypes.STRING, nil, nil, nil, "MDEntriesBids Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message_m_d_entries_group = ProtoField.new("Market Data Incremental Trade Message M D Entries Group", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaltrademessagemdentriesgroup", ftypes.STRING, nil, nil, nil, "MDEntries")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message_m_d_entries_groups = ProtoField.new("Market Data Incremental Trade Message M D Entries Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaltrademessagemdentriesgroups", ftypes.STRING, nil, nil, nil, "MDEntries Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_m_d_entry_types_group = ProtoField.new("Market Data Request Message M D Entry Types Group", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestmessagemdentrytypesgroup", ftypes.STRING, nil, nil, nil, "MDEntryTypes")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_m_d_entry_types_groups = ProtoField.new("Market Data Request Message M D Entry Types Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestmessagemdentrytypesgroups", ftypes.STRING, nil, nil, nil, "MDEntryTypes Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_related_sym_group = ProtoField.new("Market Data Request Message Related Sym Group", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestmessagerelatedsymgroup", ftypes.STRING, nil, nil, nil, "RelatedSym")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_related_sym_groups = ProtoField.new("Market Data Request Message Related Sym Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestmessagerelatedsymgroups", ftypes.STRING, nil, nil, nil, "RelatedSym Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_asks_group = ProtoField.new("Market Data Snapshot Message M D Entries Asks Group", "binance.binancespot.fixapi.sbe.v1.2.marketdatasnapshotmessagemdentriesasksgroup", ftypes.STRING, nil, nil, nil, "MDEntriesAsks")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_asks_groups = ProtoField.new("Market Data Snapshot Message M D Entries Asks Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdatasnapshotmessagemdentriesasksgroups", ftypes.STRING, nil, nil, nil, "MDEntriesAsks Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_bids_group = ProtoField.new("Market Data Snapshot Message M D Entries Bids Group", "binance.binancespot.fixapi.sbe.v1.2.marketdatasnapshotmessagemdentriesbidsgroup", ftypes.STRING, nil, nil, nil, "MDEntriesBids")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_bids_groups = ProtoField.new("Market Data Snapshot Message M D Entries Bids Groups", "binance.binancespot.fixapi.sbe.v1.2.marketdatasnapshotmessagemdentriesbidsgroups", ftypes.STRING, nil, nil, nil, "MDEntriesBids Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_depth = ProtoField.new("Market Depth", "binance.binancespot.fixapi.sbe.v1.2.marketdepth", ftypes.UINT16, nil, nil, nil, "MarketDepth")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_max_trade_vol = ProtoField.new("Market Max Trade Vol", "binance.binancespot.fixapi.sbe.v1.2.marketmaxtradevol", ftypes.INT64, nil, nil, nil, "MarketMaxTradeVol")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_qty_increment = ProtoField.new("Market Min Qty Increment", "binance.binancespot.fixapi.sbe.v1.2.marketminqtyincrement", ftypes.INT64, nil, nil, nil, "MarketMinQtyIncrement")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_trade_vol = ProtoField.new("Market Min Trade Vol", "binance.binancespot.fixapi.sbe.v1.2.marketmintradevol", ftypes.INT64, nil, nil, nil, "MarketMinTradeVol")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "binance.binancespot.fixapi.sbe.v1.2.masscancelrejectreason", ftypes.UINT8, nil, nil, nil, "MassCancelRejectReason")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.mass_cancel_request_type = ProtoField.new("Mass Cancel Request Type", "binance.binancespot.fixapi.sbe.v1.2.masscancelrequesttype", ftypes.STRING, nil, nil, nil, "MassCancelRequestType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.mass_cancel_response = ProtoField.new("Mass Cancel Response", "binance.binancespot.fixapi.sbe.v1.2.masscancelresponse", ftypes.STRING, nil, nil, nil, "MassCancelResponse")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.match_type = ProtoField.new("Match Type", "binance.binancespot.fixapi.sbe.v1.2.matchtype", ftypes.STRING, nil, nil, nil, "MatchType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_floor = ProtoField.new("Max Floor", "binance.binancespot.fixapi.sbe.v1.2.maxfloor", ftypes.INT64, nil, nil, nil, "MaxFloor")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_trade_vol = ProtoField.new("Max Trade Vol", "binance.binancespot.fixapi.sbe.v1.2.maxtradevol", ftypes.INT64, nil, nil, nil, "MaxTradeVol")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_px = ProtoField.new("Md Entry Px", "binance.binancespot.fixapi.sbe.v1.2.mdentrypx", ftypes.INT64, nil, nil, nil, "MDEntryPx")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size = ProtoField.new("Md Entry Size", "binance.binancespot.fixapi.sbe.v1.2.mdentrysize", ftypes.INT64, nil, nil, nil, "MDEntrySize")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size_optional = ProtoField.new("Md Entry Size Optional", "binance.binancespot.fixapi.sbe.v1.2.mdentrysizeoptional", ftypes.INT64, nil, nil, nil, "MDEntrySize")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_type = ProtoField.new("Md Entry Type", "binance.binancespot.fixapi.sbe.v1.2.mdentrytype", ftypes.STRING, nil, nil, nil, "MDEntryType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_id = ProtoField.new("Md Req Id", "binance.binancespot.fixapi.sbe.v1.2.mdreqid", ftypes.STRING, nil, nil, nil, "MDReqID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_id_data = ProtoField.new("Md Req Id Data", "binance.binancespot.fixapi.sbe.v1.2.mdreqiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_id_length = ProtoField.new("Md Req Id Length", "binance.binancespot.fixapi.sbe.v1.2.mdreqidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_rej_reason = ProtoField.new("Md Req Rej Reason", "binance.binancespot.fixapi.sbe.v1.2.mdreqrejreason", ftypes.STRING, nil, nil, nil, "MDReqRejReason")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.message_handling = ProtoField.new("Message Handling", "binance.binancespot.fixapi.sbe.v1.2.messagehandling", ftypes.UINT8, nil, nil, nil, "MessageHandling")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.message_length = ProtoField.new("Message Length", "binance.binancespot.fixapi.sbe.v1.2.messagelength", ftypes.UINT32, nil, nil, nil, "Length of the message, the framing header included")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_price_increment = ProtoField.new("Min Price Increment", "binance.binancespot.fixapi.sbe.v1.2.minpriceincrement", ftypes.INT64, nil, nil, nil, "MinPriceIncrement")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_qty_increment = ProtoField.new("Min Qty Increment", "binance.binancespot.fixapi.sbe.v1.2.minqtyincrement", ftypes.INT64, nil, nil, nil, "MinQtyIncrement")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_trade_vol = ProtoField.new("Min Trade Vol", "binance.binancespot.fixapi.sbe.v1.2.mintradevol", ftypes.INT64, nil, nil, nil, "MinTradeVol")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_amt = ProtoField.new("Misc Fee Amt", "binance.binancespot.fixapi.sbe.v1.2.miscfeeamt", ftypes.INT64, nil, nil, nil, "MiscFeeAmt")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_curr = ProtoField.new("Misc Fee Curr", "binance.binancespot.fixapi.sbe.v1.2.miscfeecurr", ftypes.STRING, nil, nil, nil, "MiscFeeCurr data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_curr_data = ProtoField.new("Misc Fee Curr Data", "binance.binancespot.fixapi.sbe.v1.2.miscfeecurrdata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_curr_length = ProtoField.new("Misc Fee Curr Length", "binance.binancespot.fixapi.sbe.v1.2.miscfeecurrlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_type = ProtoField.new("Misc Fee Type", "binance.binancespot.fixapi.sbe.v1.2.miscfeetype", ftypes.UINT8, nil, nil, nil, "MiscFeeType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_list_triggering_instructions_group = ProtoField.new("New Order List Message List Triggering Instructions Group", "binance.binancespot.fixapi.sbe.v1.2.neworderlistmessagelisttriggeringinstructionsgroup", ftypes.STRING, nil, nil, nil, "ListTriggeringInstructions")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_list_triggering_instructions_groups = ProtoField.new("New Order List Message List Triggering Instructions Groups", "binance.binancespot.fixapi.sbe.v1.2.neworderlistmessagelisttriggeringinstructionsgroups", ftypes.STRING, nil, nil, nil, "ListTriggeringInstructions Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_orders_group = ProtoField.new("New Order List Message Orders Group", "binance.binancespot.fixapi.sbe.v1.2.neworderlistmessageordersgroup", ftypes.STRING, nil, nil, nil, "Orders")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_orders_groups = ProtoField.new("New Order List Message Orders Groups", "binance.binancespot.fixapi.sbe.v1.2.neworderlistmessageordersgroups", ftypes.STRING, nil, nil, nil, "Orders Block")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.num_in_group_uint_16 = ProtoField.new("Num In Group uint 16", "binance.binancespot.fixapi.sbe.v1.2.numingroupuint16", ftypes.UINT16, nil, nil, nil, "numInGroup")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.num_in_group_uint_32 = ProtoField.new("Num In Group uint 32", "binance.binancespot.fixapi.sbe.v1.2.numingroupuint32", ftypes.UINT32, nil, nil, nil, "numInGroup")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.num_in_group_uint_8 = ProtoField.new("Num In Group uint 8", "binance.binancespot.fixapi.sbe.v1.2.numingroupuint8", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.opo = ProtoField.new("Opo", "binance.binancespot.fixapi.sbe.v1.2.opo", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ord_rej_reason = ProtoField.new("Ord Rej Reason", "binance.binancespot.fixapi.sbe.v1.2.ordrejreason", ftypes.UINT8, nil, nil, nil, "OrdRejReason")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ord_status = ProtoField.new("Ord Status", "binance.binancespot.fixapi.sbe.v1.2.ordstatus", ftypes.STRING, nil, nil, nil, "OrdStatus")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ord_type = ProtoField.new("Ord Type", "binance.binancespot.fixapi.sbe.v1.2.ordtype", ftypes.STRING, nil, nil, nil, "OrdType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_request_and_new_order_single_mode = ProtoField.new("Order Cancel Request And New Order Single Mode", "binance.binancespot.fixapi.sbe.v1.2.ordercancelrequestandnewordersinglemode", ftypes.UINT8, nil, nil, nil, "OrderCancelRequestAndNewOrderSingleMode")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_capacity = ProtoField.new("Order Capacity", "binance.binancespot.fixapi.sbe.v1.2.ordercapacity", ftypes.STRING, nil, nil, nil, "OrderCapacity")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_creation_time_utc = ProtoField.new("Order Creation Time", "binance.binancespot.fixapi.sbe.v1.2.ordercreationtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "OrderCreationTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_creation_time = ProtoField.new("Order Creation Time", "binance.binancespot.fixapi.sbe.v1.2.ordercreationtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "OrderCreationTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_id = ProtoField.new("Order Id", "binance.binancespot.fixapi.sbe.v1.2.orderid", ftypes.INT64, nil, nil, nil, "OrderID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty = ProtoField.new("Order Qty", "binance.binancespot.fixapi.sbe.v1.2.orderqty", ftypes.INT64, nil, nil, nil, "OrderQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty_optional = ProtoField.new("Order Qty Optional", "binance.binancespot.fixapi.sbe.v1.2.orderqtyoptional", ftypes.INT64, nil, nil, nil, "OrderQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_rate_limit_exceeded_mode = ProtoField.new("Order Rate Limit Exceeded Mode", "binance.binancespot.fixapi.sbe.v1.2.orderratelimitexceededmode", ftypes.UINT8, nil, nil, nil, "OrderRateLimitExceededMode")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_list_id = ProtoField.new("Orig Cl List Id", "binance.binancespot.fixapi.sbe.v1.2.origcllistid", ftypes.STRING, nil, nil, nil, "OrigClListID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_list_id_data = ProtoField.new("Orig Cl List Id Data", "binance.binancespot.fixapi.sbe.v1.2.origcllistiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_list_id_length = ProtoField.new("Orig Cl List Id Length", "binance.binancespot.fixapi.sbe.v1.2.origcllistidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "binance.binancespot.fixapi.sbe.v1.2.origclordid", ftypes.STRING, nil, nil, nil, "OrigClOrdID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_ord_id_data = ProtoField.new("Orig Cl Ord Id Data", "binance.binancespot.fixapi.sbe.v1.2.origclordiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_ord_id_length = ProtoField.new("Orig Cl Ord Id Length", "binance.binancespot.fixapi.sbe.v1.2.origclordidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_move_type = ProtoField.new("Peg Move Type", "binance.binancespot.fixapi.sbe.v1.2.pegmovetype", ftypes.UINT8, nil, nil, nil, "PegMoveType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_offset_type = ProtoField.new("Peg Offset Type", "binance.binancespot.fixapi.sbe.v1.2.pegoffsettype", ftypes.STRING, nil, nil, nil, "PegOffsetType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_offset_value = ProtoField.new("Peg Offset Value", "binance.binancespot.fixapi.sbe.v1.2.pegoffsetvalue", ftypes.UINT8, nil, nil, nil, "PegOffsetValue")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_price_type = ProtoField.new("Peg Price Type", "binance.binancespot.fixapi.sbe.v1.2.pegpricetype", ftypes.STRING, nil, nil, nil, "PegPriceType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.pegged_price = ProtoField.new("Pegged Price", "binance.binancespot.fixapi.sbe.v1.2.peggedprice", ftypes.INT64, nil, nil, nil, "PeggedPrice")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_price = ProtoField.new("Prevented Execution Price", "binance.binancespot.fixapi.sbe.v1.2.preventedexecutionprice", ftypes.INT64, nil, nil, nil, "PreventedExecutionPrice")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_qty = ProtoField.new("Prevented Execution Qty", "binance.binancespot.fixapi.sbe.v1.2.preventedexecutionqty", ftypes.INT64, nil, nil, nil, "PreventedExecutionQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_match_id = ProtoField.new("Prevented Match Id", "binance.binancespot.fixapi.sbe.v1.2.preventedmatchid", ftypes.INT64, nil, nil, nil, "PreventedMatchID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_qty = ProtoField.new("Prevented Qty", "binance.binancespot.fixapi.sbe.v1.2.preventedqty", ftypes.INT64, nil, nil, nil, "PreventedQty")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.price = ProtoField.new("Price", "binance.binancespot.fixapi.sbe.v1.2.price", ftypes.INT64)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.price_exponent = ProtoField.new("Price Exponent", "binance.binancespot.fixapi.sbe.v1.2.priceexponent", ftypes.INT8, nil, nil, nil, "PriceExponent")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.qty_exponent = ProtoField.new("Qty Exponent", "binance.binancespot.fixapi.sbe.v1.2.qtyexponent", ftypes.INT8, nil, nil, nil, "QtyExponent")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.quote_notional_limit = ProtoField.new("Quote Notional Limit", "binance.binancespot.fixapi.sbe.v1.2.quotenotionallimit", ftypes.INT64, nil, nil, nil, "QuoteNotionalLimit")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.raw_data = ProtoField.new("Raw Data", "binance.binancespot.fixapi.sbe.v1.2.rawdata", ftypes.STRING, nil, nil, nil, "RawData data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.raw_data_data = ProtoField.new("Raw Data Data", "binance.binancespot.fixapi.sbe.v1.2.rawdatadata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.raw_data_length = ProtoField.new("Raw Data Length", "binance.binancespot.fixapi.sbe.v1.2.rawdatalength", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.recv_window = ProtoField.new("Recv Window", "binance.binancespot.fixapi.sbe.v1.2.recvwindow", ftypes.UINT32, nil, nil, nil, "RecvWindow")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_msg_type = ProtoField.new("Ref Msg Type", "binance.binancespot.fixapi.sbe.v1.2.refmsgtype", ftypes.STRING, nil, nil, nil, "RefMsgType data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_msg_type_data = ProtoField.new("Ref Msg Type Data", "binance.binancespot.fixapi.sbe.v1.2.refmsgtypedata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_msg_type_length = ProtoField.new("Ref Msg Type Length", "binance.binancespot.fixapi.sbe.v1.2.refmsgtypelength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_seq_num = ProtoField.new("Ref Seq Num", "binance.binancespot.fixapi.sbe.v1.2.refseqnum", ftypes.UINT32, nil, nil, nil, "RefSeqNum")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_tag_id = ProtoField.new("Ref Tag Id", "binance.binancespot.fixapi.sbe.v1.2.reftagid", ftypes.UINT32, nil, nil, nil, "RefTagID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.req_id = ProtoField.new("Req Id", "binance.binancespot.fixapi.sbe.v1.2.reqid", ftypes.STRING, nil, nil, nil, "ReqID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.req_id_data = ProtoField.new("Req Id Data", "binance.binancespot.fixapi.sbe.v1.2.reqiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.req_id_length = ProtoField.new("Req Id Length", "binance.binancespot.fixapi.sbe.v1.2.reqidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.reset_seq_num_flag = ProtoField.new("Reset Seq Num Flag", "binance.binancespot.fixapi.sbe.v1.2.resetseqnumflag", ftypes.UINT8, nil, nil, nil, "ResetSeqNumFlag")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.response_mode = ProtoField.new("Response Mode", "binance.binancespot.fixapi.sbe.v1.2.responsemode", ftypes.UINT8, nil, nil, nil, "ResponseMode")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.sbe_schema_id_version_deprecated = ProtoField.new("Sbe Schema Id Version Deprecated", "binance.binancespot.fixapi.sbe.v1.2.sbeschemaidversiondeprecated", ftypes.UINT8, nil, nil, nil, "SbeSchemaIdVersionDeprecated")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.schema_id = ProtoField.new("Schema Id", "binance.binancespot.fixapi.sbe.v1.2.schemaid", ftypes.UINT16, nil, nil, nil, "Id of the schema the message belongs to")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_external_account_id = ProtoField.new("Secondary External Account Id", "binance.binancespot.fixapi.sbe.v1.2.secondaryexternalaccountid", ftypes.INT64, nil, nil, nil, "SecondaryExternalAccountID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_order_id = ProtoField.new("Secondary Order Id", "binance.binancespot.fixapi.sbe.v1.2.secondaryorderid", ftypes.INT64, nil, nil, nil, "SecondaryOrderID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_symbol = ProtoField.new("Secondary Symbol", "binance.binancespot.fixapi.sbe.v1.2.secondarysymbol", ftypes.STRING, nil, nil, nil, "SecondarySymbol data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_symbol_data = ProtoField.new("Secondary Symbol Data", "binance.binancespot.fixapi.sbe.v1.2.secondarysymboldata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_symbol_length = ProtoField.new("Secondary Symbol Length", "binance.binancespot.fixapi.sbe.v1.2.secondarysymbollength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.self_trade_prevention_mode = ProtoField.new("Self Trade Prevention Mode", "binance.binancespot.fixapi.sbe.v1.2.selftradepreventionmode", ftypes.STRING, nil, nil, nil, "SelfTradePreventionMode")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.sender_comp_id = ProtoField.new("Sender Comp Id", "binance.binancespot.fixapi.sbe.v1.2.sendercompid", ftypes.STRING, nil, nil, nil, "SenderCompId data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.sender_comp_id_data = ProtoField.new("Sender Comp Id Data", "binance.binancespot.fixapi.sbe.v1.2.sendercompiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.sender_comp_id_length = ProtoField.new("Sender Comp Id Length", "binance.binancespot.fixapi.sbe.v1.2.sendercompidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.sending_time_utc = ProtoField.new("Sending Time", "binance.binancespot.fixapi.sbe.v1.2.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC timestamp in microseconds of the message")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.sending_time = ProtoField.new("Sending Time", "binance.binancespot.fixapi.sbe.v1.2.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC timestamp in microseconds of the message")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.seq_num = ProtoField.new("Seq Num", "binance.binancespot.fixapi.sbe.v1.2.seqnum", ftypes.UINT32, nil, nil, nil, "Message sequence number")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.session_reject_reason = ProtoField.new("Session Reject Reason", "binance.binancespot.fixapi.sbe.v1.2.sessionrejectreason", ftypes.UINT8, nil, nil, nil, "SessionRejectReason")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.side = ProtoField.new("Side", "binance.binancespot.fixapi.sbe.v1.2.side", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.small_group_size_16_encoding = ProtoField.new("Small Group Size 16 Encoding", "binance.binancespot.fixapi.sbe.v1.2.smallgroupsize16encoding", ftypes.STRING, nil, nil, nil, "smallGroupSize16Encoding")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.small_group_size_8_encoding = ProtoField.new("Small Group Size 8 Encoding", "binance.binancespot.fixapi.sbe.v1.2.smallgroupsize8encoding", ftypes.STRING, nil, nil, nil, "smallGroupSize8Encoding")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.sor = ProtoField.new("Sor", "binance.binancespot.fixapi.sbe.v1.2.sor", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.start_price_range = ProtoField.new("Start Price Range", "binance.binancespot.fixapi.sbe.v1.2.startpricerange", ftypes.INT64, nil, nil, nil, "StartPriceRange")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.strategy_id = ProtoField.new("Strategy Id", "binance.binancespot.fixapi.sbe.v1.2.strategyid", ftypes.INT64, nil, nil, nil, "StrategyID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.subscription_request_type = ProtoField.new("Subscription Request Type", "binance.binancespot.fixapi.sbe.v1.2.subscriptionrequesttype", ftypes.STRING, nil, nil, nil, "SubscriptionRequestType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.symbol = ProtoField.new("Symbol", "binance.binancespot.fixapi.sbe.v1.2.symbol", ftypes.STRING, nil, nil, nil, "Symbol data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.symbol_data = ProtoField.new("Symbol Data", "binance.binancespot.fixapi.sbe.v1.2.symboldata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.symbol_length = ProtoField.new("Symbol Length", "binance.binancespot.fixapi.sbe.v1.2.symbollength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_comp_id = ProtoField.new("Target Comp Id", "binance.binancespot.fixapi.sbe.v1.2.targetcompid", ftypes.STRING, nil, nil, nil, "TargetCompId data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_comp_id_data = ProtoField.new("Target Comp Id Data", "binance.binancespot.fixapi.sbe.v1.2.targetcompiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_comp_id_length = ProtoField.new("Target Comp Id Length", "binance.binancespot.fixapi.sbe.v1.2.targetcompidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_strategy = ProtoField.new("Target Strategy", "binance.binancespot.fixapi.sbe.v1.2.targetstrategy", ftypes.INT32, nil, nil, nil, "TargetStrategy")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.template_id = ProtoField.new("Template Id", "binance.binancespot.fixapi.sbe.v1.2.templateid", ftypes.UINT16, nil, nil, nil, "Template id of the message")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_req_id = ProtoField.new("Test Req Id", "binance.binancespot.fixapi.sbe.v1.2.testreqid", ftypes.STRING, nil, nil, nil, "TestReqID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_req_id_data = ProtoField.new("Test Req Id Data", "binance.binancespot.fixapi.sbe.v1.2.testreqiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_req_id_length = ProtoField.new("Test Req Id Length", "binance.binancespot.fixapi.sbe.v1.2.testreqidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.text = ProtoField.new("Text", "binance.binancespot.fixapi.sbe.v1.2.text", ftypes.STRING, nil, nil, nil, "Text data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.text_data = ProtoField.new("Text Data", "binance.binancespot.fixapi.sbe.v1.2.textdata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.text_length = ProtoField.new("Text Length", "binance.binancespot.fixapi.sbe.v1.2.textlength", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.time_in_force = ProtoField.new("Time In Force", "binance.binancespot.fixapi.sbe.v1.2.timeinforce", ftypes.STRING, nil, nil, nil, "TimeInForce")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.total_affected_orders = ProtoField.new("Total Affected Orders", "binance.binancespot.fixapi.sbe.v1.2.totalaffectedorders", ftypes.INT64, nil, nil, nil, "TotalAffectedOrders")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trade_group_id = ProtoField.new("Trade Group Id", "binance.binancespot.fixapi.sbe.v1.2.tradegroupid", ftypes.INT64, nil, nil, nil, "TradeGroupID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trade_id = ProtoField.new("Trade Id", "binance.binancespot.fixapi.sbe.v1.2.tradeid", ftypes.INT64, nil, nil, nil, "TradeID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trade_id_optional = ProtoField.new("Trade Id Optional", "binance.binancespot.fixapi.sbe.v1.2.tradeidoptional", ftypes.INT64, nil, nil, nil, "TradeID")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trailing_time_utc = ProtoField.new("Trailing Time", "binance.binancespot.fixapi.sbe.v1.2.trailingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "TrailingTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trailing_time = ProtoField.new("Trailing Time", "binance.binancespot.fixapi.sbe.v1.2.trailingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "TrailingTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time_utc = ProtoField.new("Transact Time", "binance.binancespot.fixapi.sbe.v1.2.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "TransactTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time = ProtoField.new("Transact Time", "binance.binancespot.fixapi.sbe.v1.2.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "TransactTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time_optional_utc = ProtoField.new("Transact Time Optional", "binance.binancespot.fixapi.sbe.v1.2.transacttimeoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "TransactTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time_optional = ProtoField.new("Transact Time Optional", "binance.binancespot.fixapi.sbe.v1.2.transacttimeoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "TransactTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_action = ProtoField.new("Trigger Action", "binance.binancespot.fixapi.sbe.v1.2.triggeraction", ftypes.STRING, nil, nil, nil, "TriggerAction")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price = ProtoField.new("Trigger Price", "binance.binancespot.fixapi.sbe.v1.2.triggerprice", ftypes.INT64, nil, nil, nil, "TriggerPrice")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price_direction = ProtoField.new("Trigger Price Direction", "binance.binancespot.fixapi.sbe.v1.2.triggerpricedirection", ftypes.STRING, nil, nil, nil, "TriggerPriceDirection")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price_type = ProtoField.new("Trigger Price Type", "binance.binancespot.fixapi.sbe.v1.2.triggerpricetype", ftypes.STRING, nil, nil, nil, "TriggerPriceType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_trailing_delta_bips = ProtoField.new("Trigger Trailing Delta Bips", "binance.binancespot.fixapi.sbe.v1.2.triggertrailingdeltabips", ftypes.UINT64, nil, nil, nil, "TriggerTrailingDeltaBips")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_type = ProtoField.new("Trigger Type", "binance.binancespot.fixapi.sbe.v1.2.triggertype", ftypes.STRING, nil, nil, nil, "TriggerType")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.username = ProtoField.new("Username", "binance.binancespot.fixapi.sbe.v1.2.username", ftypes.STRING, nil, nil, nil, "Username data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.username_data = ProtoField.new("Username Data", "binance.binancespot.fixapi.sbe.v1.2.usernamedata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.username_length = ProtoField.new("Username Length", "binance.binancespot.fixapi.sbe.v1.2.usernamelength", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.uuid = ProtoField.new("Uuid", "binance.binancespot.fixapi.sbe.v1.2.uuid", ftypes.STRING, nil, nil, nil, "UUID data struct")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.uuid_data = ProtoField.new("Uuid Data", "binance.binancespot.fixapi.sbe.v1.2.uuiddata", ftypes.STRING)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.uuid_length = ProtoField.new("Uuid Length", "binance.binancespot.fixapi.sbe.v1.2.uuidlength", ftypes.UINT8)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.version = ProtoField.new("Version", "binance.binancespot.fixapi.sbe.v1.2.version", ftypes.UINT16, nil, nil, nil, "Version of the schema")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_floor = ProtoField.new("Working Floor", "binance.binancespot.fixapi.sbe.v1.2.workingfloor", ftypes.UINT8, nil, nil, nil, "WorkingFloor")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_indicator = ProtoField.new("Working Indicator", "binance.binancespot.fixapi.sbe.v1.2.workingindicator", ftypes.UINT8, nil, nil, nil, "WorkingIndicator")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_time_utc = ProtoField.new("Working Time", "binance.binancespot.fixapi.sbe.v1.2.workingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "WorkingTime")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_time = ProtoField.new("Working Time", "binance.binancespot.fixapi.sbe.v1.2.workingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "WorkingTime")

-- Binance BinanceSpot FixApi Sbe 1.2 Framing
omi_binance_binancespot_fixapi_sbe_v1_2.fields.message = ProtoField.new("Message", "binance.binancespot.fixapi.sbe.v1.2.message", ftypes.STRING, nil, nil, nil, "One FIX SBE message: the unit the Tcp stream repeats")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.message_header = ProtoField.new("Message Header", "binance.binancespot.fixapi.sbe.v1.2.messageheader", ftypes.STRING, nil, nil, nil, "Template ID and length of message root")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.packet = ProtoField.new("Packet", "binance.binancespot.fixapi.sbe.v1.2.packet", ftypes.STRING, nil, nil, nil, "Binance Spot FIX SBE messages carried by a Tcp segment")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.simple_open_framing_header = ProtoField.new("Simple Open Framing Header", "binance.binancespot.fixapi.sbe.v1.2.simpleopenframingheader", ftypes.STRING, nil, nil, nil, "Framing header so that FIX SBE servers and clients know the length of each message")

-- Binance BinanceSpot FixApi 1.2 Application Messages
omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_ack_message = ProtoField.new("Execution Report Ack Message", "binance.binancespot.fixapi.sbe.v1.2.executionreportackmessage", ftypes.STRING, nil, nil, nil, "ExecutionReportAckMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message = ProtoField.new("Execution Report Message", "binance.binancespot.fixapi.sbe.v1.2.executionreportmessage", ftypes.STRING, nil, nil, nil, "ExecutionReportMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "binance.binancespot.fixapi.sbe.v1.2.heartbeatmessage", ftypes.STRING, nil, nil, nil, "HeartbeatMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message = ProtoField.new("Instrument List Message", "binance.binancespot.fixapi.sbe.v1.2.instrumentlistmessage", ftypes.STRING, nil, nil, nil, "InstrumentListMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_request_message = ProtoField.new("Instrument List Request Message", "binance.binancespot.fixapi.sbe.v1.2.instrumentlistrequestmessage", ftypes.STRING, nil, nil, nil, "InstrumentListRequestMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_query_message = ProtoField.new("Limit Query Message", "binance.binancespot.fixapi.sbe.v1.2.limitquerymessage", ftypes.STRING, nil, nil, nil, "LimitQueryMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message = ProtoField.new("Limit Response Message", "binance.binancespot.fixapi.sbe.v1.2.limitresponsemessage", ftypes.STRING, nil, nil, nil, "LimitResponseMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message = ProtoField.new("List Status Message", "binance.binancespot.fixapi.sbe.v1.2.liststatusmessage", ftypes.STRING, nil, nil, nil, "ListStatusMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.logon_ack_message = ProtoField.new("Logon Ack Message", "binance.binancespot.fixapi.sbe.v1.2.logonackmessage", ftypes.STRING, nil, nil, nil, "LogonAckMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.logon_message = ProtoField.new("Logon Message", "binance.binancespot.fixapi.sbe.v1.2.logonmessage", ftypes.STRING, nil, nil, nil, "LogonMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.logout_message = ProtoField.new("Logout Message", "binance.binancespot.fixapi.sbe.v1.2.logoutmessage", ftypes.STRING, nil, nil, nil, "LogoutMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message = ProtoField.new("Market Data Incremental Book Ticker Message", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementalbooktickermessage", ftypes.STRING, nil, nil, nil, "MarketDataIncrementalBookTickerMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message = ProtoField.new("Market Data Incremental Depth Message", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaldepthmessage", ftypes.STRING, nil, nil, nil, "MarketDataIncrementalDepthMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message = ProtoField.new("Market Data Incremental Trade Message", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaltrademessage", ftypes.STRING, nil, nil, nil, "MarketDataIncrementalTradeMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message = ProtoField.new("Market Data Request Message", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestmessage", ftypes.STRING, nil, nil, nil, "MarketDataRequestMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_reject_message = ProtoField.new("Market Data Request Reject Message", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestrejectmessage", ftypes.STRING, nil, nil, nil, "MarketDataRequestRejectMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message = ProtoField.new("Market Data Snapshot Message", "binance.binancespot.fixapi.sbe.v1.2.marketdatasnapshotmessage", ftypes.STRING, nil, nil, nil, "MarketDataSnapshotMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message = ProtoField.new("New Order List Message", "binance.binancespot.fixapi.sbe.v1.2.neworderlistmessage", ftypes.STRING, nil, nil, nil, "NewOrderListMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_single_message = ProtoField.new("New Order Single Message", "binance.binancespot.fixapi.sbe.v1.2.newordersinglemessage", ftypes.STRING, nil, nil, nil, "NewOrderSingleMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.news_message = ProtoField.new("News Message", "binance.binancespot.fixapi.sbe.v1.2.newsmessage", ftypes.STRING, nil, nil, nil, "NewsMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_amend_keep_priority_request_message = ProtoField.new("Order Amend Keep Priority Request Message", "binance.binancespot.fixapi.sbe.v1.2.orderamendkeeppriorityrequestmessage", ftypes.STRING, nil, nil, nil, "OrderAmendKeepPriorityRequestMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_amend_reject_message = ProtoField.new("Order Amend Reject Message", "binance.binancespot.fixapi.sbe.v1.2.orderamendrejectmessage", ftypes.STRING, nil, nil, nil, "OrderAmendRejectMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_reject_message = ProtoField.new("Order Cancel Reject Message", "binance.binancespot.fixapi.sbe.v1.2.ordercancelrejectmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRejectMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_request_and_new_order_single_message = ProtoField.new("Order Cancel Request And New Order Single Message", "binance.binancespot.fixapi.sbe.v1.2.ordercancelrequestandnewordersinglemessage", ftypes.STRING, nil, nil, nil, "OrderCancelRequestAndNewOrderSingleMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_request_message = ProtoField.new("Order Cancel Request Message", "binance.binancespot.fixapi.sbe.v1.2.ordercancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRequestMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_mass_cancel_report_message = ProtoField.new("Order Mass Cancel Report Message", "binance.binancespot.fixapi.sbe.v1.2.ordermasscancelreportmessage", ftypes.STRING, nil, nil, nil, "OrderMassCancelReportMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_mass_cancel_request_message = ProtoField.new("Order Mass Cancel Request Message", "binance.binancespot.fixapi.sbe.v1.2.ordermasscancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderMassCancelRequestMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.reject_message = ProtoField.new("Reject Message", "binance.binancespot.fixapi.sbe.v1.2.rejectmessage", ftypes.STRING, nil, nil, nil, "RejectMessage")
omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_request_message = ProtoField.new("Test Request Message", "binance.binancespot.fixapi.sbe.v1.2.testrequestmessage", ftypes.STRING, nil, nil, nil, "TestRequestMessage")

-- Binance BinanceSpot FixApi Sbe 1.2 Generated Fields
omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message_misc_fees_group_index = ProtoField.new("Execution Report Message Misc Fees Group Index", "binance.binancespot.fixapi.sbe.v1.2.executionreportmessagemiscfeesgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message_related_sym_group_index = ProtoField.new("Instrument List Message Related Sym Group Index", "binance.binancespot.fixapi.sbe.v1.2.instrumentlistmessagerelatedsymgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message_limit_indicators_group_index = ProtoField.new("Limit Response Message Limit Indicators Group Index", "binance.binancespot.fixapi.sbe.v1.2.limitresponsemessagelimitindicatorsgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_list_triggering_instructions_group_index = ProtoField.new("List Status Message List Triggering Instructions Group Index", "binance.binancespot.fixapi.sbe.v1.2.liststatusmessagelisttriggeringinstructionsgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_orders_group_index = ProtoField.new("List Status Message Orders Group Index", "binance.binancespot.fixapi.sbe.v1.2.liststatusmessageordersgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_asks_group_index = ProtoField.new("Market Data Incremental Book Ticker Message M D Entries Asks Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementalbooktickermessagemdentriesasksgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_bids_group_index = ProtoField.new("Market Data Incremental Book Ticker Message M D Entries Bids Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementalbooktickermessagemdentriesbidsgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_asks_group_index = ProtoField.new("Market Data Incremental Depth Message M D Entries Asks Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaldepthmessagemdentriesasksgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_bids_group_index = ProtoField.new("Market Data Incremental Depth Message M D Entries Bids Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaldepthmessagemdentriesbidsgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message_m_d_entries_group_index = ProtoField.new("Market Data Incremental Trade Message M D Entries Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdataincrementaltrademessagemdentriesgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_m_d_entry_types_group_index = ProtoField.new("Market Data Request Message M D Entry Types Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestmessagemdentrytypesgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_related_sym_group_index = ProtoField.new("Market Data Request Message Related Sym Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdatarequestmessagerelatedsymgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_asks_group_index = ProtoField.new("Market Data Snapshot Message M D Entries Asks Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdatasnapshotmessagemdentriesasksgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_bids_group_index = ProtoField.new("Market Data Snapshot Message M D Entries Bids Group Index", "binance.binancespot.fixapi.sbe.v1.2.marketdatasnapshotmessagemdentriesbidsgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_list_triggering_instructions_group_index = ProtoField.new("New Order List Message List Triggering Instructions Group Index", "binance.binancespot.fixapi.sbe.v1.2.neworderlistmessagelisttriggeringinstructionsgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_orders_group_index = ProtoField.new("New Order List Message Orders Group Index", "binance.binancespot.fixapi.sbe.v1.2.neworderlistmessageordersgroupindex", ftypes.UINT16)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cash_order_qty_calculate = ProtoField.new("Cash Order Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.cashorderqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_qty_calculate = ProtoField.new("Cum Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.cumqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_quote_qty_calculate = ProtoField.new("Cum Quote Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.cumquoteqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.end_price_range_calculate = ProtoField.new("End Price Range Calculate", "binance.binancespot.fixapi.sbe.v1.2.endpricerangecalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_prevented_qty_calculate = ProtoField.new("Last Prevented Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.lastpreventedqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_px_calculate = ProtoField.new("Last Px Calculate", "binance.binancespot.fixapi.sbe.v1.2.lastpxcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_qty_calculate = ProtoField.new("Last Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.lastqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.leaves_qty_calculate = ProtoField.new("Leaves Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.leavesqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_max_trade_vol_calculate = ProtoField.new("Market Max Trade Vol Calculate", "binance.binancespot.fixapi.sbe.v1.2.marketmaxtradevolcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_qty_increment_calculate = ProtoField.new("Market Min Qty Increment Calculate", "binance.binancespot.fixapi.sbe.v1.2.marketminqtyincrementcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_trade_vol_calculate = ProtoField.new("Market Min Trade Vol Calculate", "binance.binancespot.fixapi.sbe.v1.2.marketmintradevolcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_floor_calculate = ProtoField.new("Max Floor Calculate", "binance.binancespot.fixapi.sbe.v1.2.maxfloorcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_trade_vol_calculate = ProtoField.new("Max Trade Vol Calculate", "binance.binancespot.fixapi.sbe.v1.2.maxtradevolcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_px_calculate = ProtoField.new("MD Entry Px Calculate", "binance.binancespot.fixapi.sbe.v1.2.mdentrypxcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size_calculate = ProtoField.new("MD Entry Size Calculate", "binance.binancespot.fixapi.sbe.v1.2.mdentrysizecalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size_optional_calculate = ProtoField.new("MD Entry Size Optional Calculate", "binance.binancespot.fixapi.sbe.v1.2.mdentrysizeoptionalcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_price_increment_calculate = ProtoField.new("Min Price Increment Calculate", "binance.binancespot.fixapi.sbe.v1.2.minpriceincrementcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_qty_increment_calculate = ProtoField.new("Min Qty Increment Calculate", "binance.binancespot.fixapi.sbe.v1.2.minqtyincrementcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_trade_vol_calculate = ProtoField.new("Min Trade Vol Calculate", "binance.binancespot.fixapi.sbe.v1.2.mintradevolcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_amt_calculate = ProtoField.new("Misc Fee Amt Calculate", "binance.binancespot.fixapi.sbe.v1.2.miscfeeamtcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty_calculate = ProtoField.new("Order Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.orderqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty_optional_calculate = ProtoField.new("Order Qty Optional Calculate", "binance.binancespot.fixapi.sbe.v1.2.orderqtyoptionalcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.pegged_price_calculate = ProtoField.new("Pegged Price Calculate", "binance.binancespot.fixapi.sbe.v1.2.peggedpricecalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_price_calculate = ProtoField.new("Prevented Execution Price Calculate", "binance.binancespot.fixapi.sbe.v1.2.preventedexecutionpricecalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_qty_calculate = ProtoField.new("Prevented Execution Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.preventedexecutionqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_qty_calculate = ProtoField.new("Prevented Qty Calculate", "binance.binancespot.fixapi.sbe.v1.2.preventedqtycalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.price_calculate = ProtoField.new("Price Calculate", "binance.binancespot.fixapi.sbe.v1.2.pricecalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.quote_notional_limit_calculate = ProtoField.new("Quote Notional Limit Calculate", "binance.binancespot.fixapi.sbe.v1.2.quotenotionallimitcalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.start_price_range_calculate = ProtoField.new("Start Price Range Calculate", "binance.binancespot.fixapi.sbe.v1.2.startpricerangecalculate", ftypes.DOUBLE)
omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price_calculate = ProtoField.new("Trigger Price Calculate", "binance.binancespot.fixapi.sbe.v1.2.triggerpricecalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_binance_binancespot_fixapi_sbe_v1_2.experts.undecoded = ProtoExpert.new("binance.binancespot.fixapi.sbe.v1.2.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_binance_binancespot_fixapi_sbe_v1_2.experts.trailing_bytes = ProtoExpert.new("binance.binancespot.fixapi.sbe.v1.2.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_binance_binancespot_fixapi_sbe_v1_2.experts.message_length_too_small = ProtoExpert.new("binance.binancespot.fixapi.sbe.v1.2.messagelengthtoosmall", "Message Length too small to reach the end of its Simple Open Framing Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Binance BinanceSpot FixApi Sbe 1.2 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
binance_binancespot_fixapi_sbe_v1_2.timestamp_format = 3

-- Order Qty Optional Calculate format (true = decimal-scaled, false = raw mantissa)
binance_binancespot_fixapi_sbe_v1_2.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Binance BinanceSpot FixApi Sbe 1.2 Element Dissection Options
show.structs = true
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.indexes = true

-- Register Binance BinanceSpot FixApi Sbe 1.2 Show Options
omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_binance_binancespot_fixapi_sbe_v1_2.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_binance_binancespot_fixapi_sbe_v1_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_binance_binancespot_fixapi_sbe_v1_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_application_messages then
    show.application_messages = omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_application_messages
  end
  if show.headers ~= omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_headers then
    show.headers = omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_headers
  end
  if show.repeating_groups ~= omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_repeating_groups then
    show.repeating_groups = omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_repeating_groups
  end
  if show.structs ~= omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_structs then
    show.structs = omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_structs
  end
  if show.indexes ~= omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_indexes then
    show.indexes = omi_binance_binancespot_fixapi_sbe_v1_2.prefs.show_indexes
  end
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals ~= omi_binance_binancespot_fixapi_sbe_v1_2.prefs.format_decimals then
    binance_binancespot_fixapi_sbe_v1_2.format_decimals = omi_binance_binancespot_fixapi_sbe_v1_2.prefs.format_decimals
  end
  if binance_binancespot_fixapi_sbe_v1_2.timestamp_format ~= omi_binance_binancespot_fixapi_sbe_v1_2.prefs.timestamp_format then
    binance_binancespot_fixapi_sbe_v1_2.timestamp_format = omi_binance_binancespot_fixapi_sbe_v1_2.prefs.timestamp_format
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
binance_binancespot_fixapi_sbe_v1_2.conversation = {}
binance_binancespot_fixapi_sbe_v1_2.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
binance_binancespot_fixapi_sbe_v1_2.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
binance_binancespot_fixapi_sbe_v1_2.conversation.data = function(packet)
  local key = binance_binancespot_fixapi_sbe_v1_2.conversation.key(packet)
  local data = binance_binancespot_fixapi_sbe_v1_2.conversation.flows[key]
  if data == nil then
    data = { price_exponent = { last = nil, frames = {} }, qty_exponent = { last = nil, frames = {} }, exponent = { last = nil, frames = {} } }
    binance_binancespot_fixapi_sbe_v1_2.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
binance_binancespot_fixapi_sbe_v1_2.conversation.current = nil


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
-- Binance BinanceSpot FixApi Sbe 1.2 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggregated Book

binance_binancespot_fixapi_sbe_v1_2.aggregated_book = {}

-- Size: Aggregated Book
binance_binancespot_fixapi_sbe_v1_2.aggregated_book.size = 1

-- Parse: Aggregated Book
binance_binancespot_fixapi_sbe_v1_2.aggregated_book.parse = TvbRange.uint

-- Display: Aggregated Book
binance_binancespot_fixapi_sbe_v1_2.aggregated_book.display = function(value)
  if value == 0 then
    return "Aggregated Book: False (0)"
  end
  if value == 1 then
    return "Aggregated Book: True (1)"
  end
  if value == 255 then
    return "Aggregated Book: No Value"
  end

  return "Aggregated Book: Unknown("..value..")"
end

-- Dissect: Aggregated Book
binance_binancespot_fixapi_sbe_v1_2.aggregated_book.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.aggregated_book.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.aggregated_book.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.aggregated_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.aggregated_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Indicator

binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator = {}

-- Size: Aggressor Indicator
binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.size = 1

-- Parse: Aggressor Indicator
binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.parse = TvbRange.uint

-- Display: Aggressor Indicator
binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.display = function(value)
  if value == 0 then
    return "Aggressor Indicator: False (0)"
  end
  if value == 1 then
    return "Aggressor Indicator: True (1)"
  end
  if value == 255 then
    return "Aggressor Indicator: No Value"
  end

  return "Aggressor Indicator: Unknown("..value..")"
end

-- Dissect: Aggressor Indicator
binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.aggressor_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Side

binance_binancespot_fixapi_sbe_v1_2.aggressor_side = {}

-- Size: Aggressor Side
binance_binancespot_fixapi_sbe_v1_2.aggressor_side.size = 1

-- Display: Aggressor Side
binance_binancespot_fixapi_sbe_v1_2.aggressor_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Aggressor Side: No Value"
  end

  if value == "1" then
    return "Aggressor Side: Buy (1)"
  end
  if value == "2" then
    return "Aggressor Side: Sell (2)"
  end
  if value == "~" then
    return "Aggressor Side: Non Representable (~)"
  end
  if value == 0 then
    return "Aggressor Side: No Value"
  end

  return "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
binance_binancespot_fixapi_sbe_v1_2.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.aggressor_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.aggressor_side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Aggressor Side: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alloc Id

binance_binancespot_fixapi_sbe_v1_2.alloc_id = {}

-- Size: Alloc Id
binance_binancespot_fixapi_sbe_v1_2.alloc_id.size = 8

-- Parse: Alloc Id
binance_binancespot_fixapi_sbe_v1_2.alloc_id.parse = TvbRange.le_int64

-- Display: Alloc Id
binance_binancespot_fixapi_sbe_v1_2.alloc_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Alloc Id: No Value"
  end

  return "Alloc Id: "..value
end

-- Dissect: Alloc Id
binance_binancespot_fixapi_sbe_v1_2.alloc_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.alloc_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.alloc_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.alloc_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.alloc_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Length of the root block of the message

binance_binancespot_fixapi_sbe_v1_2.block_length = {}

-- Size: Block Length
binance_binancespot_fixapi_sbe_v1_2.block_length.size = 2

-- Parse: Block Length
binance_binancespot_fixapi_sbe_v1_2.block_length.parse = TvbRange.le_uint

-- Display: Block Length
binance_binancespot_fixapi_sbe_v1_2.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
binance_binancespot_fixapi_sbe_v1_2.block_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.block_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.block_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length uint 16: blockLength

binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16 = {}

-- Size: Block Length uint 16
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.size = 2

-- Parse: Block Length uint 16
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.parse = TvbRange.le_uint

-- Display: Block Length uint 16
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.display = function(value)
  return "Block Length uint 16: "..value
end

-- Dissect: Block Length uint 16
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.block_length_uint_16, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length uint 8: blockLength

binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8 = {}

-- Size: Block Length uint 8
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.size = 1

-- Parse: Block Length uint 8
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.parse = TvbRange.uint

-- Display: Block Length uint 8
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.display = function(value)
  return "Block Length uint 8: "..value
end

-- Dissect: Block Length uint 8
binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.block_length_uint_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Cl Ord Id Data

binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_data = {}

-- Display: Cancel Cl Ord Id Data
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_data.display = function(value)
  return "Cancel Cl Ord Id Data: "..value
end

-- Dissect runtime sized field: Cancel Cl Ord Id Data
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_cl_ord_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Cancel Cl Ord Id Length

binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length = {}

-- Size: Cancel Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.size = 1

-- Parse: Cancel Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.parse = TvbRange.uint

-- Display: Cancel Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.display = function(value)
  return "Cancel Cl Ord Id Length: "..value
end

-- Dissect: Cancel Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_cl_ord_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Restrictions

binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions = {}

-- Size: Cancel Restrictions
binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.size = 1

-- Parse: Cancel Restrictions
binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.parse = TvbRange.uint

-- Display: Cancel Restrictions
binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.display = function(value)
  if value == 1 then
    return "Cancel Restrictions: Only New (1)"
  end
  if value == 2 then
    return "Cancel Restrictions: Only Partially Filled (2)"
  end
  if value == 254 then
    return "Cancel Restrictions: Non Representable (254)"
  end
  if value == 255 then
    return "Cancel Restrictions: No Value"
  end

  return "Cancel Restrictions: Unknown("..value..")"
end

-- Dissect: Cancel Restrictions
binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_restrictions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cash Order Qty

binance_binancespot_fixapi_sbe_v1_2.cash_order_qty = {}

-- Size: Cash Order Qty
binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.size = 8

-- Parse: Cash Order Qty
binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.parse = TvbRange.le_int64

-- Display: Cash Order Qty
binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Cash Order Qty: No Value"
  end

  return "Cash Order Qty: "..value
end

-- Dissect: Cash Order Qty
binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cash_order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl List Id Data

binance_binancespot_fixapi_sbe_v1_2.cl_list_id_data = {}

-- Display: Cl List Id Data
binance_binancespot_fixapi_sbe_v1_2.cl_list_id_data.display = function(value)
  return "Cl List Id Data: "..value
end

-- Dissect runtime sized field: Cl List Id Data
binance_binancespot_fixapi_sbe_v1_2.cl_list_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.cl_list_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_list_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Cl List Id Length

binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length = {}

-- Size: Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.size = 1

-- Parse: Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.parse = TvbRange.uint

-- Display: Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.display = function(value)
  return "Cl List Id Length: "..value
end

-- Dissect: Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_list_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id Data

binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_data = {}

-- Display: Cl Ord Id Data
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_data.display = function(value)
  return "Cl Ord Id Data: "..value
end

-- Dissect runtime sized field: Cl Ord Id Data
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_ord_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Cl Ord Id Length

binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length = {}

-- Size: Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.size = 1

-- Parse: Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.parse = TvbRange.uint

-- Display: Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.display = function(value)
  return "Cl Ord Id Length: "..value
end

-- Dissect: Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_ord_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contingency Type

binance_binancespot_fixapi_sbe_v1_2.contingency_type = {}

-- Size: Contingency Type
binance_binancespot_fixapi_sbe_v1_2.contingency_type.size = 1

-- Parse: Contingency Type
binance_binancespot_fixapi_sbe_v1_2.contingency_type.parse = TvbRange.uint

-- Display: Contingency Type
binance_binancespot_fixapi_sbe_v1_2.contingency_type.labels = {
  [1] = "Contingency Type: One Cancels The Other (1)",
  [2] = "Contingency Type: One Triggers The Other (2)",
  [254] = "Contingency Type: Non Representable (254)",
}

binance_binancespot_fixapi_sbe_v1_2.contingency_type.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.contingency_type.labels[value] or "Contingency Type: Unknown("..value..")"
end

-- Dissect: Contingency Type
binance_binancespot_fixapi_sbe_v1_2.contingency_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.contingency_type.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.contingency_type.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.contingency_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.contingency_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contingency Type Optional: ContingencyType

binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional = {}

-- Size: Contingency Type Optional
binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.size = 1

-- Parse: Contingency Type Optional
binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.parse = TvbRange.uint

-- Display: Contingency Type Optional
binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.display = function(value)
  if value == 1 then
    return "Contingency Type Optional: One Cancels The Other (1)"
  end
  if value == 2 then
    return "Contingency Type Optional: One Triggers The Other (2)"
  end
  if value == 254 then
    return "Contingency Type Optional: Non Representable (254)"
  end
  if value == 255 then
    return "Contingency Type Optional: No Value"
  end

  return "Contingency Type Optional: Unknown("..value..")"
end

-- Dissect: Contingency Type Optional
binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.contingency_type_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Counter Order Id

binance_binancespot_fixapi_sbe_v1_2.counter_order_id = {}

-- Size: Counter Order Id
binance_binancespot_fixapi_sbe_v1_2.counter_order_id.size = 8

-- Parse: Counter Order Id
binance_binancespot_fixapi_sbe_v1_2.counter_order_id.parse = TvbRange.le_int64

-- Display: Counter Order Id
binance_binancespot_fixapi_sbe_v1_2.counter_order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Counter Order Id: No Value"
  end

  return "Counter Order Id: "..value
end

-- Dissect: Counter Order Id
binance_binancespot_fixapi_sbe_v1_2.counter_order_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.counter_order_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.counter_order_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.counter_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Counter Symbol Data

binance_binancespot_fixapi_sbe_v1_2.counter_symbol_data = {}

-- Display: Counter Symbol Data
binance_binancespot_fixapi_sbe_v1_2.counter_symbol_data.display = function(value)
  return "Counter Symbol Data: "..value
end

-- Dissect runtime sized field: Counter Symbol Data
binance_binancespot_fixapi_sbe_v1_2.counter_symbol_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.counter_symbol_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_symbol_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Counter Symbol Length

binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length = {}

-- Size: Counter Symbol Length
binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.size = 1

-- Parse: Counter Symbol Length
binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.parse = TvbRange.uint

-- Display: Counter Symbol Length
binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.display = function(value)
  return "Counter Symbol Length: "..value
end

-- Dissect: Counter Symbol Length
binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_symbol_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Qty

binance_binancespot_fixapi_sbe_v1_2.cum_qty = {}

-- Size: Cum Qty
binance_binancespot_fixapi_sbe_v1_2.cum_qty.size = 8

-- Parse: Cum Qty
binance_binancespot_fixapi_sbe_v1_2.cum_qty.parse = TvbRange.le_int64

-- Display: Cum Qty
binance_binancespot_fixapi_sbe_v1_2.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
binance_binancespot_fixapi_sbe_v1_2.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cum_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.cum_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Quote Qty

binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty = {}

-- Size: Cum Quote Qty
binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.size = 8

-- Parse: Cum Quote Qty
binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.parse = TvbRange.le_int64

-- Display: Cum Quote Qty
binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Cum Quote Qty: No Value"
  end

  return "Cum Quote Qty: "..value
end

-- Dissect: Cum Quote Qty
binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_quote_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency Data

binance_binancespot_fixapi_sbe_v1_2.currency_data = {}

-- Display: Currency Data
binance_binancespot_fixapi_sbe_v1_2.currency_data.display = function(value)
  return "Currency Data: "..value
end

-- Dissect runtime sized field: Currency Data
binance_binancespot_fixapi_sbe_v1_2.currency_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.currency_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.currency_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Currency Length

binance_binancespot_fixapi_sbe_v1_2.currency_length = {}

-- Size: Currency Length
binance_binancespot_fixapi_sbe_v1_2.currency_length.size = 1

-- Parse: Currency Length
binance_binancespot_fixapi_sbe_v1_2.currency_length.parse = TvbRange.uint

-- Display: Currency Length
binance_binancespot_fixapi_sbe_v1_2.currency_length.display = function(value)
  return "Currency Length: "..value
end

-- Dissect: Currency Length
binance_binancespot_fixapi_sbe_v1_2.currency_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.currency_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.currency_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.currency_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.currency_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cxl Rej Response To

binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to = {}

-- Size: Cxl Rej Response To
binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to.size = 1

-- Display: Cxl Rej Response To
binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cxl Rej Response To: No Value"
  end

  if value == "1" then
    return "Cxl Rej Response To: Order Cancel Request (1)"
  end
  if value == "~" then
    return "Cxl Rej Response To: Non Representable (~)"
  end

  return "Cxl Rej Response To: Unknown("..value..")"
end

-- Dissect: Cxl Rej Response To
binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cxl_rej_response_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Drop Copy Flag

binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag = {}

-- Size: Drop Copy Flag
binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.size = 1

-- Parse: Drop Copy Flag
binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.parse = TvbRange.uint

-- Display: Drop Copy Flag
binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.display = function(value)
  if value == 0 then
    return "Drop Copy Flag: False (0)"
  end
  if value == 1 then
    return "Drop Copy Flag: True (1)"
  end
  if value == 255 then
    return "Drop Copy Flag: No Value"
  end

  return "Drop Copy Flag: Unknown("..value..")"
end

-- Dissect: Drop Copy Flag
binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.drop_copy_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Effective Self Trade Prevention Mode

binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode = {}

-- Size: Effective Self Trade Prevention Mode
binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode.size = 1

-- Display: Effective Self Trade Prevention Mode
binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Effective Self Trade Prevention Mode: No Value"
  end

  if value == "1" then
    return "Effective Self Trade Prevention Mode: None (1)"
  end
  if value == "2" then
    return "Effective Self Trade Prevention Mode: Expire Taker (2)"
  end
  if value == "3" then
    return "Effective Self Trade Prevention Mode: Expire Maker (3)"
  end
  if value == "4" then
    return "Effective Self Trade Prevention Mode: Expire Both (4)"
  end
  if value == "5" then
    return "Effective Self Trade Prevention Mode: Decrement (5)"
  end
  if value == "6" then
    return "Effective Self Trade Prevention Mode: Transfer (6)"
  end
  if value == "~" then
    return "Effective Self Trade Prevention Mode: Non Representable (~)"
  end
  if value == 0 then
    return "Effective Self Trade Prevention Mode: No Value"
  end

  return "Effective Self Trade Prevention Mode: Unknown("..value..")"
end

-- Dissect: Effective Self Trade Prevention Mode
binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Effective Self Trade Prevention Mode: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.effective_self_trade_prevention_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoding Type: Sbe little endian encoding type: only 0xEB50 is supported

binance_binancespot_fixapi_sbe_v1_2.encoding_type = {}

-- Size: Encoding Type
binance_binancespot_fixapi_sbe_v1_2.encoding_type.size = 2

-- Parse: Encoding Type
binance_binancespot_fixapi_sbe_v1_2.encoding_type.parse = TvbRange.le_uint

-- Display: Encoding Type
binance_binancespot_fixapi_sbe_v1_2.encoding_type.labels = {
  [60240] = "Encoding Type: Sbe Little Endian (60240)",
}

binance_binancespot_fixapi_sbe_v1_2.encoding_type.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.encoding_type.labels[value] or "Encoding Type: Unknown("..value..")"
end

-- Dissect: Encoding Type
binance_binancespot_fixapi_sbe_v1_2.encoding_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.encoding_type.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.encoding_type.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.encoding_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.encoding_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encrypt Method

binance_binancespot_fixapi_sbe_v1_2.encrypt_method = {}

-- Size: Encrypt Method
binance_binancespot_fixapi_sbe_v1_2.encrypt_method.size = 1

-- Parse: Encrypt Method
binance_binancespot_fixapi_sbe_v1_2.encrypt_method.parse = TvbRange.uint

-- Display: Encrypt Method
binance_binancespot_fixapi_sbe_v1_2.encrypt_method.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Encrypt Method: No Value"
  end

  return "Encrypt Method: "..value
end

-- Dissect: Encrypt Method
binance_binancespot_fixapi_sbe_v1_2.encrypt_method.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.encrypt_method.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.encrypt_method.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.encrypt_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.encrypt_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Price Range

binance_binancespot_fixapi_sbe_v1_2.end_price_range = {}

-- Size: End Price Range
binance_binancespot_fixapi_sbe_v1_2.end_price_range.size = 8

-- Parse: End Price Range
binance_binancespot_fixapi_sbe_v1_2.end_price_range.parse = TvbRange.le_int64

-- Display: End Price Range
binance_binancespot_fixapi_sbe_v1_2.end_price_range.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "End Price Range: No Value"
  end

  return "End Price Range: "..value
end

-- Dissect: End Price Range
binance_binancespot_fixapi_sbe_v1_2.end_price_range.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.end_price_range.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.end_price_range.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.end_price_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.end_price_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Code

binance_binancespot_fixapi_sbe_v1_2.error_code = {}

-- Size: Error Code
binance_binancespot_fixapi_sbe_v1_2.error_code.size = 4

-- Parse: Error Code
binance_binancespot_fixapi_sbe_v1_2.error_code.parse = TvbRange.le_int

-- Display: Error Code
binance_binancespot_fixapi_sbe_v1_2.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
binance_binancespot_fixapi_sbe_v1_2.error_code.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.error_code.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.error_code.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Code Optional: ErrorCode

binance_binancespot_fixapi_sbe_v1_2.error_code_optional = {}

-- Size: Error Code Optional
binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size = 4

-- Parse: Error Code Optional
binance_binancespot_fixapi_sbe_v1_2.error_code_optional.parse = TvbRange.le_int

-- Display: Error Code Optional
binance_binancespot_fixapi_sbe_v1_2.error_code_optional.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Error Code Optional: No Value"
  end

  return "Error Code Optional: "..value
end

-- Dissect: Error Code Optional
binance_binancespot_fixapi_sbe_v1_2.error_code_optional.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_code_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Text Data

binance_binancespot_fixapi_sbe_v1_2.error_text_data = {}

-- Display: Error Text Data
binance_binancespot_fixapi_sbe_v1_2.error_text_data.display = function(value)
  return "Error Text Data: "..value
end

-- Dissect runtime sized field: Error Text Data
binance_binancespot_fixapi_sbe_v1_2.error_text_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.error_text_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_text_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Error Text Length

binance_binancespot_fixapi_sbe_v1_2.error_text_length = {}

-- Size: Error Text Length
binance_binancespot_fixapi_sbe_v1_2.error_text_length.size = 2

-- Parse: Error Text Length
binance_binancespot_fixapi_sbe_v1_2.error_text_length.parse = TvbRange.le_uint

-- Display: Error Text Length
binance_binancespot_fixapi_sbe_v1_2.error_text_length.display = function(value)
  return "Error Text Length: "..value
end

-- Dissect: Error Text Length
binance_binancespot_fixapi_sbe_v1_2.error_text_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.error_text_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.error_text_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.error_text_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_text_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Id

binance_binancespot_fixapi_sbe_v1_2.exec_id = {}

-- Size: Exec Id
binance_binancespot_fixapi_sbe_v1_2.exec_id.size = 8

-- Parse: Exec Id
binance_binancespot_fixapi_sbe_v1_2.exec_id.parse = TvbRange.le_int64

-- Display: Exec Id
binance_binancespot_fixapi_sbe_v1_2.exec_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Exec Id: No Value"
  end

  return "Exec Id: "..value
end

-- Dissect: Exec Id
binance_binancespot_fixapi_sbe_v1_2.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.exec_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.exec_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Inst

binance_binancespot_fixapi_sbe_v1_2.exec_inst = {}

-- Size: Exec Inst
binance_binancespot_fixapi_sbe_v1_2.exec_inst.size = 1

-- Display: Exec Inst
binance_binancespot_fixapi_sbe_v1_2.exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Inst: No Value"
  end

  if value == "6" then
    return "Exec Inst: Participate Dont Initiate (6)"
  end
  if value == "~" then
    return "Exec Inst: Non Representable (~)"
  end
  if value == 0 then
    return "Exec Inst: No Value"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
binance_binancespot_fixapi_sbe_v1_2.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Exec Inst: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.exec_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Type

binance_binancespot_fixapi_sbe_v1_2.exec_type = {}

-- Size: Exec Type
binance_binancespot_fixapi_sbe_v1_2.exec_type.size = 1

-- Display: Exec Type
binance_binancespot_fixapi_sbe_v1_2.exec_type.display = function(value)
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
  if value == "8" then
    return "Exec Type: Rejected (8)"
  end
  if value == "F" then
    return "Exec Type: Trade (F)"
  end
  if value == "C" then
    return "Exec Type: Expired (C)"
  end
  if value == "~" then
    return "Exec Type: Non Representable (~)"
  end

  return "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
binance_binancespot_fixapi_sbe_v1_2.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.exec_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.exec_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Report Type

binance_binancespot_fixapi_sbe_v1_2.execution_report_type = {}

-- Size: Execution Report Type
binance_binancespot_fixapi_sbe_v1_2.execution_report_type.size = 1

-- Parse: Execution Report Type
binance_binancespot_fixapi_sbe_v1_2.execution_report_type.parse = TvbRange.uint

-- Display: Execution Report Type
binance_binancespot_fixapi_sbe_v1_2.execution_report_type.display = function(value)
  if value == 1 then
    return "Execution Report Type: Full (1)"
  end
  if value == 2 then
    return "Execution Report Type: Mini (2)"
  end
  if value == 254 then
    return "Execution Report Type: Non Representable (254)"
  end
  if value == 255 then
    return "Execution Report Type: No Value"
  end

  return "Execution Report Type: Unknown("..value..")"
end

-- Dissect: Execution Report Type
binance_binancespot_fixapi_sbe_v1_2.execution_report_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.execution_report_type.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.execution_report_type.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.execution_report_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Reason

binance_binancespot_fixapi_sbe_v1_2.expiry_reason = {}

-- Size: Expiry Reason
binance_binancespot_fixapi_sbe_v1_2.expiry_reason.size = 1

-- Parse: Expiry Reason
binance_binancespot_fixapi_sbe_v1_2.expiry_reason.parse = TvbRange.uint

-- Display: Expiry Reason
binance_binancespot_fixapi_sbe_v1_2.expiry_reason.display = function(value)
  if value == 1 then
    return "Expiry Reason: Rejected (1)"
  end
  if value == 2 then
    return "Expiry Reason: Exchange Canceled (2)"
  end
  if value == 3 then
    return "Expiry Reason: Oco Trigger (3)"
  end
  if value == 4 then
    return "Expiry Reason: Oto Phase One Expired (4)"
  end
  if value == 5 then
    return "Expiry Reason: Unfilled Ioc Quantity Expired (5)"
  end
  if value == 6 then
    return "Expiry Reason: Unfilled Fok Order Expired (6)"
  end
  if value == 7 then
    return "Expiry Reason: Insufficient Liquidity (7)"
  end
  if value == 8 then
    return "Expiry Reason: Execution Rule Price Range Exceeded (8)"
  end
  if value == 9 then
    return "Expiry Reason: Exhausted (9)"
  end
  if value == 10 then
    return "Expiry Reason: Insufficient Quote Notional Limit (10)"
  end
  if value == 254 then
    return "Expiry Reason: Non Representable (254)"
  end
  if value == 255 then
    return "Expiry Reason: No Value"
  end

  return "Expiry Reason: Unknown("..value..")"
end

-- Dissect: Expiry Reason
binance_binancespot_fixapi_sbe_v1_2.expiry_reason.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.expiry_reason.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.expiry_reason.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.expiry_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.expiry_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exponent

binance_binancespot_fixapi_sbe_v1_2.exponent = {}

-- Size: Exponent
binance_binancespot_fixapi_sbe_v1_2.exponent.size = 1

-- Parse: Exponent
binance_binancespot_fixapi_sbe_v1_2.exponent.parse = TvbRange.int

-- Store: Exponent
binance_binancespot_fixapi_sbe_v1_2.exponent.current = nil

-- Generated: Exponent
binance_binancespot_fixapi_sbe_v1_2.exponent.generated = function(value, range, packet, parent)
  local display = binance_binancespot_fixapi_sbe_v1_2.exponent.display(value)
  local exponent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.exponent, range, value, display)
  tree.set_generated(exponent)
end

-- Display: Exponent
binance_binancespot_fixapi_sbe_v1_2.exponent.display = function(value)
  return "Exponent: "..value
end

-- Dissect: Exponent
binance_binancespot_fixapi_sbe_v1_2.exponent.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.exponent.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.exponent.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Book Update Id

binance_binancespot_fixapi_sbe_v1_2.first_book_update_id = {}

-- Size: First Book Update Id
binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.size = 8

-- Parse: First Book Update Id
binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.parse = TvbRange.le_int64

-- Display: First Book Update Id
binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.display = function(value)
  return "First Book Update Id: "..value
end

-- Dissect: First Book Update Id
binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.first_book_update_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Headline Data

binance_binancespot_fixapi_sbe_v1_2.headline_data = {}

-- Display: Headline Data
binance_binancespot_fixapi_sbe_v1_2.headline_data.display = function(value)
  return "Headline Data: "..value
end

-- Dissect runtime sized field: Headline Data
binance_binancespot_fixapi_sbe_v1_2.headline_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.headline_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.headline_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Headline Length

binance_binancespot_fixapi_sbe_v1_2.headline_length = {}

-- Size: Headline Length
binance_binancespot_fixapi_sbe_v1_2.headline_length.size = 2

-- Parse: Headline Length
binance_binancespot_fixapi_sbe_v1_2.headline_length.parse = TvbRange.le_uint

-- Display: Headline Length
binance_binancespot_fixapi_sbe_v1_2.headline_length.display = function(value)
  return "Headline Length: "..value
end

-- Dissect: Headline Length
binance_binancespot_fixapi_sbe_v1_2.headline_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.headline_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.headline_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.headline_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.headline_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Bt Int

binance_binancespot_fixapi_sbe_v1_2.heart_bt_int = {}

-- Size: Heart Bt Int
binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.size = 4

-- Parse: Heart Bt Int
binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.parse = TvbRange.le_uint

-- Display: Heart Bt Int
binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.display = function(value)
  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument List Request Type

binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type = {}

-- Size: Instrument List Request Type
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.size = 1

-- Parse: Instrument List Request Type
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.parse = TvbRange.uint

-- Display: Instrument List Request Type
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.labels = {
  [0] = "Instrument List Request Type: Single Instrument (0)",
  [4] = "Instrument List Request Type: All Instruments (4)",
  [254] = "Instrument List Request Type: Non Representable (254)",
}

binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.labels[value] or "Instrument List Request Type: Unknown("..value..")"
end

-- Dissect: Instrument List Request Type
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Req Id Data

binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_data = {}

-- Display: Instrument Req Id Data
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_data.display = function(value)
  return "Instrument Req Id Data: "..value
end

-- Dissect runtime sized field: Instrument Req Id Data
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_req_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Instrument Req Id Length

binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length = {}

-- Size: Instrument Req Id Length
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.size = 1

-- Parse: Instrument Req Id Length
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.parse = TvbRange.uint

-- Display: Instrument Req Id Length
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.display = function(value)
  return "Instrument Req Id Length: "..value
end

-- Dissect: Instrument Req Id Length
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_req_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Book Update Id

binance_binancespot_fixapi_sbe_v1_2.last_book_update_id = {}

-- Size: Last Book Update Id
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.size = 8

-- Parse: Last Book Update Id
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.parse = TvbRange.le_int64

-- Display: Last Book Update Id
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.display = function(value)
  return "Last Book Update Id: "..value
end

-- Dissect: Last Book Update Id
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_book_update_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Book Update Id Optional: LastBookUpdateID

binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional = {}

-- Size: Last Book Update Id Optional
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.size = 8

-- Parse: Last Book Update Id Optional
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.parse = TvbRange.le_int64

-- Display: Last Book Update Id Optional
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Book Update Id Optional: No Value"
  end

  return "Last Book Update Id Optional: "..value
end

-- Dissect: Last Book Update Id Optional
binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_book_update_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Prevented Qty

binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty = {}

-- Size: Last Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.size = 8

-- Parse: Last Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.parse = TvbRange.le_int64

-- Display: Last Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Prevented Qty: No Value"
  end

  return "Last Prevented Qty: "..value
end

-- Dissect: Last Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_prevented_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px

binance_binancespot_fixapi_sbe_v1_2.last_px = {}

-- Size: Last Px
binance_binancespot_fixapi_sbe_v1_2.last_px.size = 8

-- Parse: Last Px
binance_binancespot_fixapi_sbe_v1_2.last_px.parse = TvbRange.le_int64

-- Display: Last Px
binance_binancespot_fixapi_sbe_v1_2.last_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Px: No Value"
  end

  return "Last Px: "..value
end

-- Dissect: Last Px
binance_binancespot_fixapi_sbe_v1_2.last_px.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_px.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.last_px.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty

binance_binancespot_fixapi_sbe_v1_2.last_qty = {}

-- Size: Last Qty
binance_binancespot_fixapi_sbe_v1_2.last_qty.size = 8

-- Parse: Last Qty
binance_binancespot_fixapi_sbe_v1_2.last_qty.parse = TvbRange.le_int64

-- Display: Last Qty
binance_binancespot_fixapi_sbe_v1_2.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
binance_binancespot_fixapi_sbe_v1_2.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.last_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Qty

binance_binancespot_fixapi_sbe_v1_2.leaves_qty = {}

-- Size: Leaves Qty
binance_binancespot_fixapi_sbe_v1_2.leaves_qty.size = 8

-- Parse: Leaves Qty
binance_binancespot_fixapi_sbe_v1_2.leaves_qty.parse = TvbRange.le_int64

-- Display: Leaves Qty
binance_binancespot_fixapi_sbe_v1_2.leaves_qty.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Leaves Qty: No Value"
  end

  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
binance_binancespot_fixapi_sbe_v1_2.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.leaves_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.leaves_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Count

binance_binancespot_fixapi_sbe_v1_2.limit_count = {}

-- Size: Limit Count
binance_binancespot_fixapi_sbe_v1_2.limit_count.size = 8

-- Parse: Limit Count
binance_binancespot_fixapi_sbe_v1_2.limit_count.parse = TvbRange.le_uint64

-- Display: Limit Count
binance_binancespot_fixapi_sbe_v1_2.limit_count.display = function(value)
  return "Limit Count: "..value
end

-- Dissect: Limit Count
binance_binancespot_fixapi_sbe_v1_2.limit_count.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.limit_count.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.limit_count.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.limit_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Max

binance_binancespot_fixapi_sbe_v1_2.limit_max = {}

-- Size: Limit Max
binance_binancespot_fixapi_sbe_v1_2.limit_max.size = 8

-- Parse: Limit Max
binance_binancespot_fixapi_sbe_v1_2.limit_max.parse = TvbRange.le_uint64

-- Display: Limit Max
binance_binancespot_fixapi_sbe_v1_2.limit_max.display = function(value)
  return "Limit Max: "..value
end

-- Dissect: Limit Max
binance_binancespot_fixapi_sbe_v1_2.limit_max.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.limit_max.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.limit_max.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.limit_max.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_max, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Reset Interval

binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval = {}

-- Size: Limit Reset Interval
binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.size = 4

-- Parse: Limit Reset Interval
binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.parse = TvbRange.le_uint

-- Display: Limit Reset Interval
binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Limit Reset Interval: No Value"
  end

  return "Limit Reset Interval: "..value
end

-- Dissect: Limit Reset Interval
binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_reset_interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Reset Interval Resolution

binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution = {}

-- Size: Limit Reset Interval Resolution
binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution.size = 1

-- Display: Limit Reset Interval Resolution
binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Limit Reset Interval Resolution: No Value"
  end

  if value == "s" then
    return "Limit Reset Interval Resolution: Second (s)"
  end
  if value == "m" then
    return "Limit Reset Interval Resolution: Minute (m)"
  end
  if value == "h" then
    return "Limit Reset Interval Resolution: Hour (h)"
  end
  if value == "d" then
    return "Limit Reset Interval Resolution: Day (d)"
  end
  if value == "~" then
    return "Limit Reset Interval Resolution: Non Representable (~)"
  end
  if value == 0 then
    return "Limit Reset Interval Resolution: No Value"
  end

  return "Limit Reset Interval Resolution: Unknown("..value..")"
end

-- Dissect: Limit Reset Interval Resolution
binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Limit Reset Interval Resolution: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_reset_interval_resolution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Type

binance_binancespot_fixapi_sbe_v1_2.limit_type = {}

-- Size: Limit Type
binance_binancespot_fixapi_sbe_v1_2.limit_type.size = 1

-- Display: Limit Type
binance_binancespot_fixapi_sbe_v1_2.limit_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Limit Type: No Value"
  end

  if value == "1" then
    return "Limit Type: Order Limit (1)"
  end
  if value == "2" then
    return "Limit Type: Message Limit (2)"
  end
  if value == "3" then
    return "Limit Type: Subscription Limit (3)"
  end
  if value == "~" then
    return "Limit Type: Non Representable (~)"
  end

  return "Limit Type: Unknown("..value..")"
end

-- Dissect: Limit Type
binance_binancespot_fixapi_sbe_v1_2.limit_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.limit_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.limit_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Id

binance_binancespot_fixapi_sbe_v1_2.list_id = {}

-- Size: List Id
binance_binancespot_fixapi_sbe_v1_2.list_id.size = 8

-- Parse: List Id
binance_binancespot_fixapi_sbe_v1_2.list_id.parse = TvbRange.le_int64

-- Display: List Id
binance_binancespot_fixapi_sbe_v1_2.list_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "List Id: No Value"
  end

  return "List Id: "..value
end

-- Dissect: List Id
binance_binancespot_fixapi_sbe_v1_2.list_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.list_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.list_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.list_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Order Status

binance_binancespot_fixapi_sbe_v1_2.list_order_status = {}

-- Size: List Order Status
binance_binancespot_fixapi_sbe_v1_2.list_order_status.size = 1

-- Parse: List Order Status
binance_binancespot_fixapi_sbe_v1_2.list_order_status.parse = TvbRange.uint

-- Display: List Order Status
binance_binancespot_fixapi_sbe_v1_2.list_order_status.labels = {
  [3] = "List Order Status: Executing (3)",
  [6] = "List Order Status: All Done (6)",
  [7] = "List Order Status: Reject (7)",
  [254] = "List Order Status: Non Representable (254)",
}

binance_binancespot_fixapi_sbe_v1_2.list_order_status.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.list_order_status.labels[value] or "List Order Status: Unknown("..value..")"
end

-- Dissect: List Order Status
binance_binancespot_fixapi_sbe_v1_2.list_order_status.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.list_order_status.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.list_order_status.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.list_order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_order_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Reject Reason

binance_binancespot_fixapi_sbe_v1_2.list_reject_reason = {}

-- Size: List Reject Reason
binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.size = 1

-- Parse: List Reject Reason
binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.parse = TvbRange.uint

-- Display: List Reject Reason
binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.display = function(value)
  if value == 99 then
    return "List Reject Reason: Other (99)"
  end
  if value == 254 then
    return "List Reject Reason: Non Representable (254)"
  end
  if value == 255 then
    return "List Reject Reason: No Value"
  end

  return "List Reject Reason: Unknown("..value..")"
end

-- Dissect: List Reject Reason
binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Status Type

binance_binancespot_fixapi_sbe_v1_2.list_status_type = {}

-- Size: List Status Type
binance_binancespot_fixapi_sbe_v1_2.list_status_type.size = 1

-- Parse: List Status Type
binance_binancespot_fixapi_sbe_v1_2.list_status_type.parse = TvbRange.uint

-- Display: List Status Type
binance_binancespot_fixapi_sbe_v1_2.list_status_type.labels = {
  [2] = "List Status Type: Response (2)",
  [4] = "List Status Type: Exec Started (4)",
  [5] = "List Status Type: All Done (5)",
  [100] = "List Status Type: Updated (100)",
  [254] = "List Status Type: Non Representable (254)",
}

binance_binancespot_fixapi_sbe_v1_2.list_status_type.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.list_status_type.labels[value] or "List Status Type: Unknown("..value..")"
end

-- Dissect: List Status Type
binance_binancespot_fixapi_sbe_v1_2.list_status_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.list_status_type.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.list_status_type.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.list_status_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Trigger Action

binance_binancespot_fixapi_sbe_v1_2.list_trigger_action = {}

-- Size: List Trigger Action
binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.size = 1

-- Display: List Trigger Action
binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "List Trigger Action: No Value"
  end

  if value == "1" then
    return "List Trigger Action: Release (1)"
  end
  if value == "2" then
    return "List Trigger Action: Cancel (2)"
  end
  if value == "~" then
    return "List Trigger Action: Non Representable (~)"
  end

  return "List Trigger Action: Unknown("..value..")"
end

-- Dissect: List Trigger Action
binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_trigger_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Trigger Trigger Index

binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index = {}

-- Size: List Trigger Trigger Index
binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.size = 1

-- Parse: List Trigger Trigger Index
binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.parse = TvbRange.uint

-- Display: List Trigger Trigger Index
binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.display = function(value)
  return "List Trigger Trigger Index: "..value
end

-- Dissect: List Trigger Trigger Index
binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_trigger_trigger_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- List Trigger Type

binance_binancespot_fixapi_sbe_v1_2.list_trigger_type = {}

-- Size: List Trigger Type
binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.size = 1

-- Display: List Trigger Type
binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "List Trigger Type: No Value"
  end

  if value == "1" then
    return "List Trigger Type: Activated (1)"
  end
  if value == "2" then
    return "List Trigger Type: Partially Filled (2)"
  end
  if value == "3" then
    return "List Trigger Type: Filled (3)"
  end
  if value == "~" then
    return "List Trigger Type: Non Representable (~)"
  end

  return "List Trigger Type: Unknown("..value..")"
end

-- Dissect: List Trigger Type
binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_trigger_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Depth

binance_binancespot_fixapi_sbe_v1_2.market_depth = {}

-- Size: Market Depth
binance_binancespot_fixapi_sbe_v1_2.market_depth.size = 2

-- Parse: Market Depth
binance_binancespot_fixapi_sbe_v1_2.market_depth.parse = TvbRange.le_uint

-- Display: Market Depth
binance_binancespot_fixapi_sbe_v1_2.market_depth.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Market Depth: No Value"
  end

  return "Market Depth: "..value
end

-- Dissect: Market Depth
binance_binancespot_fixapi_sbe_v1_2.market_depth.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.market_depth.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.market_depth.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.market_depth.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_depth, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Max Trade Vol

binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol = {}

-- Size: Market Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.size = 8

-- Parse: Market Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.parse = TvbRange.le_int64

-- Display: Market Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Market Max Trade Vol: No Value"
  end

  return "Market Max Trade Vol: "..value
end

-- Dissect: Market Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_max_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Min Qty Increment

binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment = {}

-- Size: Market Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.size = 8

-- Parse: Market Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.parse = TvbRange.le_int64

-- Display: Market Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Market Min Qty Increment: No Value"
  end

  return "Market Min Qty Increment: "..value
end

-- Dissect: Market Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_qty_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Min Trade Vol

binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol = {}

-- Size: Market Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.size = 8

-- Parse: Market Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.parse = TvbRange.le_int64

-- Display: Market Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Market Min Trade Vol: No Value"
  end

  return "Market Min Trade Vol: "..value
end

-- Dissect: Market Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Reject Reason

binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.size = 1

-- Parse: Mass Cancel Reject Reason
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.parse = TvbRange.uint

-- Display: Mass Cancel Reject Reason
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.display = function(value)
  if value == 99 then
    return "Mass Cancel Reject Reason: Other (99)"
  end
  if value == 254 then
    return "Mass Cancel Reject Reason: Non Representable (254)"
  end
  if value == 255 then
    return "Mass Cancel Reject Reason: No Value"
  end

  return "Mass Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Reject Reason
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Request Type

binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type = {}

-- Size: Mass Cancel Request Type
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.size = 1

-- Display: Mass Cancel Request Type
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mass Cancel Request Type: No Value"
  end

  if value == "1" then
    return "Mass Cancel Request Type: Cancel Symbol Orders (1)"
  end
  if value == "~" then
    return "Mass Cancel Request Type: Non Representable (~)"
  end

  return "Mass Cancel Request Type: Unknown("..value..")"
end

-- Dissect: Mass Cancel Request Type
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.mass_cancel_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Response

binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response = {}

-- Size: Mass Cancel Response
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response.size = 1

-- Display: Mass Cancel Response
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mass Cancel Response: No Value"
  end

  if value == "0" then
    return "Mass Cancel Response: Cancel Request Rejected (0)"
  end
  if value == "1" then
    return "Mass Cancel Response: Cancel Symbol Orders (1)"
  end
  if value == "~" then
    return "Mass Cancel Response: Non Representable (~)"
  end

  return "Mass Cancel Response: Unknown("..value..")"
end

-- Dissect: Mass Cancel Response
binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.mass_cancel_response, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Type

binance_binancespot_fixapi_sbe_v1_2.match_type = {}

-- Size: Match Type
binance_binancespot_fixapi_sbe_v1_2.match_type.size = 1

-- Display: Match Type
binance_binancespot_fixapi_sbe_v1_2.match_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Match Type: No Value"
  end

  if value == "1" then
    return "Match Type: One Party Trade Report (1)"
  end
  if value == "4" then
    return "Match Type: Auto Match (4)"
  end
  if value == "~" then
    return "Match Type: Non Representable (~)"
  end
  if value == 0 then
    return "Match Type: No Value"
  end

  return "Match Type: Unknown("..value..")"
end

-- Dissect: Match Type
binance_binancespot_fixapi_sbe_v1_2.match_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.match_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.match_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Match Type: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.match_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Floor

binance_binancespot_fixapi_sbe_v1_2.max_floor = {}

-- Size: Max Floor
binance_binancespot_fixapi_sbe_v1_2.max_floor.size = 8

-- Parse: Max Floor
binance_binancespot_fixapi_sbe_v1_2.max_floor.parse = TvbRange.le_int64

-- Display: Max Floor
binance_binancespot_fixapi_sbe_v1_2.max_floor.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Max Floor: No Value"
  end

  return "Max Floor: "..value
end

-- Dissect: Max Floor
binance_binancespot_fixapi_sbe_v1_2.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.max_floor.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.max_floor.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_floor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Trade Vol

binance_binancespot_fixapi_sbe_v1_2.max_trade_vol = {}

-- Size: Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.size = 8

-- Parse: Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.parse = TvbRange.le_int64

-- Display: Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Max Trade Vol: No Value"
  end

  return "Max Trade Vol: "..value
end

-- Dissect: Max Trade Vol
binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px

binance_binancespot_fixapi_sbe_v1_2.md_entry_px = {}

-- Size: Md Entry Px
binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size = 8

-- Parse: Md Entry Px
binance_binancespot_fixapi_sbe_v1_2.md_entry_px.parse = TvbRange.le_int64

-- Display: Md Entry Px
binance_binancespot_fixapi_sbe_v1_2.md_entry_px.display = function(value)
  return "Md Entry Px: "..value
end

-- Dissect: Md Entry Px
binance_binancespot_fixapi_sbe_v1_2.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.md_entry_px.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_entry_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size

binance_binancespot_fixapi_sbe_v1_2.md_entry_size = {}

-- Size: Md Entry Size
binance_binancespot_fixapi_sbe_v1_2.md_entry_size.size = 8

-- Parse: Md Entry Size
binance_binancespot_fixapi_sbe_v1_2.md_entry_size.parse = TvbRange.le_int64

-- Display: Md Entry Size
binance_binancespot_fixapi_sbe_v1_2.md_entry_size.display = function(value)
  return "Md Entry Size: "..value
end

-- Dissect: Md Entry Size
binance_binancespot_fixapi_sbe_v1_2.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_entry_size.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.md_entry_size.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_entry_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size Optional: MDEntrySize

binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional = {}

-- Size: Md Entry Size Optional
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.size = 8

-- Parse: Md Entry Size Optional
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.parse = TvbRange.le_int64

-- Display: Md Entry Size Optional
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Md Entry Size Optional: No Value"
  end

  return "Md Entry Size Optional: "..value
end

-- Dissect: Md Entry Size Optional
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type

binance_binancespot_fixapi_sbe_v1_2.md_entry_type = {}

-- Size: Md Entry Type
binance_binancespot_fixapi_sbe_v1_2.md_entry_type.size = 1

-- Display: Md Entry Type
binance_binancespot_fixapi_sbe_v1_2.md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type: No Value"
  end

  if value == "0" then
    return "Md Entry Type: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type: Offer (1)"
  end
  if value == "2" then
    return "Md Entry Type: Trade (2)"
  end
  if value == "~" then
    return "Md Entry Type: Non Representable (~)"
  end

  return "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
binance_binancespot_fixapi_sbe_v1_2.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Id Data

binance_binancespot_fixapi_sbe_v1_2.md_req_id_data = {}

-- Display: Md Req Id Data
binance_binancespot_fixapi_sbe_v1_2.md_req_id_data.display = function(value)
  return "Md Req Id Data: "..value
end

-- Dissect runtime sized field: Md Req Id Data
binance_binancespot_fixapi_sbe_v1_2.md_req_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_req_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Md Req Id Length

binance_binancespot_fixapi_sbe_v1_2.md_req_id_length = {}

-- Size: Md Req Id Length
binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.size = 1

-- Parse: Md Req Id Length
binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.parse = TvbRange.uint

-- Display: Md Req Id Length
binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.display = function(value)
  return "Md Req Id Length: "..value
end

-- Dissect: Md Req Id Length
binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Req Rej Reason

binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason = {}

-- Size: Md Req Rej Reason
binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason.size = 1

-- Display: Md Req Rej Reason
binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Req Rej Reason: No Value"
  end

  if value == "1" then
    return "Md Req Rej Reason: Duplicate Md Req Id (1)"
  end
  if value == "2" then
    return "Md Req Rej Reason: Too Many Subscriptions (2)"
  end
  if value == "~" then
    return "Md Req Rej Reason: Non Representable (~)"
  end
  if value == 0 then
    return "Md Req Rej Reason: No Value"
  end

  return "Md Req Rej Reason: Unknown("..value..")"
end

-- Dissect: Md Req Rej Reason
binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Md Req Rej Reason: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_rej_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Handling

binance_binancespot_fixapi_sbe_v1_2.message_handling = {}

-- Size: Message Handling
binance_binancespot_fixapi_sbe_v1_2.message_handling.size = 1

-- Parse: Message Handling
binance_binancespot_fixapi_sbe_v1_2.message_handling.parse = TvbRange.uint

-- Display: Message Handling
binance_binancespot_fixapi_sbe_v1_2.message_handling.display = function(value)
  if value == 1 then
    return "Message Handling: Unordered (1)"
  end
  if value == 2 then
    return "Message Handling: Sequential (2)"
  end
  if value == 254 then
    return "Message Handling: Non Representable (254)"
  end
  if value == 255 then
    return "Message Handling: No Value"
  end

  return "Message Handling: Unknown("..value..")"
end

-- Dissect: Message Handling
binance_binancespot_fixapi_sbe_v1_2.message_handling.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.message_handling.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.message_handling.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.message_handling.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.message_handling, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of the message, the framing header included

binance_binancespot_fixapi_sbe_v1_2.message_length = {}

-- Size: Message Length
binance_binancespot_fixapi_sbe_v1_2.message_length.size = 4

-- Parse: Message Length
binance_binancespot_fixapi_sbe_v1_2.message_length.parse = TvbRange.le_uint

-- Display: Message Length
binance_binancespot_fixapi_sbe_v1_2.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
binance_binancespot_fixapi_sbe_v1_2.message_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.message_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.message_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price Increment

binance_binancespot_fixapi_sbe_v1_2.min_price_increment = {}

-- Size: Min Price Increment
binance_binancespot_fixapi_sbe_v1_2.min_price_increment.size = 8

-- Parse: Min Price Increment
binance_binancespot_fixapi_sbe_v1_2.min_price_increment.parse = TvbRange.le_int64

-- Display: Min Price Increment
binance_binancespot_fixapi_sbe_v1_2.min_price_increment.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Min Price Increment: No Value"
  end

  return "Min Price Increment: "..value
end

-- Dissect: Min Price Increment
binance_binancespot_fixapi_sbe_v1_2.min_price_increment.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.min_price_increment.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.min_price_increment.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.min_price_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Qty Increment

binance_binancespot_fixapi_sbe_v1_2.min_qty_increment = {}

-- Size: Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.size = 8

-- Parse: Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.parse = TvbRange.le_int64

-- Display: Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Min Qty Increment: No Value"
  end

  return "Min Qty Increment: "..value
end

-- Dissect: Min Qty Increment
binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_qty_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Trade Vol

binance_binancespot_fixapi_sbe_v1_2.min_trade_vol = {}

-- Size: Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.size = 8

-- Parse: Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.parse = TvbRange.le_int64

-- Display: Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Min Trade Vol: No Value"
  end

  return "Min Trade Vol: "..value
end

-- Dissect: Min Trade Vol
binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_trade_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Misc Fee Amt

binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt = {}

-- Size: Misc Fee Amt
binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.size = 8

-- Parse: Misc Fee Amt
binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.parse = TvbRange.le_int64

-- Display: Misc Fee Amt
binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.display = function(value)
  return "Misc Fee Amt: "..value
end

-- Dissect: Misc Fee Amt
binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_amt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Misc Fee Curr Data

binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_data = {}

-- Display: Misc Fee Curr Data
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_data.display = function(value)
  return "Misc Fee Curr Data: "..value
end

-- Dissect runtime sized field: Misc Fee Curr Data
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_curr_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Misc Fee Curr Length

binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length = {}

-- Size: Misc Fee Curr Length
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.size = 1

-- Parse: Misc Fee Curr Length
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.parse = TvbRange.uint

-- Display: Misc Fee Curr Length
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.display = function(value)
  return "Misc Fee Curr Length: "..value
end

-- Dissect: Misc Fee Curr Length
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_curr_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Misc Fee Type

binance_binancespot_fixapi_sbe_v1_2.misc_fee_type = {}

-- Size: Misc Fee Type
binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.size = 1

-- Parse: Misc Fee Type
binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.parse = TvbRange.uint

-- Display: Misc Fee Type
binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.labels = {
  [4] = "Misc Fee Type: Exchange Fees (4)",
  [254] = "Misc Fee Type: Non Representable (254)",
}

binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.labels[value] or "Misc Fee Type: Unknown("..value..")"
end

-- Dissect: Misc Fee Type
binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group uint 16: numInGroup

binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16 = {}

-- Size: Num In Group uint 16
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.size = 2

-- Parse: Num In Group uint 16
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.parse = TvbRange.le_uint

-- Display: Num In Group uint 16
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.display = function(value)
  return "Num In Group uint 16: "..value
end

-- Dissect: Num In Group uint 16
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.num_in_group_uint_16, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group uint 32: numInGroup

binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32 = {}

-- Size: Num In Group uint 32
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.size = 4

-- Parse: Num In Group uint 32
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.parse = TvbRange.le_uint

-- Display: Num In Group uint 32
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.display = function(value)
  return "Num In Group uint 32: "..value
end

-- Dissect: Num In Group uint 32
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.num_in_group_uint_32, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group uint 8: numInGroup

binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8 = {}

-- Size: Num In Group uint 8
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.size = 1

-- Parse: Num In Group uint 8
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.parse = TvbRange.uint

-- Display: Num In Group uint 8
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.display = function(value)
  return "Num In Group uint 8: "..value
end

-- Dissect: Num In Group uint 8
binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.num_in_group_uint_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opo

binance_binancespot_fixapi_sbe_v1_2.opo = {}

-- Size: Opo
binance_binancespot_fixapi_sbe_v1_2.opo.size = 1

-- Parse: Opo
binance_binancespot_fixapi_sbe_v1_2.opo.parse = TvbRange.uint

-- Display: Opo
binance_binancespot_fixapi_sbe_v1_2.opo.display = function(value)
  if value == 0 then
    return "Opo: False (0)"
  end
  if value == 1 then
    return "Opo: True (1)"
  end
  if value == 255 then
    return "Opo: No Value"
  end

  return "Opo: Unknown("..value..")"
end

-- Dissect: Opo
binance_binancespot_fixapi_sbe_v1_2.opo.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.opo.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.opo.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.opo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.opo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Rej Reason

binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason = {}

-- Size: Ord Rej Reason
binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.size = 1

-- Parse: Ord Rej Reason
binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.parse = TvbRange.uint

-- Display: Ord Rej Reason
binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.display = function(value)
  if value == 99 then
    return "Ord Rej Reason: Other (99)"
  end
  if value == 254 then
    return "Ord Rej Reason: Non Representable (254)"
  end
  if value == 255 then
    return "Ord Rej Reason: No Value"
  end

  return "Ord Rej Reason: Unknown("..value..")"
end

-- Dissect: Ord Rej Reason
binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ord_rej_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Status

binance_binancespot_fixapi_sbe_v1_2.ord_status = {}

-- Size: Ord Status
binance_binancespot_fixapi_sbe_v1_2.ord_status.size = 1

-- Display: Ord Status
binance_binancespot_fixapi_sbe_v1_2.ord_status.display = function(value)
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
  if value == "8" then
    return "Ord Status: Rejected (8)"
  end
  if value == "A" then
    return "Ord Status: Pending New (A)"
  end
  if value == "C" then
    return "Ord Status: Expired (C)"
  end
  if value == "~" then
    return "Ord Status: Non Representable (~)"
  end

  return "Ord Status: Unknown("..value..")"
end

-- Dissect: Ord Status
binance_binancespot_fixapi_sbe_v1_2.ord_status.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.ord_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.ord_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ord_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type

binance_binancespot_fixapi_sbe_v1_2.ord_type = {}

-- Size: Ord Type
binance_binancespot_fixapi_sbe_v1_2.ord_type.size = 1

-- Display: Ord Type
binance_binancespot_fixapi_sbe_v1_2.ord_type.display = function(value)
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
  if value == "3" then
    return "Ord Type: Stop (3)"
  end
  if value == "4" then
    return "Ord Type: Stop Limit (4)"
  end
  if value == "P" then
    return "Ord Type: Pegged (P)"
  end
  if value == "~" then
    return "Ord Type: Non Representable (~)"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
binance_binancespot_fixapi_sbe_v1_2.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Cancel Request And New Order Single Mode

binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode = {}

-- Size: Order Cancel Request And New Order Single Mode
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.size = 1

-- Parse: Order Cancel Request And New Order Single Mode
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.parse = TvbRange.uint

-- Display: Order Cancel Request And New Order Single Mode
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.labels = {
  [1] = "Order Cancel Request And New Order Single Mode: Stop On Failure (1)",
  [2] = "Order Cancel Request And New Order Single Mode: Allow Failure (2)",
  [254] = "Order Cancel Request And New Order Single Mode: Non Representable (254)",
}

binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.labels[value] or "Order Cancel Request And New Order Single Mode: Unknown("..value..")"
end

-- Dissect: Order Cancel Request And New Order Single Mode
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_request_and_new_order_single_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity

binance_binancespot_fixapi_sbe_v1_2.order_capacity = {}

-- Size: Order Capacity
binance_binancespot_fixapi_sbe_v1_2.order_capacity.size = 1

-- Display: Order Capacity
binance_binancespot_fixapi_sbe_v1_2.order_capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Capacity: No Value"
  end

  if value == "A" then
    return "Order Capacity: Agency (A)"
  end
  if value == "P" then
    return "Order Capacity: Principal (P)"
  end
  if value == "~" then
    return "Order Capacity: Non Representable (~)"
  end
  if value == 0 then
    return "Order Capacity: No Value"
  end

  return "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
binance_binancespot_fixapi_sbe_v1_2.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.order_capacity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Capacity: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Creation Time

binance_binancespot_fixapi_sbe_v1_2.order_creation_time = {}

-- Size: Order Creation Time
binance_binancespot_fixapi_sbe_v1_2.order_creation_time.size = 8

-- Parse: Order Creation Time
binance_binancespot_fixapi_sbe_v1_2.order_creation_time.parse = TvbRange.le_int64

-- Dissect: Order Creation Time
binance_binancespot_fixapi_sbe_v1_2.order_creation_time.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_creation_time.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.order_creation_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_creation_time
  if binance_binancespot_fixapi_sbe_v1_2.timestamp_format == 3 then field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_creation_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Order Creation Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

binance_binancespot_fixapi_sbe_v1_2.order_id = {}

-- Size: Order Id
binance_binancespot_fixapi_sbe_v1_2.order_id.size = 8

-- Parse: Order Id
binance_binancespot_fixapi_sbe_v1_2.order_id.parse = TvbRange.le_int64

-- Display: Order Id
binance_binancespot_fixapi_sbe_v1_2.order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
binance_binancespot_fixapi_sbe_v1_2.order_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.order_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty

binance_binancespot_fixapi_sbe_v1_2.order_qty = {}

-- Size: Order Qty
binance_binancespot_fixapi_sbe_v1_2.order_qty.size = 8

-- Parse: Order Qty
binance_binancespot_fixapi_sbe_v1_2.order_qty.parse = TvbRange.le_int64

-- Display: Order Qty
binance_binancespot_fixapi_sbe_v1_2.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
binance_binancespot_fixapi_sbe_v1_2.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.order_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty Optional: OrderQty

binance_binancespot_fixapi_sbe_v1_2.order_qty_optional = {}

-- Size: Order Qty Optional
binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.size = 8

-- Parse: Order Qty Optional
binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.parse = TvbRange.le_int64

-- Display: Order Qty Optional
binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Qty Optional: No Value"
  end

  return "Order Qty Optional: "..value
end

-- Dissect: Order Qty Optional
binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Rate Limit Exceeded Mode

binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode = {}

-- Size: Order Rate Limit Exceeded Mode
binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.size = 1

-- Parse: Order Rate Limit Exceeded Mode
binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.parse = TvbRange.uint

-- Display: Order Rate Limit Exceeded Mode
binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.display = function(value)
  if value == 1 then
    return "Order Rate Limit Exceeded Mode: Do Nothing (1)"
  end
  if value == 2 then
    return "Order Rate Limit Exceeded Mode: Cancel Only (2)"
  end
  if value == 254 then
    return "Order Rate Limit Exceeded Mode: Non Representable (254)"
  end
  if value == 255 then
    return "Order Rate Limit Exceeded Mode: No Value"
  end

  return "Order Rate Limit Exceeded Mode: Unknown("..value..")"
end

-- Dissect: Order Rate Limit Exceeded Mode
binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_rate_limit_exceeded_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl List Id Data

binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_data = {}

-- Display: Orig Cl List Id Data
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_data.display = function(value)
  return "Orig Cl List Id Data: "..value
end

-- Dissect runtime sized field: Orig Cl List Id Data
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_list_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Orig Cl List Id Length

binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length = {}

-- Size: Orig Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.size = 1

-- Parse: Orig Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.parse = TvbRange.uint

-- Display: Orig Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.display = function(value)
  return "Orig Cl List Id Length: "..value
end

-- Dissect: Orig Cl List Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_list_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id Data

binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_data = {}

-- Display: Orig Cl Ord Id Data
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_data.display = function(value)
  return "Orig Cl Ord Id Data: "..value
end

-- Dissect runtime sized field: Orig Cl Ord Id Data
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_ord_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Orig Cl Ord Id Length

binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length = {}

-- Size: Orig Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.size = 1

-- Parse: Orig Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.parse = TvbRange.uint

-- Display: Orig Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.display = function(value)
  return "Orig Cl Ord Id Length: "..value
end

-- Dissect: Orig Cl Ord Id Length
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_ord_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Move Type

binance_binancespot_fixapi_sbe_v1_2.peg_move_type = {}

-- Size: Peg Move Type
binance_binancespot_fixapi_sbe_v1_2.peg_move_type.size = 1

-- Parse: Peg Move Type
binance_binancespot_fixapi_sbe_v1_2.peg_move_type.parse = TvbRange.uint

-- Display: Peg Move Type
binance_binancespot_fixapi_sbe_v1_2.peg_move_type.display = function(value)
  if value == 1 then
    return "Peg Move Type: Fixed (1)"
  end
  if value == 254 then
    return "Peg Move Type: Non Representable (254)"
  end
  if value == 255 then
    return "Peg Move Type: No Value"
  end

  return "Peg Move Type: Unknown("..value..")"
end

-- Dissect: Peg Move Type
binance_binancespot_fixapi_sbe_v1_2.peg_move_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.peg_move_type.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.peg_move_type.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.peg_move_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_move_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Offset Type

binance_binancespot_fixapi_sbe_v1_2.peg_offset_type = {}

-- Size: Peg Offset Type
binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.size = 1

-- Display: Peg Offset Type
binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Peg Offset Type: No Value"
  end

  if value == "3" then
    return "Peg Offset Type: Price Tier (3)"
  end
  if value == "~" then
    return "Peg Offset Type: Non Representable (~)"
  end
  if value == 0 then
    return "Peg Offset Type: No Value"
  end

  return "Peg Offset Type: Unknown("..value..")"
end

-- Dissect: Peg Offset Type
binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Peg Offset Type: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_offset_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Offset Value

binance_binancespot_fixapi_sbe_v1_2.peg_offset_value = {}

-- Size: Peg Offset Value
binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.size = 1

-- Parse: Peg Offset Value
binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.parse = TvbRange.uint

-- Display: Peg Offset Value
binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Peg Offset Value: No Value"
  end

  return "Peg Offset Value: "..value
end

-- Dissect: Peg Offset Value
binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_offset_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Price Type

binance_binancespot_fixapi_sbe_v1_2.peg_price_type = {}

-- Size: Peg Price Type
binance_binancespot_fixapi_sbe_v1_2.peg_price_type.size = 1

-- Display: Peg Price Type
binance_binancespot_fixapi_sbe_v1_2.peg_price_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Peg Price Type: No Value"
  end

  if value == "4" then
    return "Peg Price Type: Market Peg (4)"
  end
  if value == "5" then
    return "Peg Price Type: Primary Peg (5)"
  end
  if value == "~" then
    return "Peg Price Type: Non Representable (~)"
  end
  if value == 0 then
    return "Peg Price Type: No Value"
  end

  return "Peg Price Type: Unknown("..value..")"
end

-- Dissect: Peg Price Type
binance_binancespot_fixapi_sbe_v1_2.peg_price_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.peg_price_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.peg_price_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Peg Price Type: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.peg_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pegged Price

binance_binancespot_fixapi_sbe_v1_2.pegged_price = {}

-- Size: Pegged Price
binance_binancespot_fixapi_sbe_v1_2.pegged_price.size = 8

-- Parse: Pegged Price
binance_binancespot_fixapi_sbe_v1_2.pegged_price.parse = TvbRange.le_int64

-- Display: Pegged Price
binance_binancespot_fixapi_sbe_v1_2.pegged_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Pegged Price: No Value"
  end

  return "Pegged Price: "..value
end

-- Dissect: Pegged Price
binance_binancespot_fixapi_sbe_v1_2.pegged_price.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.pegged_price.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.pegged_price.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.pegged_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.pegged_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prevented Execution Price

binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price = {}

-- Size: Prevented Execution Price
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.size = 8

-- Parse: Prevented Execution Price
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.parse = TvbRange.le_int64

-- Display: Prevented Execution Price
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Prevented Execution Price: No Value"
  end

  return "Prevented Execution Price: "..value
end

-- Dissect: Prevented Execution Price
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prevented Execution Qty

binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty = {}

-- Size: Prevented Execution Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.size = 8

-- Parse: Prevented Execution Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.parse = TvbRange.le_int64

-- Display: Prevented Execution Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Prevented Execution Qty: No Value"
  end

  return "Prevented Execution Qty: "..value
end

-- Dissect: Prevented Execution Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prevented Match Id

binance_binancespot_fixapi_sbe_v1_2.prevented_match_id = {}

-- Size: Prevented Match Id
binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.size = 8

-- Parse: Prevented Match Id
binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.parse = TvbRange.le_int64

-- Display: Prevented Match Id
binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Prevented Match Id: No Value"
  end

  return "Prevented Match Id: "..value
end

-- Dissect: Prevented Match Id
binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prevented Qty

binance_binancespot_fixapi_sbe_v1_2.prevented_qty = {}

-- Size: Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_qty.size = 8

-- Parse: Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_qty.parse = TvbRange.le_int64

-- Display: Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_qty.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Prevented Qty: No Value"
  end

  return "Prevented Qty: "..value
end

-- Dissect: Prevented Qty
binance_binancespot_fixapi_sbe_v1_2.prevented_qty.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.prevented_qty.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.prevented_qty.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.prevented_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

binance_binancespot_fixapi_sbe_v1_2.price = {}

-- Size: Price
binance_binancespot_fixapi_sbe_v1_2.price.size = 8

-- Parse: Price
binance_binancespot_fixapi_sbe_v1_2.price.parse = TvbRange.le_int64

-- Display: Price
binance_binancespot_fixapi_sbe_v1_2.price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Dissect: Price
binance_binancespot_fixapi_sbe_v1_2.price.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.price.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.price.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Exponent

binance_binancespot_fixapi_sbe_v1_2.price_exponent = {}

-- Size: Price Exponent
binance_binancespot_fixapi_sbe_v1_2.price_exponent.size = 1

-- Parse: Price Exponent
binance_binancespot_fixapi_sbe_v1_2.price_exponent.parse = TvbRange.int

-- Store: Price Exponent
binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = nil

-- Generated: Price Exponent
binance_binancespot_fixapi_sbe_v1_2.price_exponent.generated = function(value, range, packet, parent)
  local display = binance_binancespot_fixapi_sbe_v1_2.price_exponent.display(value)
  local price_exponent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.price_exponent, range, value, display)
  tree.set_generated(price_exponent)
end

-- Display: Price Exponent
binance_binancespot_fixapi_sbe_v1_2.price_exponent.display = function(value)
  return "Price Exponent: "..value
end

-- Dissect: Price Exponent
binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.price_exponent.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.price_exponent.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.price_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.price_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Qty Exponent

binance_binancespot_fixapi_sbe_v1_2.qty_exponent = {}

-- Size: Qty Exponent
binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size = 1

-- Parse: Qty Exponent
binance_binancespot_fixapi_sbe_v1_2.qty_exponent.parse = TvbRange.int

-- Store: Qty Exponent
binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = nil

-- Generated: Qty Exponent
binance_binancespot_fixapi_sbe_v1_2.qty_exponent.generated = function(value, range, packet, parent)
  local display = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.display(value)
  local qty_exponent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.qty_exponent, range, value, display)
  tree.set_generated(qty_exponent)
end

-- Display: Qty Exponent
binance_binancespot_fixapi_sbe_v1_2.qty_exponent.display = function(value)
  return "Qty Exponent: "..value
end

-- Dissect: Qty Exponent
binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.qty_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Notional Limit

binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit = {}

-- Size: Quote Notional Limit
binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.size = 8

-- Parse: Quote Notional Limit
binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.parse = TvbRange.le_int64

-- Display: Quote Notional Limit
binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Quote Notional Limit: No Value"
  end

  return "Quote Notional Limit: "..value
end

-- Dissect: Quote Notional Limit
binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.quote_notional_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Raw Data Data

binance_binancespot_fixapi_sbe_v1_2.raw_data_data = {}

-- Display: Raw Data Data
binance_binancespot_fixapi_sbe_v1_2.raw_data_data.display = function(value)
  return "Raw Data Data: "..value
end

-- Dissect runtime sized field: Raw Data Data
binance_binancespot_fixapi_sbe_v1_2.raw_data_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.raw_data_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.raw_data_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Raw Data Length

binance_binancespot_fixapi_sbe_v1_2.raw_data_length = {}

-- Size: Raw Data Length
binance_binancespot_fixapi_sbe_v1_2.raw_data_length.size = 2

-- Parse: Raw Data Length
binance_binancespot_fixapi_sbe_v1_2.raw_data_length.parse = TvbRange.le_uint

-- Display: Raw Data Length
binance_binancespot_fixapi_sbe_v1_2.raw_data_length.display = function(value)
  return "Raw Data Length: "..value
end

-- Dissect: Raw Data Length
binance_binancespot_fixapi_sbe_v1_2.raw_data_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.raw_data_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.raw_data_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.raw_data_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.raw_data_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Recv Window

binance_binancespot_fixapi_sbe_v1_2.recv_window = {}

-- Size: Recv Window
binance_binancespot_fixapi_sbe_v1_2.recv_window.size = 4

-- Parse: Recv Window
binance_binancespot_fixapi_sbe_v1_2.recv_window.parse = TvbRange.le_uint

-- Display: Recv Window
binance_binancespot_fixapi_sbe_v1_2.recv_window.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Recv Window: No Value"
  end

  return "Recv Window: "..value
end

-- Dissect: Recv Window
binance_binancespot_fixapi_sbe_v1_2.recv_window.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.recv_window.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.recv_window.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.recv_window.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.recv_window, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Msg Type Data

binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_data = {}

-- Display: Ref Msg Type Data
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_data.display = function(value)
  return "Ref Msg Type Data: "..value
end

-- Dissect runtime sized field: Ref Msg Type Data
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_msg_type_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Ref Msg Type Length

binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length = {}

-- Size: Ref Msg Type Length
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.size = 1

-- Parse: Ref Msg Type Length
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.parse = TvbRange.uint

-- Display: Ref Msg Type Length
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.display = function(value)
  return "Ref Msg Type Length: "..value
end

-- Dissect: Ref Msg Type Length
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_msg_type_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Seq Num

binance_binancespot_fixapi_sbe_v1_2.ref_seq_num = {}

-- Size: Ref Seq Num
binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.size = 4

-- Parse: Ref Seq Num
binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.parse = TvbRange.le_uint

-- Display: Ref Seq Num
binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Ref Seq Num: No Value"
  end

  return "Ref Seq Num: "..value
end

-- Dissect: Ref Seq Num
binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Tag Id

binance_binancespot_fixapi_sbe_v1_2.ref_tag_id = {}

-- Size: Ref Tag Id
binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.size = 4

-- Parse: Ref Tag Id
binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.parse = TvbRange.le_uint

-- Display: Ref Tag Id
binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Ref Tag Id: No Value"
  end

  return "Ref Tag Id: "..value
end

-- Dissect: Ref Tag Id
binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_tag_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Req Id Data

binance_binancespot_fixapi_sbe_v1_2.req_id_data = {}

-- Display: Req Id Data
binance_binancespot_fixapi_sbe_v1_2.req_id_data.display = function(value)
  return "Req Id Data: "..value
end

-- Dissect runtime sized field: Req Id Data
binance_binancespot_fixapi_sbe_v1_2.req_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.req_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.req_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Req Id Length

binance_binancespot_fixapi_sbe_v1_2.req_id_length = {}

-- Size: Req Id Length
binance_binancespot_fixapi_sbe_v1_2.req_id_length.size = 1

-- Parse: Req Id Length
binance_binancespot_fixapi_sbe_v1_2.req_id_length.parse = TvbRange.uint

-- Display: Req Id Length
binance_binancespot_fixapi_sbe_v1_2.req_id_length.display = function(value)
  return "Req Id Length: "..value
end

-- Dissect: Req Id Length
binance_binancespot_fixapi_sbe_v1_2.req_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.req_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.req_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.req_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.req_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reset Seq Num Flag

binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag = {}

-- Size: Reset Seq Num Flag
binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.size = 1

-- Parse: Reset Seq Num Flag
binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.parse = TvbRange.uint

-- Display: Reset Seq Num Flag
binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.display = function(value)
  if value == 0 then
    return "Reset Seq Num Flag: False (0)"
  end
  if value == 1 then
    return "Reset Seq Num Flag: True (1)"
  end
  if value == 255 then
    return "Reset Seq Num Flag: No Value"
  end

  return "Reset Seq Num Flag: Unknown("..value..")"
end

-- Dissect: Reset Seq Num Flag
binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.reset_seq_num_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Mode

binance_binancespot_fixapi_sbe_v1_2.response_mode = {}

-- Size: Response Mode
binance_binancespot_fixapi_sbe_v1_2.response_mode.size = 1

-- Parse: Response Mode
binance_binancespot_fixapi_sbe_v1_2.response_mode.parse = TvbRange.uint

-- Display: Response Mode
binance_binancespot_fixapi_sbe_v1_2.response_mode.display = function(value)
  if value == 1 then
    return "Response Mode: Everything (1)"
  end
  if value == 2 then
    return "Response Mode: Only Acks (2)"
  end
  if value == 254 then
    return "Response Mode: Non Representable (254)"
  end
  if value == 255 then
    return "Response Mode: No Value"
  end

  return "Response Mode: Unknown("..value..")"
end

-- Dissect: Response Mode
binance_binancespot_fixapi_sbe_v1_2.response_mode.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.response_mode.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.response_mode.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.response_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.response_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sbe Schema Id Version Deprecated

binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated = {}

-- Size: Sbe Schema Id Version Deprecated
binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.size = 1

-- Parse: Sbe Schema Id Version Deprecated
binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.parse = TvbRange.uint

-- Display: Sbe Schema Id Version Deprecated
binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.labels = {
  [0] = "Sbe Schema Id Version Deprecated: False (0)",
  [1] = "Sbe Schema Id Version Deprecated: True (1)",
}

binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.labels[value] or "Sbe Schema Id Version Deprecated: Unknown("..value..")"
end

-- Dissect: Sbe Schema Id Version Deprecated
binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.sbe_schema_id_version_deprecated, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Id of the schema the message belongs to

binance_binancespot_fixapi_sbe_v1_2.schema_id = {}

-- Size: Schema Id
binance_binancespot_fixapi_sbe_v1_2.schema_id.size = 2

-- Parse: Schema Id
binance_binancespot_fixapi_sbe_v1_2.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
binance_binancespot_fixapi_sbe_v1_2.schema_id.display = function(value)
  if value == 1 then
    return "Schema Id: Fix Sbe (1)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
binance_binancespot_fixapi_sbe_v1_2.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.schema_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.schema_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary External Account Id

binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id = {}

-- Size: Secondary External Account Id
binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.size = 8

-- Parse: Secondary External Account Id
binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.parse = TvbRange.le_int64

-- Display: Secondary External Account Id
binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Secondary External Account Id: No Value"
  end

  return "Secondary External Account Id: "..value
end

-- Dissect: Secondary External Account Id
binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_external_account_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Order Id

binance_binancespot_fixapi_sbe_v1_2.secondary_order_id = {}

-- Size: Secondary Order Id
binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.size = 8

-- Parse: Secondary Order Id
binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.parse = TvbRange.le_int64

-- Display: Secondary Order Id
binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Secondary Order Id: No Value"
  end

  return "Secondary Order Id: "..value
end

-- Dissect: Secondary Order Id
binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Symbol Data

binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_data = {}

-- Display: Secondary Symbol Data
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_data.display = function(value)
  return "Secondary Symbol Data: "..value
end

-- Dissect runtime sized field: Secondary Symbol Data
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_symbol_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Secondary Symbol Length

binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length = {}

-- Size: Secondary Symbol Length
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.size = 1

-- Parse: Secondary Symbol Length
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.parse = TvbRange.uint

-- Display: Secondary Symbol Length
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.display = function(value)
  return "Secondary Symbol Length: "..value
end

-- Dissect: Secondary Symbol Length
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_symbol_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Trade Prevention Mode

binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode = {}

-- Size: Self Trade Prevention Mode
binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.size = 1

-- Display: Self Trade Prevention Mode
binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Self Trade Prevention Mode: No Value"
  end

  if value == "1" then
    return "Self Trade Prevention Mode: None (1)"
  end
  if value == "2" then
    return "Self Trade Prevention Mode: Expire Taker (2)"
  end
  if value == "3" then
    return "Self Trade Prevention Mode: Expire Maker (3)"
  end
  if value == "4" then
    return "Self Trade Prevention Mode: Expire Both (4)"
  end
  if value == "5" then
    return "Self Trade Prevention Mode: Decrement (5)"
  end
  if value == "6" then
    return "Self Trade Prevention Mode: Transfer (6)"
  end
  if value == "~" then
    return "Self Trade Prevention Mode: Non Representable (~)"
  end
  if value == 0 then
    return "Self Trade Prevention Mode: No Value"
  end

  return "Self Trade Prevention Mode: Unknown("..value..")"
end

-- Dissect: Self Trade Prevention Mode
binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Self Trade Prevention Mode: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.self_trade_prevention_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sender Comp Id Data

binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_data = {}

-- Display: Sender Comp Id Data
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_data.display = function(value)
  return "Sender Comp Id Data: "..value
end

-- Dissect runtime sized field: Sender Comp Id Data
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.sender_comp_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Sender Comp Id Length

binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length = {}

-- Size: Sender Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.size = 1

-- Parse: Sender Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.parse = TvbRange.uint

-- Display: Sender Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.display = function(value)
  return "Sender Comp Id Length: "..value
end

-- Dissect: Sender Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.sender_comp_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: UTC timestamp in microseconds of the message

binance_binancespot_fixapi_sbe_v1_2.sending_time = {}

-- Size: Sending Time
binance_binancespot_fixapi_sbe_v1_2.sending_time.size = 8

-- Parse: Sending Time
binance_binancespot_fixapi_sbe_v1_2.sending_time.parse = TvbRange.le_int64

-- Dissect: Sending Time
binance_binancespot_fixapi_sbe_v1_2.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.sending_time.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.sending_time
  if binance_binancespot_fixapi_sbe_v1_2.timestamp_format == 3 then field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: Message sequence number

binance_binancespot_fixapi_sbe_v1_2.seq_num = {}

-- Size: Seq Num
binance_binancespot_fixapi_sbe_v1_2.seq_num.size = 4

-- Parse: Seq Num
binance_binancespot_fixapi_sbe_v1_2.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
binance_binancespot_fixapi_sbe_v1_2.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
binance_binancespot_fixapi_sbe_v1_2.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.seq_num.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.seq_num.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Reject Reason

binance_binancespot_fixapi_sbe_v1_2.session_reject_reason = {}

-- Size: Session Reject Reason
binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.size = 1

-- Parse: Session Reject Reason
binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.parse = TvbRange.uint

-- Display: Session Reject Reason
binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.display = function(value)
  if value == 0 then
    return "Session Reject Reason: Invalid Tag Number (0)"
  end
  if value == 1 then
    return "Session Reject Reason: Required Tag Missing (1)"
  end
  if value == 2 then
    return "Session Reject Reason: Tag Not Defined For This Message Type (2)"
  end
  if value == 3 then
    return "Session Reject Reason: Undefined Tag (3)"
  end
  if value == 5 then
    return "Session Reject Reason: Value Is Incorrect (5)"
  end
  if value == 6 then
    return "Session Reject Reason: Incorrect Data Format For Value (6)"
  end
  if value == 8 then
    return "Session Reject Reason: Signature Problem (8)"
  end
  if value == 10 then
    return "Session Reject Reason: Sending Time Accuracy Problem (10)"
  end
  if value == 13 then
    return "Session Reject Reason: Tag Appears More Than Once (13)"
  end
  if value == 14 then
    return "Session Reject Reason: Tag Specified Out Of Required Order (14)"
  end
  if value == 15 then
    return "Session Reject Reason: Repeating Group Fields Out Of Order (15)"
  end
  if value == 16 then
    return "Session Reject Reason: Incorrect Num In Group Count For Repeating Group (16)"
  end
  if value == 99 then
    return "Session Reject Reason: Other (99)"
  end
  if value == 254 then
    return "Session Reject Reason: Non Representable (254)"
  end
  if value == 255 then
    return "Session Reject Reason: No Value"
  end

  return "Session Reject Reason: Unknown("..value..")"
end

-- Dissect: Session Reject Reason
binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.session_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

binance_binancespot_fixapi_sbe_v1_2.side = {}

-- Size: Side
binance_binancespot_fixapi_sbe_v1_2.side.size = 1

-- Display: Side
binance_binancespot_fixapi_sbe_v1_2.side.display = function(value)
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
  if value == "~" then
    return "Side: Non Representable (~)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
binance_binancespot_fixapi_sbe_v1_2.side.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sor

binance_binancespot_fixapi_sbe_v1_2.sor = {}

-- Size: Sor
binance_binancespot_fixapi_sbe_v1_2.sor.size = 1

-- Parse: Sor
binance_binancespot_fixapi_sbe_v1_2.sor.parse = TvbRange.uint

-- Display: Sor
binance_binancespot_fixapi_sbe_v1_2.sor.display = function(value)
  if value == 0 then
    return "Sor: False (0)"
  end
  if value == 1 then
    return "Sor: True (1)"
  end
  if value == 255 then
    return "Sor: No Value"
  end

  return "Sor: Unknown("..value..")"
end

-- Dissect: Sor
binance_binancespot_fixapi_sbe_v1_2.sor.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.sor.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.sor.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.sor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.sor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Price Range

binance_binancespot_fixapi_sbe_v1_2.start_price_range = {}

-- Size: Start Price Range
binance_binancespot_fixapi_sbe_v1_2.start_price_range.size = 8

-- Parse: Start Price Range
binance_binancespot_fixapi_sbe_v1_2.start_price_range.parse = TvbRange.le_int64

-- Display: Start Price Range
binance_binancespot_fixapi_sbe_v1_2.start_price_range.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Start Price Range: No Value"
  end

  return "Start Price Range: "..value
end

-- Dissect: Start Price Range
binance_binancespot_fixapi_sbe_v1_2.start_price_range.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.start_price_range.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.start_price_range.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.start_price_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.start_price_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id

binance_binancespot_fixapi_sbe_v1_2.strategy_id = {}

-- Size: Strategy Id
binance_binancespot_fixapi_sbe_v1_2.strategy_id.size = 8

-- Parse: Strategy Id
binance_binancespot_fixapi_sbe_v1_2.strategy_id.parse = TvbRange.le_int64

-- Display: Strategy Id
binance_binancespot_fixapi_sbe_v1_2.strategy_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Strategy Id: No Value"
  end

  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
binance_binancespot_fixapi_sbe_v1_2.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.strategy_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.strategy_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Request Type

binance_binancespot_fixapi_sbe_v1_2.subscription_request_type = {}

-- Size: Subscription Request Type
binance_binancespot_fixapi_sbe_v1_2.subscription_request_type.size = 1

-- Display: Subscription Request Type
binance_binancespot_fixapi_sbe_v1_2.subscription_request_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Subscription Request Type: No Value"
  end

  if value == "1" then
    return "Subscription Request Type: Subscribe (1)"
  end
  if value == "2" then
    return "Subscription Request Type: Unsubscribe (2)"
  end
  if value == "~" then
    return "Subscription Request Type: Non Representable (~)"
  end

  return "Subscription Request Type: Unknown("..value..")"
end

-- Dissect: Subscription Request Type
binance_binancespot_fixapi_sbe_v1_2.subscription_request_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.subscription_request_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.subscription_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.subscription_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Data

binance_binancespot_fixapi_sbe_v1_2.symbol_data = {}

-- Display: Symbol Data
binance_binancespot_fixapi_sbe_v1_2.symbol_data.display = function(value)
  return "Symbol Data: "..value
end

-- Dissect runtime sized field: Symbol Data
binance_binancespot_fixapi_sbe_v1_2.symbol_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.symbol_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.symbol_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Symbol Length

binance_binancespot_fixapi_sbe_v1_2.symbol_length = {}

-- Size: Symbol Length
binance_binancespot_fixapi_sbe_v1_2.symbol_length.size = 1

-- Parse: Symbol Length
binance_binancespot_fixapi_sbe_v1_2.symbol_length.parse = TvbRange.uint

-- Display: Symbol Length
binance_binancespot_fixapi_sbe_v1_2.symbol_length.display = function(value)
  return "Symbol Length: "..value
end

-- Dissect: Symbol Length
binance_binancespot_fixapi_sbe_v1_2.symbol_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.symbol_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.symbol_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.symbol_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.symbol_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Target Comp Id Data

binance_binancespot_fixapi_sbe_v1_2.target_comp_id_data = {}

-- Display: Target Comp Id Data
binance_binancespot_fixapi_sbe_v1_2.target_comp_id_data.display = function(value)
  return "Target Comp Id Data: "..value
end

-- Dissect runtime sized field: Target Comp Id Data
binance_binancespot_fixapi_sbe_v1_2.target_comp_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.target_comp_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_comp_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Target Comp Id Length

binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length = {}

-- Size: Target Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.size = 1

-- Parse: Target Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.parse = TvbRange.uint

-- Display: Target Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.display = function(value)
  return "Target Comp Id Length: "..value
end

-- Dissect: Target Comp Id Length
binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_comp_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Target Strategy

binance_binancespot_fixapi_sbe_v1_2.target_strategy = {}

-- Size: Target Strategy
binance_binancespot_fixapi_sbe_v1_2.target_strategy.size = 4

-- Parse: Target Strategy
binance_binancespot_fixapi_sbe_v1_2.target_strategy.parse = TvbRange.le_int

-- Display: Target Strategy
binance_binancespot_fixapi_sbe_v1_2.target_strategy.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Target Strategy: No Value"
  end

  return "Target Strategy: "..value
end

-- Dissect: Target Strategy
binance_binancespot_fixapi_sbe_v1_2.target_strategy.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.target_strategy.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.target_strategy.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.target_strategy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_strategy, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template id of the message

binance_binancespot_fixapi_sbe_v1_2.template_id = {}

-- Size: Template Id
binance_binancespot_fixapi_sbe_v1_2.template_id.size = 2

-- Parse: Template Id
binance_binancespot_fixapi_sbe_v1_2.template_id.parse = TvbRange.le_uint

-- Display: Template Id
binance_binancespot_fixapi_sbe_v1_2.template_id.labels = {
  [20001] = "Template Id: Heartbeat Message (20001)",
  [20002] = "Template Id: Test Request Message (20002)",
  [20003] = "Template Id: Reject Message (20003)",
  [20004] = "Template Id: Logout Message (20004)",
  [198] = "Template Id: Execution Report Ack Message (198)",
  [98] = "Template Id: Execution Report Message (98)",
  [96] = "Template Id: Order Cancel Reject Message (96)",
  [97] = "Template Id: Order Cancel Request And New Order Single Message (97)",
  [20008] = "Template Id: Logon Message (20008)",
  [20009] = "Template Id: Logon Ack Message (20009)",
  [99] = "Template Id: New Order Single Message (99)",
  [100] = "Template Id: New Order List Message (100)",
  [101] = "Template Id: Order Cancel Request Message (101)",
  [102] = "Template Id: List Status Message (102)",
  [103] = "Template Id: Order Mass Cancel Request Message (103)",
  [104] = "Template Id: Order Mass Cancel Report Message (104)",
  [105] = "Template Id: Order Amend Keep Priority Request Message (105)",
  [106] = "Template Id: Order Amend Reject Message (106)",
  [120] = "Template Id: Limit Query Message (120)",
  [121] = "Template Id: Limit Response Message (121)",
  [200] = "Template Id: Instrument List Request Message (200)",
  [201] = "Template Id: Instrument List Message (201)",
  [202] = "Template Id: Market Data Request Message (202)",
  [203] = "Template Id: Market Data Request Reject Message (203)",
  [204] = "Template Id: Market Data Snapshot Message (204)",
  [205] = "Template Id: Market Data Incremental Trade Message (205)",
  [206] = "Template Id: Market Data Incremental Book Ticker Message (206)",
  [207] = "Template Id: Market Data Incremental Depth Message (207)",
  [20100] = "Template Id: News Message (20100)",
}

binance_binancespot_fixapi_sbe_v1_2.template_id.display = function(value)
  return binance_binancespot_fixapi_sbe_v1_2.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
binance_binancespot_fixapi_sbe_v1_2.template_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.template_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.template_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Req Id Data

binance_binancespot_fixapi_sbe_v1_2.test_req_id_data = {}

-- Display: Test Req Id Data
binance_binancespot_fixapi_sbe_v1_2.test_req_id_data.display = function(value)
  return "Test Req Id Data: "..value
end

-- Dissect runtime sized field: Test Req Id Data
binance_binancespot_fixapi_sbe_v1_2.test_req_id_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.test_req_id_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_req_id_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Test Req Id Length

binance_binancespot_fixapi_sbe_v1_2.test_req_id_length = {}

-- Size: Test Req Id Length
binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.size = 1

-- Parse: Test Req Id Length
binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.parse = TvbRange.uint

-- Display: Test Req Id Length
binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.display = function(value)
  return "Test Req Id Length: "..value
end

-- Dissect: Test Req Id Length
binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_req_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text Data

binance_binancespot_fixapi_sbe_v1_2.text_data = {}

-- Display: Text Data
binance_binancespot_fixapi_sbe_v1_2.text_data.display = function(value)
  return "Text Data: "..value
end

-- Dissect runtime sized field: Text Data
binance_binancespot_fixapi_sbe_v1_2.text_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.text_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.text_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Text Length

binance_binancespot_fixapi_sbe_v1_2.text_length = {}

-- Size: Text Length
binance_binancespot_fixapi_sbe_v1_2.text_length.size = 2

-- Parse: Text Length
binance_binancespot_fixapi_sbe_v1_2.text_length.parse = TvbRange.le_uint

-- Display: Text Length
binance_binancespot_fixapi_sbe_v1_2.text_length.display = function(value)
  return "Text Length: "..value
end

-- Dissect: Text Length
binance_binancespot_fixapi_sbe_v1_2.text_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.text_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.text_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.text_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.text_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

binance_binancespot_fixapi_sbe_v1_2.time_in_force = {}

-- Size: Time In Force
binance_binancespot_fixapi_sbe_v1_2.time_in_force.size = 1

-- Display: Time In Force
binance_binancespot_fixapi_sbe_v1_2.time_in_force.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Time In Force: No Value"
  end

  if value == "1" then
    return "Time In Force: Good Till Cancel (1)"
  end
  if value == "3" then
    return "Time In Force: Immediate Or Cancel (3)"
  end
  if value == "4" then
    return "Time In Force: Fill Or Kill (4)"
  end
  if value == "~" then
    return "Time In Force: Non Representable (~)"
  end
  if value == 0 then
    return "Time In Force: No Value"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
binance_binancespot_fixapi_sbe_v1_2.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.time_in_force.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.time_in_force.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Time In Force: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Affected Orders

binance_binancespot_fixapi_sbe_v1_2.total_affected_orders = {}

-- Size: Total Affected Orders
binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.size = 8

-- Parse: Total Affected Orders
binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.parse = TvbRange.le_int64

-- Display: Total Affected Orders
binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Total Affected Orders: No Value"
  end

  return "Total Affected Orders: "..value
end

-- Dissect: Total Affected Orders
binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.total_affected_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Group Id

binance_binancespot_fixapi_sbe_v1_2.trade_group_id = {}

-- Size: Trade Group Id
binance_binancespot_fixapi_sbe_v1_2.trade_group_id.size = 8

-- Parse: Trade Group Id
binance_binancespot_fixapi_sbe_v1_2.trade_group_id.parse = TvbRange.le_int64

-- Display: Trade Group Id
binance_binancespot_fixapi_sbe_v1_2.trade_group_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Trade Group Id: No Value"
  end

  return "Trade Group Id: "..value
end

-- Dissect: Trade Group Id
binance_binancespot_fixapi_sbe_v1_2.trade_group_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trade_group_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.trade_group_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.trade_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trade_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

binance_binancespot_fixapi_sbe_v1_2.trade_id = {}

-- Size: Trade Id
binance_binancespot_fixapi_sbe_v1_2.trade_id.size = 8

-- Parse: Trade Id
binance_binancespot_fixapi_sbe_v1_2.trade_id.parse = TvbRange.le_int64

-- Display: Trade Id
binance_binancespot_fixapi_sbe_v1_2.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
binance_binancespot_fixapi_sbe_v1_2.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trade_id.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.trade_id.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id Optional: TradeID

binance_binancespot_fixapi_sbe_v1_2.trade_id_optional = {}

-- Size: Trade Id Optional
binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.size = 8

-- Parse: Trade Id Optional
binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.parse = TvbRange.le_int64

-- Display: Trade Id Optional
binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Trade Id Optional: No Value"
  end

  return "Trade Id Optional: "..value
end

-- Dissect: Trade Id Optional
binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trade_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trailing Time

binance_binancespot_fixapi_sbe_v1_2.trailing_time = {}

-- Size: Trailing Time
binance_binancespot_fixapi_sbe_v1_2.trailing_time.size = 8

-- Parse: Trailing Time
binance_binancespot_fixapi_sbe_v1_2.trailing_time.parse = TvbRange.le_int64

-- Dissect: Trailing Time
binance_binancespot_fixapi_sbe_v1_2.trailing_time.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trailing_time.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.trailing_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.trailing_time
  if binance_binancespot_fixapi_sbe_v1_2.timestamp_format == 3 then field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.trailing_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trailing Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time

binance_binancespot_fixapi_sbe_v1_2.transact_time = {}

-- Size: Transact Time
binance_binancespot_fixapi_sbe_v1_2.transact_time.size = 8

-- Parse: Transact Time
binance_binancespot_fixapi_sbe_v1_2.transact_time.parse = TvbRange.le_int64

-- Dissect: Transact Time
binance_binancespot_fixapi_sbe_v1_2.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.transact_time.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time
  if binance_binancespot_fixapi_sbe_v1_2.timestamp_format == 3 then field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time Optional: TransactTime

binance_binancespot_fixapi_sbe_v1_2.transact_time_optional = {}

-- Size: Transact Time Optional
binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.size = 8

-- Parse: Transact Time Optional
binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.parse = TvbRange.le_int64

-- Dissect: Transact Time Optional
binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time_optional
  if binance_binancespot_fixapi_sbe_v1_2.timestamp_format == 3 then field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.transact_time_optional_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Transact Time Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Action

binance_binancespot_fixapi_sbe_v1_2.trigger_action = {}

-- Size: Trigger Action
binance_binancespot_fixapi_sbe_v1_2.trigger_action.size = 1

-- Display: Trigger Action
binance_binancespot_fixapi_sbe_v1_2.trigger_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trigger Action: No Value"
  end

  if value == "1" then
    return "Trigger Action: Activate (1)"
  end
  if value == "~" then
    return "Trigger Action: Non Representable (~)"
  end
  if value == 0 then
    return "Trigger Action: No Value"
  end

  return "Trigger Action: Unknown("..value..")"
end

-- Dissect: Trigger Action
binance_binancespot_fixapi_sbe_v1_2.trigger_action.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trigger_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.trigger_action.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trigger Action: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Price

binance_binancespot_fixapi_sbe_v1_2.trigger_price = {}

-- Size: Trigger Price
binance_binancespot_fixapi_sbe_v1_2.trigger_price.size = 8

-- Parse: Trigger Price
binance_binancespot_fixapi_sbe_v1_2.trigger_price.parse = TvbRange.le_int64

-- Display: Trigger Price
binance_binancespot_fixapi_sbe_v1_2.trigger_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Trigger Price: No Value"
  end

  return "Trigger Price: "..value
end

-- Dissect: Trigger Price
binance_binancespot_fixapi_sbe_v1_2.trigger_price.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trigger_price.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.trigger_price.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.trigger_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Price Direction

binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction = {}

-- Size: Trigger Price Direction
binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.size = 1

-- Display: Trigger Price Direction
binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trigger Price Direction: No Value"
  end

  if value == "U" then
    return "Trigger Price Direction: Up (U)"
  end
  if value == "D" then
    return "Trigger Price Direction: Down (D)"
  end
  if value == "~" then
    return "Trigger Price Direction: Non Representable (~)"
  end
  if value == 0 then
    return "Trigger Price Direction: No Value"
  end

  return "Trigger Price Direction: Unknown("..value..")"
end

-- Dissect: Trigger Price Direction
binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trigger Price Direction: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Price Type

binance_binancespot_fixapi_sbe_v1_2.trigger_price_type = {}

-- Size: Trigger Price Type
binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.size = 1

-- Display: Trigger Price Type
binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trigger Price Type: No Value"
  end

  if value == "2" then
    return "Trigger Price Type: Last Trade (2)"
  end
  if value == "~" then
    return "Trigger Price Type: Non Representable (~)"
  end
  if value == 0 then
    return "Trigger Price Type: No Value"
  end

  return "Trigger Price Type: Unknown("..value..")"
end

-- Dissect: Trigger Price Type
binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trigger Price Type: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Trailing Delta Bips

binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips = {}

-- Size: Trigger Trailing Delta Bips
binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.size = 8

-- Parse: Trigger Trailing Delta Bips
binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.parse = TvbRange.le_uint64

-- Display: Trigger Trailing Delta Bips
binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Trigger Trailing Delta Bips: No Value"
  end

  return "Trigger Trailing Delta Bips: "..value
end

-- Dissect: Trigger Trailing Delta Bips
binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_trailing_delta_bips, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Type

binance_binancespot_fixapi_sbe_v1_2.trigger_type = {}

-- Size: Trigger Type
binance_binancespot_fixapi_sbe_v1_2.trigger_type.size = 1

-- Display: Trigger Type
binance_binancespot_fixapi_sbe_v1_2.trigger_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trigger Type: No Value"
  end

  if value == "4" then
    return "Trigger Type: Price Movement (4)"
  end
  if value == "~" then
    return "Trigger Type: Non Representable (~)"
  end
  if value == 0 then
    return "Trigger Type: No Value"
  end

  return "Trigger Type: Unknown("..value..")"
end

-- Dissect: Trigger Type
binance_binancespot_fixapi_sbe_v1_2.trigger_type.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trigger_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = binance_binancespot_fixapi_sbe_v1_2.trigger_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trigger Type: No Value"
  end

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username Data

binance_binancespot_fixapi_sbe_v1_2.username_data = {}

-- Display: Username Data
binance_binancespot_fixapi_sbe_v1_2.username_data.display = function(value)
  return "Username Data: "..value
end

-- Dissect runtime sized field: Username Data
binance_binancespot_fixapi_sbe_v1_2.username_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.username_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.username_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Username Length

binance_binancespot_fixapi_sbe_v1_2.username_length = {}

-- Size: Username Length
binance_binancespot_fixapi_sbe_v1_2.username_length.size = 2

-- Parse: Username Length
binance_binancespot_fixapi_sbe_v1_2.username_length.parse = TvbRange.le_uint

-- Display: Username Length
binance_binancespot_fixapi_sbe_v1_2.username_length.display = function(value)
  return "Username Length: "..value
end

-- Dissect: Username Length
binance_binancespot_fixapi_sbe_v1_2.username_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.username_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.username_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.username_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.username_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Uuid Data

binance_binancespot_fixapi_sbe_v1_2.uuid_data = {}

-- Display: Uuid Data
binance_binancespot_fixapi_sbe_v1_2.uuid_data.display = function(value)
  return "Uuid Data: "..value
end

-- Dissect runtime sized field: Uuid Data
binance_binancespot_fixapi_sbe_v1_2.uuid_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = binance_binancespot_fixapi_sbe_v1_2.uuid_data.display(value, packet, parent, size)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.uuid_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Uuid Length

binance_binancespot_fixapi_sbe_v1_2.uuid_length = {}

-- Size: Uuid Length
binance_binancespot_fixapi_sbe_v1_2.uuid_length.size = 1

-- Parse: Uuid Length
binance_binancespot_fixapi_sbe_v1_2.uuid_length.parse = TvbRange.uint

-- Display: Uuid Length
binance_binancespot_fixapi_sbe_v1_2.uuid_length.display = function(value)
  return "Uuid Length: "..value
end

-- Dissect: Uuid Length
binance_binancespot_fixapi_sbe_v1_2.uuid_length.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.uuid_length.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.uuid_length.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.uuid_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.uuid_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of the schema

binance_binancespot_fixapi_sbe_v1_2.version = {}

-- Size: Version
binance_binancespot_fixapi_sbe_v1_2.version.size = 2

-- Parse: Version
binance_binancespot_fixapi_sbe_v1_2.version.parse = TvbRange.le_uint

-- Display: Version
binance_binancespot_fixapi_sbe_v1_2.version.display = function(value)
  if value == 2 then
    return "Version: 2"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
binance_binancespot_fixapi_sbe_v1_2.version.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.version.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.version.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Working Floor

binance_binancespot_fixapi_sbe_v1_2.working_floor = {}

-- Size: Working Floor
binance_binancespot_fixapi_sbe_v1_2.working_floor.size = 1

-- Parse: Working Floor
binance_binancespot_fixapi_sbe_v1_2.working_floor.parse = TvbRange.uint

-- Display: Working Floor
binance_binancespot_fixapi_sbe_v1_2.working_floor.display = function(value)
  if value == 1 then
    return "Working Floor: Exchange (1)"
  end
  if value == 2 then
    return "Working Floor: Broker (2)"
  end
  if value == 3 then
    return "Working Floor: Sor (3)"
  end
  if value == 254 then
    return "Working Floor: Non Representable (254)"
  end
  if value == 255 then
    return "Working Floor: No Value"
  end

  return "Working Floor: Unknown("..value..")"
end

-- Dissect: Working Floor
binance_binancespot_fixapi_sbe_v1_2.working_floor.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.working_floor.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.working_floor.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.working_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_floor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Working Indicator

binance_binancespot_fixapi_sbe_v1_2.working_indicator = {}

-- Size: Working Indicator
binance_binancespot_fixapi_sbe_v1_2.working_indicator.size = 1

-- Parse: Working Indicator
binance_binancespot_fixapi_sbe_v1_2.working_indicator.parse = TvbRange.uint

-- Display: Working Indicator
binance_binancespot_fixapi_sbe_v1_2.working_indicator.display = function(value)
  if value == 0 then
    return "Working Indicator: False (0)"
  end
  if value == 1 then
    return "Working Indicator: True (1)"
  end
  if value == 255 then
    return "Working Indicator: No Value"
  end

  return "Working Indicator: Unknown("..value..")"
end

-- Dissect: Working Indicator
binance_binancespot_fixapi_sbe_v1_2.working_indicator.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.working_indicator.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.working_indicator.parse(range)
  local display = binance_binancespot_fixapi_sbe_v1_2.working_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Working Time

binance_binancespot_fixapi_sbe_v1_2.working_time = {}

-- Size: Working Time
binance_binancespot_fixapi_sbe_v1_2.working_time.size = 8

-- Parse: Working Time
binance_binancespot_fixapi_sbe_v1_2.working_time.parse = TvbRange.le_int64

-- Dissect: Working Time
binance_binancespot_fixapi_sbe_v1_2.working_time.dissect = function(buffer, offset, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.working_time.size
  local range = buffer(offset, length)
  local value = binance_binancespot_fixapi_sbe_v1_2.working_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_time
  if binance_binancespot_fixapi_sbe_v1_2.timestamp_format == 3 then field = omi_binance_binancespot_fixapi_sbe_v1_2.fields.working_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Working Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Cash Order Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate = {}

-- Display: Cash Order Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.display = function(value)
  return "Cash Order Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Cash Order Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cash_order_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cash_order_qty, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Cash Order Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Cum Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.cum_qty_calculate = {}

-- Display: Cum Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cum_qty_calculate.display = function(value)
  return "Cum Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Cum Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cum_qty_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cum_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()
  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.cum_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.cum_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_qty, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Cum Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cum_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.cum_qty_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.cum_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Cum Quote Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty_calculate = {}

-- Display: Cum Quote Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty_calculate.display = function(value)
  return "Cum Quote Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Cum Quote Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_quote_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cum_quote_qty, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Cum Quote Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- End Price Range Calculate

binance_binancespot_fixapi_sbe_v1_2.end_price_range_calculate = {}

-- Display: End Price Range Calculate
binance_binancespot_fixapi_sbe_v1_2.end_price_range_calculate.display = function(value)
  return "End Price Range Calculate: " .. string.format("%.15g", value)
end

-- Composite: End Price Range Calculate
binance_binancespot_fixapi_sbe_v1_2.end_price_range_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.end_price_range.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.end_price_range.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.end_price_range_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.end_price_range_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.end_price_range.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.end_price_range, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: End Price Range Calculate
binance_binancespot_fixapi_sbe_v1_2.end_price_range_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.end_price_range_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.end_price_range.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Last Prevented Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty_calculate = {}

-- Display: Last Prevented Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty_calculate.display = function(value)
  return "Last Prevented Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Last Prevented Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_prevented_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_prevented_qty, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Last Prevented Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Last Px Calculate

binance_binancespot_fixapi_sbe_v1_2.last_px_calculate = {}

-- Display: Last Px Calculate
binance_binancespot_fixapi_sbe_v1_2.last_px_calculate.display = function(value)
  return "Last Px Calculate: " .. string.format("%.15g", value)
end

-- Composite: Last Px Calculate
binance_binancespot_fixapi_sbe_v1_2.last_px_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_px.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.last_px.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_px_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_px_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.last_px.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_px, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Last Px Calculate
binance_binancespot_fixapi_sbe_v1_2.last_px_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.last_px_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.last_px.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Last Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.last_qty_calculate = {}

-- Display: Last Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.last_qty_calculate.display = function(value)
  return "Last Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Last Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.last_qty_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.last_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()
  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.last_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.last_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.last_qty, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Last Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.last_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.last_qty_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.last_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Leaves Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.leaves_qty_calculate = {}

-- Display: Leaves Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.leaves_qty_calculate.display = function(value)
  return "Leaves Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Leaves Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.leaves_qty_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.leaves_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.leaves_qty.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.leaves_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.leaves_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.leaves_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.leaves_qty, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Leaves Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.leaves_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.leaves_qty_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.leaves_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Market Max Trade Vol Calculate

binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol_calculate = {}

-- Display: Market Max Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol_calculate.display = function(value)
  return "Market Max Trade Vol Calculate: " .. string.format("%.15g", value)
end

-- Composite: Market Max Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_max_trade_vol_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_max_trade_vol, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Market Max Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Market Min Qty Increment Calculate

binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment_calculate = {}

-- Display: Market Min Qty Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment_calculate.display = function(value)
  return "Market Min Qty Increment Calculate: " .. string.format("%.15g", value)
end

-- Composite: Market Min Qty Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_qty_increment_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_qty_increment, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Market Min Qty Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Market Min Trade Vol Calculate

binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol_calculate = {}

-- Display: Market Min Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol_calculate.display = function(value)
  return "Market Min Trade Vol Calculate: " .. string.format("%.15g", value)
end

-- Composite: Market Min Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_trade_vol_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_min_trade_vol, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Market Min Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Max Floor Calculate

binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate = {}

-- Display: Max Floor Calculate
binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.display = function(value)
  return "Max Floor Calculate: " .. string.format("%.15g", value)
end

-- Composite: Max Floor Calculate
binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.max_floor.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.max_floor.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_floor_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.max_floor.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_floor, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Max Floor Calculate
binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.max_floor.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Max Trade Vol Calculate

binance_binancespot_fixapi_sbe_v1_2.max_trade_vol_calculate = {}

-- Display: Max Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.max_trade_vol_calculate.display = function(value)
  return "Max Trade Vol Calculate: " .. string.format("%.15g", value)
end

-- Composite: Max Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.max_trade_vol_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.max_trade_vol_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_trade_vol_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.max_trade_vol, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Max Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.max_trade_vol_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.max_trade_vol_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- MD Entry Px Calculate

binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate = {}

-- Display: MD Entry Px Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.display = function(value)
  return "MD Entry Px Calculate: " .. string.format("%.15g", value)
end

-- Composite: MD Entry Px Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()
  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_px_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.md_entry_px.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_px, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: MD Entry Px Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.md_entry_px.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- MD Entry Size Calculate

binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate = {}

-- Display: MD Entry Size Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.display = function(value)
  return "MD Entry Size Calculate: " .. string.format("%.15g", value)
end

-- Composite: MD Entry Size Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_entry_size.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()
  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.md_entry_size.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: MD Entry Size Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.md_entry_size.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- MD Entry Size Optional Calculate

binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate = {}

-- Display: MD Entry Size Optional Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.display = function(value)
  return "MD Entry Size Optional Calculate: " .. string.format("%.15g", value)
end

-- Composite: MD Entry Size Optional Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size_optional_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_entry_size_optional, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: MD Entry Size Optional Calculate
binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Min Price Increment Calculate

binance_binancespot_fixapi_sbe_v1_2.min_price_increment_calculate = {}

-- Display: Min Price Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.min_price_increment_calculate.display = function(value)
  return "Min Price Increment Calculate: " .. string.format("%.15g", value)
end

-- Composite: Min Price Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.min_price_increment_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.min_price_increment.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.min_price_increment.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.min_price_increment_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_price_increment_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.min_price_increment.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_price_increment, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Min Price Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.min_price_increment_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.min_price_increment_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.min_price_increment.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Min Qty Increment Calculate

binance_binancespot_fixapi_sbe_v1_2.min_qty_increment_calculate = {}

-- Display: Min Qty Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.min_qty_increment_calculate.display = function(value)
  return "Min Qty Increment Calculate: " .. string.format("%.15g", value)
end

-- Composite: Min Qty Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.min_qty_increment_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.min_qty_increment_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_qty_increment_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_qty_increment, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Min Qty Increment Calculate
binance_binancespot_fixapi_sbe_v1_2.min_qty_increment_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.min_qty_increment_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Min Trade Vol Calculate

binance_binancespot_fixapi_sbe_v1_2.min_trade_vol_calculate = {}

-- Display: Min Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.min_trade_vol_calculate.display = function(value)
  return "Min Trade Vol Calculate: " .. string.format("%.15g", value)
end

-- Composite: Min Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.min_trade_vol_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.min_trade_vol_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_trade_vol_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.min_trade_vol, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Min Trade Vol Calculate
binance_binancespot_fixapi_sbe_v1_2.min_trade_vol_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.min_trade_vol_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Misc Fee Amt Calculate

binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt_calculate = {}

-- Display: Misc Fee Amt Calculate
binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt_calculate.display = function(value)
  return "Misc Fee Amt Calculate: " .. string.format("%.15g", value)
end

-- Composite: Misc Fee Amt Calculate
binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt_calculate.composite = function(buffer, offset, stored_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()
  local value = mantissa:tonumber() * (10 ^ stored_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_amt_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_amt, range, mantissa, mantissa_display)

  local stored_exponent_entry = tree.add(field_tree, "Exponent: " .. tostring(stored_exponent))
  tree.set_generated(stored_exponent_entry)

  return offset + length, value
end

-- Dissect: Misc Fee Amt Calculate
binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_exponent = binance_binancespot_fixapi_sbe_v1_2.exponent.current

    if stored_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt_calculate.composite(buffer, offset, stored_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Order Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate = {}

-- Display: Order Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate.display = function(value)
  return "Order Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Order Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()
  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.order_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Order Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.order_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Order Qty Optional Calculate

binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate = {}

-- Display: Order Qty Optional Calculate
binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.display = function(value)
  return "Order Qty Optional Calculate: " .. string.format("%.15g", value)
end

-- Composite: Order Qty Optional Calculate
binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty_optional_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_qty_optional, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Order Qty Optional Calculate
binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Pegged Price Calculate

binance_binancespot_fixapi_sbe_v1_2.pegged_price_calculate = {}

-- Display: Pegged Price Calculate
binance_binancespot_fixapi_sbe_v1_2.pegged_price_calculate.display = function(value)
  return "Pegged Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Pegged Price Calculate
binance_binancespot_fixapi_sbe_v1_2.pegged_price_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.pegged_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.pegged_price.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.pegged_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.pegged_price_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.pegged_price.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.pegged_price, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Pegged Price Calculate
binance_binancespot_fixapi_sbe_v1_2.pegged_price_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.pegged_price_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.pegged_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Prevented Execution Price Calculate

binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price_calculate = {}

-- Display: Prevented Execution Price Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price_calculate.display = function(value)
  return "Prevented Execution Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prevented Execution Price Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_price_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_price, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Prevented Execution Price Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Prevented Execution Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty_calculate = {}

-- Display: Prevented Execution Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty_calculate.display = function(value)
  return "Prevented Execution Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prevented Execution Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_execution_qty, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Prevented Execution Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Prevented Qty Calculate

binance_binancespot_fixapi_sbe_v1_2.prevented_qty_calculate = {}

-- Display: Prevented Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_qty_calculate.display = function(value)
  return "Prevented Qty Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prevented Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_qty_calculate.composite = function(buffer, offset, stored_qty_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.prevented_qty.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.prevented_qty.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_qty_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.prevented_qty_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_qty_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.prevented_qty.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.prevented_qty, range, mantissa, mantissa_display)

  local stored_qty_exponent_entry = tree.add(field_tree, "Qty Exponent: " .. tostring(stored_qty_exponent))
  tree.set_generated(stored_qty_exponent_entry)

  return offset + length, value
end

-- Dissect: Prevented Qty Calculate
binance_binancespot_fixapi_sbe_v1_2.prevented_qty_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current

    if stored_qty_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.prevented_qty_calculate.composite(buffer, offset, stored_qty_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.prevented_qty.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Price Calculate

binance_binancespot_fixapi_sbe_v1_2.price_calculate = {}

-- Display: Price Calculate
binance_binancespot_fixapi_sbe_v1_2.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
binance_binancespot_fixapi_sbe_v1_2.price_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.price.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.price_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.price.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.price, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
binance_binancespot_fixapi_sbe_v1_2.price_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.price_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Quote Notional Limit Calculate

binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate = {}

-- Display: Quote Notional Limit Calculate
binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.display = function(value)
  return "Quote Notional Limit Calculate: " .. string.format("%.15g", value)
end

-- Composite: Quote Notional Limit Calculate
binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.quote_notional_limit_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.quote_notional_limit, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Quote Notional Limit Calculate
binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Start Price Range Calculate

binance_binancespot_fixapi_sbe_v1_2.start_price_range_calculate = {}

-- Display: Start Price Range Calculate
binance_binancespot_fixapi_sbe_v1_2.start_price_range_calculate.display = function(value)
  return "Start Price Range Calculate: " .. string.format("%.15g", value)
end

-- Composite: Start Price Range Calculate
binance_binancespot_fixapi_sbe_v1_2.start_price_range_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.start_price_range.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.start_price_range.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.start_price_range_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.start_price_range_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.start_price_range.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.start_price_range, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Start Price Range Calculate
binance_binancespot_fixapi_sbe_v1_2.start_price_range_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.start_price_range_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.start_price_range.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Trigger Price Calculate

binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate = {}

-- Display: Trigger Price Calculate
binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.display = function(value)
  return "Trigger Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Trigger Price Calculate
binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.composite = function(buffer, offset, stored_price_exponent, packet, parent)
  local length = binance_binancespot_fixapi_sbe_v1_2.trigger_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    return binance_binancespot_fixapi_sbe_v1_2.trigger_price.dissect(buffer, offset, packet, parent)
  end

  local value = mantissa:tonumber() * (10 ^ stored_price_exponent)
  local display = binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price_calculate, range, value, display)
  local mantissa_display = binance_binancespot_fixapi_sbe_v1_2.trigger_price.display(mantissa)

  tree.add(field_tree, omi_binance_binancespot_fixapi_sbe_v1_2.fields.trigger_price, range, mantissa, mantissa_display)

  local stored_price_exponent_entry = tree.add(field_tree, "Price Exponent: " .. tostring(stored_price_exponent))
  tree.set_generated(stored_price_exponent_entry)

  return offset + length, value
end

-- Dissect: Trigger Price Calculate
binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.dissect = function(buffer, offset, packet, parent)
  if binance_binancespot_fixapi_sbe_v1_2.format_decimals then
    local stored_price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.current

    if stored_price_exponent ~= nil then
      return binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.composite(buffer, offset, stored_price_exponent, packet, parent)
    end
  end

  return binance_binancespot_fixapi_sbe_v1_2.trigger_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Binance BinanceSpot FixApi Sbe 1.2
-----------------------------------------------------------------------

-- ***********************************************************************
-- Headline: Headline data struct

binance_binancespot_fixapi_sbe_v1_2.headline = {}

-- Calculate size of: Headline
binance_binancespot_fixapi_sbe_v1_2.headline.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.headline_length.size

  local headline_length = buffer(offset + 0, 2):le_uint()

  if headline_length > 0 then
    -- Parse runtime size of: Headline Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Headline
binance_binancespot_fixapi_sbe_v1_2.headline.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Headline
binance_binancespot_fixapi_sbe_v1_2.headline.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Headline Length: uint16
  index, headline_length = binance_binancespot_fixapi_sbe_v1_2.headline_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Headline Data
  local headline_data = nil

  local headline_data_exists = headline_length > 0

  if headline_data_exists then

    -- Runtime Size Of: Headline Data
    index, headline_data = binance_binancespot_fixapi_sbe_v1_2.headline_data.dissect(buffer, index, packet, parent, headline_length)
  end

  -- Composite value
  local headline = headline_data

  return index, headline
end

-- Dissect: Headline
binance_binancespot_fixapi_sbe_v1_2.headline.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.headline, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.headline.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.headline.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.headline.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- News Message

binance_binancespot_fixapi_sbe_v1_2.news_message = {}

-- Calculate size of: News Message
binance_binancespot_fixapi_sbe_v1_2.news_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.headline.size(buffer, offset + index)

  return index
end

-- Display: News Message
binance_binancespot_fixapi_sbe_v1_2.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
binance_binancespot_fixapi_sbe_v1_2.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Headline: Struct of 2 fields
  index, headline = binance_binancespot_fixapi_sbe_v1_2.headline.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Message
binance_binancespot_fixapi_sbe_v1_2.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.news_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.news_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol: Symbol data struct

binance_binancespot_fixapi_sbe_v1_2.symbol = {}

-- Calculate size of: Symbol
binance_binancespot_fixapi_sbe_v1_2.symbol.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol_length.size

  local symbol_length = buffer(offset + 0, 1):uint()

  if symbol_length > 0 then
    -- Parse runtime size of: Symbol Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Symbol
binance_binancespot_fixapi_sbe_v1_2.symbol.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Symbol
binance_binancespot_fixapi_sbe_v1_2.symbol.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Length: uint8
  index, symbol_length = binance_binancespot_fixapi_sbe_v1_2.symbol_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Symbol Data
  local symbol_data = nil

  local symbol_data_exists = symbol_length > 0

  if symbol_data_exists then

    -- Runtime Size Of: Symbol Data
    index, symbol_data = binance_binancespot_fixapi_sbe_v1_2.symbol_data.dissect(buffer, index, packet, parent, symbol_length)
  end

  -- Composite value
  local symbol = symbol_data

  return index, symbol
end

-- Dissect: Symbol
binance_binancespot_fixapi_sbe_v1_2.symbol.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.symbol, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.symbol.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.symbol.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.symbol.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Depth Message M D Entries Asks Group: MDEntriesAsks

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group = {}

-- Size: Market Data Incremental Depth Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.size =
  binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.size

-- Display: Market Data Incremental Depth Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Depth Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.fields = function(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_asks_group_index)
  local index = offset

  -- Implicit Market Data Incremental Depth Message M D Entries Asks Group Index
  if market_data_incremental_depth_message_m_d_entries_asks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_asks_group_index, market_data_incremental_depth_message_m_d_entries_asks_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px: mantissa64
  index, md_entry_px = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: mantissa64
  index, md_entry_size_optional = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Depth Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.dissect = function(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_asks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_asks_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.fields(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_asks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.fields(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_asks_group_index)
  end
end

-- ***********************************************************************
-- Small Group Size 16 Encoding

binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding = {}

-- Size: Small Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.size =
  binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.size + 
  binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.size

-- Display: Small Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Small Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length uint 8: uint8
  index, block_length_uint_8 = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.dissect(buffer, index, packet, parent)

  -- Num In Group uint 16: uint16
  index, num_in_group_uint_16 = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Small Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.small_group_size_16_encoding, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Depth Message M D Entries Asks Groups: MDEntriesAsks Block

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups = {}

-- Calculate size of: Market Data Incremental Depth Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.size

  -- Calculate field size from count
  local market_data_incremental_depth_message_m_d_entries_asks_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + market_data_incremental_depth_message_m_d_entries_asks_group_count * 16

  return index
end

-- Display: Market Data Incremental Depth Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Depth Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 16 Encoding: Struct of 2 fields
  index, small_group_size_16_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 16
  local num_in_group_uint_16 = buffer(index - 2, 2):le_uint()

  -- Repeating: Market Data Incremental Depth Message M D Entries Asks Group
  for market_data_incremental_depth_message_m_d_entries_asks_group_index = 1, num_in_group_uint_16 do
    index, market_data_incremental_depth_message_m_d_entries_asks_group = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_group.dissect(buffer, index, packet, parent, market_data_incremental_depth_message_m_d_entries_asks_group_index)
  end

  return index
end

-- Dissect: Market Data Incremental Depth Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_asks_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Depth Message M D Entries Bids Group: MDEntriesBids

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group = {}

-- Size: Market Data Incremental Depth Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.size =
  binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.size

-- Display: Market Data Incremental Depth Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Depth Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.fields = function(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_bids_group_index)
  local index = offset

  -- Implicit Market Data Incremental Depth Message M D Entries Bids Group Index
  if market_data_incremental_depth_message_m_d_entries_bids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_bids_group_index, market_data_incremental_depth_message_m_d_entries_bids_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px: mantissa64
  index, md_entry_px = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: mantissa64
  index, md_entry_size_optional = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Depth Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.dissect = function(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_bids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_bids_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.fields(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_bids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.fields(buffer, offset, packet, parent, market_data_incremental_depth_message_m_d_entries_bids_group_index)
  end
end

-- ***********************************************************************
-- Market Data Incremental Depth Message M D Entries Bids Groups: MDEntriesBids Block

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups = {}

-- Calculate size of: Market Data Incremental Depth Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.size

  -- Calculate field size from count
  local market_data_incremental_depth_message_m_d_entries_bids_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + market_data_incremental_depth_message_m_d_entries_bids_group_count * 16

  return index
end

-- Display: Market Data Incremental Depth Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Depth Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 16 Encoding: Struct of 2 fields
  index, small_group_size_16_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 16
  local num_in_group_uint_16 = buffer(index - 2, 2):le_uint()

  -- Repeating: Market Data Incremental Depth Message M D Entries Bids Group
  for market_data_incremental_depth_message_m_d_entries_bids_group_index = 1, num_in_group_uint_16 do
    index, market_data_incremental_depth_message_m_d_entries_bids_group = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_group.dissect(buffer, index, packet, parent, market_data_incremental_depth_message_m_d_entries_bids_group_index)
  end

  return index
end

-- Dissect: Market Data Incremental Depth Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message_m_d_entries_bids_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Depth Message

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message = {}

-- Calculate size of: Market Data Incremental Depth Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Market Data Incremental Depth Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Depth Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- First Book Update Id: int64
  index, first_book_update_id = binance_binancespot_fixapi_sbe_v1_2.first_book_update_id.dissect(buffer, index, packet, parent)

  -- Last Book Update Id: int64
  index, last_book_update_id = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.dissect(buffer, index, packet, parent)

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Market Data Incremental Depth Message M D Entries Bids Groups: Struct of 2 fields
  index, market_data_incremental_depth_message_m_d_entries_bids_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_bids_groups.dissect(buffer, index, packet, parent)

  -- Market Data Incremental Depth Message M D Entries Asks Groups: Struct of 2 fields
  index, market_data_incremental_depth_message_m_d_entries_asks_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message_m_d_entries_asks_groups.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Depth Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_depth_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Book Ticker Message M D Entries Asks Group: MDEntriesAsks

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group = {}

-- Size: Market Data Incremental Book Ticker Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.size =
  binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.size

-- Display: Market Data Incremental Book Ticker Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Book Ticker Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.fields = function(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_asks_group_index)
  local index = offset

  -- Implicit Market Data Incremental Book Ticker Message M D Entries Asks Group Index
  if market_data_incremental_book_ticker_message_m_d_entries_asks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_asks_group_index, market_data_incremental_book_ticker_message_m_d_entries_asks_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px: mantissa64
  index, md_entry_px = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: mantissa64
  index, md_entry_size_optional = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Book Ticker Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.dissect = function(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_asks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_asks_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.fields(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_asks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.fields(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_asks_group_index)
  end
end

-- ***********************************************************************
-- Small Group Size 8 Encoding

binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding = {}

-- Size: Small Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size =
  binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.size + 
  binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.size

-- Display: Small Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Small Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length uint 8: uint8
  index, block_length_uint_8 = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_8.dissect(buffer, index, packet, parent)

  -- Num In Group uint 8: uint8
  index, num_in_group_uint_8 = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Small Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.small_group_size_8_encoding, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Book Ticker Message M D Entries Asks Groups: MDEntriesAsks Block

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups = {}

-- Calculate size of: Market Data Incremental Book Ticker Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size

  -- Calculate field size from count
  local market_data_incremental_book_ticker_message_m_d_entries_asks_group_count = buffer(offset + index - 1, 1):uint()
  index = index + market_data_incremental_book_ticker_message_m_d_entries_asks_group_count * 16

  return index
end

-- Display: Market Data Incremental Book Ticker Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Book Ticker Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 8 Encoding: Struct of 2 fields
  index, small_group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: Market Data Incremental Book Ticker Message M D Entries Asks Group
  for market_data_incremental_book_ticker_message_m_d_entries_asks_group_index = 1, num_in_group_uint_8 do
    index, market_data_incremental_book_ticker_message_m_d_entries_asks_group = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_group.dissect(buffer, index, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_asks_group_index)
  end

  return index
end

-- Dissect: Market Data Incremental Book Ticker Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_asks_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Book Ticker Message M D Entries Bids Group: MDEntriesBids

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group = {}

-- Size: Market Data Incremental Book Ticker Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.size =
  binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional.size

-- Display: Market Data Incremental Book Ticker Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Book Ticker Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.fields = function(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_bids_group_index)
  local index = offset

  -- Implicit Market Data Incremental Book Ticker Message M D Entries Bids Group Index
  if market_data_incremental_book_ticker_message_m_d_entries_bids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_bids_group_index, market_data_incremental_book_ticker_message_m_d_entries_bids_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px: mantissa64
  index, md_entry_px = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect(buffer, index, packet, parent)

  -- Md Entry Size Optional: mantissa64
  index, md_entry_size_optional = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_optional_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Book Ticker Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.dissect = function(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_bids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_bids_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.fields(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_bids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.fields(buffer, offset, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_bids_group_index)
  end
end

-- ***********************************************************************
-- Market Data Incremental Book Ticker Message M D Entries Bids Groups: MDEntriesBids Block

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups = {}

-- Calculate size of: Market Data Incremental Book Ticker Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size

  -- Calculate field size from count
  local market_data_incremental_book_ticker_message_m_d_entries_bids_group_count = buffer(offset + index - 1, 1):uint()
  index = index + market_data_incremental_book_ticker_message_m_d_entries_bids_group_count * 16

  return index
end

-- Display: Market Data Incremental Book Ticker Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Book Ticker Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 8 Encoding: Struct of 2 fields
  index, small_group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: Market Data Incremental Book Ticker Message M D Entries Bids Group
  for market_data_incremental_book_ticker_message_m_d_entries_bids_group_index = 1, num_in_group_uint_8 do
    index, market_data_incremental_book_ticker_message_m_d_entries_bids_group = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_group.dissect(buffer, index, packet, parent, market_data_incremental_book_ticker_message_m_d_entries_bids_group_index)
  end

  return index
end

-- Dissect: Market Data Incremental Book Ticker Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message_m_d_entries_bids_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Book Ticker Message

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message = {}

-- Calculate size of: Market Data Incremental Book Ticker Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Market Data Incremental Book Ticker Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Book Ticker Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Book Update Id: int64
  index, last_book_update_id = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id.dissect(buffer, index, packet, parent)

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Market Data Incremental Book Ticker Message M D Entries Bids Groups: Struct of 2 fields
  index, market_data_incremental_book_ticker_message_m_d_entries_bids_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_bids_groups.dissect(buffer, index, packet, parent)

  -- Market Data Incremental Book Ticker Message M D Entries Asks Groups: Struct of 2 fields
  index, market_data_incremental_book_ticker_message_m_d_entries_asks_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message_m_d_entries_asks_groups.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Book Ticker Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_book_ticker_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Trade Message M D Entries Group: MDEntries

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group = {}

-- Size: Market Data Incremental Trade Message M D Entries Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.size =
  binance_binancespot_fixapi_sbe_v1_2.trade_id.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_size.size + 
  binance_binancespot_fixapi_sbe_v1_2.aggressor_side.size

-- Display: Market Data Incremental Trade Message M D Entries Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Trade Message M D Entries Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.fields = function(buffer, offset, packet, parent, market_data_incremental_trade_message_m_d_entries_group_index)
  local index = offset

  -- Implicit Market Data Incremental Trade Message M D Entries Group Index
  if market_data_incremental_trade_message_m_d_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message_m_d_entries_group_index, market_data_incremental_trade_message_m_d_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Trade Id: tradeId
  index, trade_id = binance_binancespot_fixapi_sbe_v1_2.trade_id.dissect(buffer, index, packet, parent)

  -- Md Entry Px: mantissa64
  index, md_entry_px = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect(buffer, index, packet, parent)

  -- Md Entry Size: mantissa64
  index, md_entry_size = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.dissect(buffer, index, packet, parent)

  -- Aggressor Side: side
  index, aggressor_side = binance_binancespot_fixapi_sbe_v1_2.aggressor_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Trade Message M D Entries Group
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.dissect = function(buffer, offset, packet, parent, market_data_incremental_trade_message_m_d_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message_m_d_entries_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.fields(buffer, offset, packet, parent, market_data_incremental_trade_message_m_d_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.fields(buffer, offset, packet, parent, market_data_incremental_trade_message_m_d_entries_group_index)
  end
end

-- ***********************************************************************
-- Group Size 32 Encoding

binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding = {}

-- Size: Group Size 32 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.size =
  binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.size + 
  binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.size

-- Display: Group Size 32 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size 32 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length uint 16: uint16
  index, block_length_uint_16 = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.dissect(buffer, index, packet, parent)

  -- Num In Group uint 32: uint32
  index, num_in_group_uint_32 = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_32.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size 32 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.group_size_32_encoding, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Trade Message M D Entries Groups: MDEntries Block

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups = {}

-- Calculate size of: Market Data Incremental Trade Message M D Entries Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.size

  -- Calculate field size from count
  local market_data_incremental_trade_message_m_d_entries_group_count = buffer(offset + index - 4, 4):le_uint()
  index = index + market_data_incremental_trade_message_m_d_entries_group_count * 25

  return index
end

-- Display: Market Data Incremental Trade Message M D Entries Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Trade Message M D Entries Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 32 Encoding: Struct of 2 fields
  index, group_size_32_encoding = binance_binancespot_fixapi_sbe_v1_2.group_size_32_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 32
  local num_in_group_uint_32 = buffer(index - 4, 4):le_uint()

  -- Repeating: Market Data Incremental Trade Message M D Entries Group
  for market_data_incremental_trade_message_m_d_entries_group_index = 1, num_in_group_uint_32 do
    index, market_data_incremental_trade_message_m_d_entries_group = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_group.dissect(buffer, index, packet, parent, market_data_incremental_trade_message_m_d_entries_group_index)
  end

  return index
end

-- Dissect: Market Data Incremental Trade Message M D Entries Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message_m_d_entries_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Incremental Trade Message

binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message = {}

-- Calculate size of: Market Data Incremental Trade Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.transact_time.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Market Data Incremental Trade Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Incremental Trade Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: utcTimestampUs
  index, transact_time = binance_binancespot_fixapi_sbe_v1_2.transact_time.dissect(buffer, index, packet, parent)

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Market Data Incremental Trade Message M D Entries Groups: Struct of 2 fields
  index, market_data_incremental_trade_message_m_d_entries_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message_m_d_entries_groups.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Incremental Trade Message
binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_incremental_trade_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Message M D Entries Asks Group: MDEntriesAsks

binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group = {}

-- Size: Market Data Snapshot Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.size =
  binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_size.size

-- Display: Market Data Snapshot Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.fields = function(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_asks_group_index)
  local index = offset

  -- Implicit Market Data Snapshot Message M D Entries Asks Group Index
  if market_data_snapshot_message_m_d_entries_asks_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_asks_group_index, market_data_snapshot_message_m_d_entries_asks_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px: mantissa64
  index, md_entry_px = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect(buffer, index, packet, parent)

  -- Md Entry Size: mantissa64
  index, md_entry_size = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Snapshot Message M D Entries Asks Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.dissect = function(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_asks_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_asks_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.fields(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_asks_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.fields(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_asks_group_index)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Message M D Entries Asks Groups: MDEntriesAsks Block

binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups = {}

-- Calculate size of: Market Data Snapshot Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.size

  -- Calculate field size from count
  local market_data_snapshot_message_m_d_entries_asks_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + market_data_snapshot_message_m_d_entries_asks_group_count * 16

  return index
end

-- Display: Market Data Snapshot Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 16 Encoding: Struct of 2 fields
  index, small_group_size_16_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 16
  local num_in_group_uint_16 = buffer(index - 2, 2):le_uint()

  -- Repeating: Market Data Snapshot Message M D Entries Asks Group
  for market_data_snapshot_message_m_d_entries_asks_group_index = 1, num_in_group_uint_16 do
    index, market_data_snapshot_message_m_d_entries_asks_group = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_group.dissect(buffer, index, packet, parent, market_data_snapshot_message_m_d_entries_asks_group_index)
  end

  return index
end

-- Dissect: Market Data Snapshot Message M D Entries Asks Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_asks_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Message M D Entries Bids Group: MDEntriesBids

binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group = {}

-- Size: Market Data Snapshot Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.size =
  binance_binancespot_fixapi_sbe_v1_2.md_entry_px.size + 
  binance_binancespot_fixapi_sbe_v1_2.md_entry_size.size

-- Display: Market Data Snapshot Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.fields = function(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_bids_group_index)
  local index = offset

  -- Implicit Market Data Snapshot Message M D Entries Bids Group Index
  if market_data_snapshot_message_m_d_entries_bids_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_bids_group_index, market_data_snapshot_message_m_d_entries_bids_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Px: mantissa64
  index, md_entry_px = binance_binancespot_fixapi_sbe_v1_2.md_entry_px_calculate.dissect(buffer, index, packet, parent)

  -- Md Entry Size: mantissa64
  index, md_entry_size = binance_binancespot_fixapi_sbe_v1_2.md_entry_size_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Snapshot Message M D Entries Bids Group
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.dissect = function(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_bids_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_bids_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.fields(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_bids_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.fields(buffer, offset, packet, parent, market_data_snapshot_message_m_d_entries_bids_group_index)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Message M D Entries Bids Groups: MDEntriesBids Block

binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups = {}

-- Calculate size of: Market Data Snapshot Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.size

  -- Calculate field size from count
  local market_data_snapshot_message_m_d_entries_bids_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + market_data_snapshot_message_m_d_entries_bids_group_count * 16

  return index
end

-- Display: Market Data Snapshot Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 16 Encoding: Struct of 2 fields
  index, small_group_size_16_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 16
  local num_in_group_uint_16 = buffer(index - 2, 2):le_uint()

  -- Repeating: Market Data Snapshot Message M D Entries Bids Group
  for market_data_snapshot_message_m_d_entries_bids_group_index = 1, num_in_group_uint_16 do
    index, market_data_snapshot_message_m_d_entries_bids_group = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_group.dissect(buffer, index, packet, parent, market_data_snapshot_message_m_d_entries_bids_group_index)
  end

  return index
end

-- Dissect: Market Data Snapshot Message M D Entries Bids Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message_m_d_entries_bids_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Snapshot Message

binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message = {}

-- Calculate size of: Market Data Snapshot Message
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Market Data Snapshot Message
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Snapshot Message
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Book Update Id Optional: int64
  index, last_book_update_id_optional = binance_binancespot_fixapi_sbe_v1_2.last_book_update_id_optional.dissect(buffer, index, packet, parent)

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Market Data Snapshot Message M D Entries Bids Groups: Struct of 2 fields
  index, market_data_snapshot_message_m_d_entries_bids_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_bids_groups.dissect(buffer, index, packet, parent)

  -- Market Data Snapshot Message M D Entries Asks Groups: Struct of 2 fields
  index, market_data_snapshot_message_m_d_entries_asks_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message_m_d_entries_asks_groups.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Snapshot Message
binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_snapshot_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Text: Text data struct

binance_binancespot_fixapi_sbe_v1_2.text = {}

-- Calculate size of: Text
binance_binancespot_fixapi_sbe_v1_2.text.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.text_length.size

  local text_length = buffer(offset + 0, 2):le_uint()

  if text_length > 0 then
    -- Parse runtime size of: Text Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Text
binance_binancespot_fixapi_sbe_v1_2.text.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Text
binance_binancespot_fixapi_sbe_v1_2.text.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text Length: uint16
  index, text_length = binance_binancespot_fixapi_sbe_v1_2.text_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Text Data
  local text_data = nil

  local text_data_exists = text_length > 0

  if text_data_exists then

    -- Runtime Size Of: Text Data
    index, text_data = binance_binancespot_fixapi_sbe_v1_2.text_data.dissect(buffer, index, packet, parent, text_length)
  end

  -- Composite value
  local text = text_data

  return index, text
end

-- Dissect: Text
binance_binancespot_fixapi_sbe_v1_2.text.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.text, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.text.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.text.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.text.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Req Id: MDReqID data struct

binance_binancespot_fixapi_sbe_v1_2.md_req_id = {}

-- Calculate size of: Md Req Id
binance_binancespot_fixapi_sbe_v1_2.md_req_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.size

  local md_req_id_length = buffer(offset + 0, 1):uint()

  if md_req_id_length > 0 then
    -- Parse runtime size of: Md Req Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Md Req Id
binance_binancespot_fixapi_sbe_v1_2.md_req_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Md Req Id
binance_binancespot_fixapi_sbe_v1_2.md_req_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Id Length: uint8
  index, md_req_id_length = binance_binancespot_fixapi_sbe_v1_2.md_req_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Md Req Id Data
  local md_req_id_data = nil

  local md_req_id_data_exists = md_req_id_length > 0

  if md_req_id_data_exists then

    -- Runtime Size Of: Md Req Id Data
    index, md_req_id_data = binance_binancespot_fixapi_sbe_v1_2.md_req_id_data.dissect(buffer, index, packet, parent, md_req_id_length)
  end

  -- Composite value
  local md_req_id = md_req_id_data

  return index, md_req_id
end

-- Dissect: Md Req Id
binance_binancespot_fixapi_sbe_v1_2.md_req_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.md_req_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.md_req_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.md_req_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.md_req_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Reject Message

binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message = {}

-- Calculate size of: Market Data Request Reject Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.md_req_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.text.size(buffer, offset + index)

  return index
end

-- Display: Market Data Request Reject Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Reject Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Req Rej Reason: mdReqRejReason
  index, md_req_rej_reason = binance_binancespot_fixapi_sbe_v1_2.md_req_rej_reason.dissect(buffer, index, packet, parent)

  -- Error Code Optional: int32
  index, error_code_optional = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.dissect(buffer, index, packet, parent)

  -- Md Req Id: Struct of 2 fields
  index, md_req_id = binance_binancespot_fixapi_sbe_v1_2.md_req_id.dissect(buffer, index, packet, parent)

  -- Text: Struct of 2 fields
  index, text = binance_binancespot_fixapi_sbe_v1_2.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Reject Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_reject_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Message M D Entry Types Group: MDEntryTypes

binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group = {}

-- Size: Market Data Request Message M D Entry Types Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.size =
  binance_binancespot_fixapi_sbe_v1_2.md_entry_type.size

-- Display: Market Data Request Message M D Entry Types Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message M D Entry Types Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.fields = function(buffer, offset, packet, parent, market_data_request_message_m_d_entry_types_group_index)
  local index = offset

  -- Implicit Market Data Request Message M D Entry Types Group Index
  if market_data_request_message_m_d_entry_types_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_m_d_entry_types_group_index, market_data_request_message_m_d_entry_types_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: mdEntryType
  index, md_entry_type = binance_binancespot_fixapi_sbe_v1_2.md_entry_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Message M D Entry Types Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.dissect = function(buffer, offset, packet, parent, market_data_request_message_m_d_entry_types_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_m_d_entry_types_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.fields(buffer, offset, packet, parent, market_data_request_message_m_d_entry_types_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.fields(buffer, offset, packet, parent, market_data_request_message_m_d_entry_types_group_index)
  end
end

-- ***********************************************************************
-- Market Data Request Message M D Entry Types Groups: MDEntryTypes Block

binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups = {}

-- Calculate size of: Market Data Request Message M D Entry Types Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size

  -- Calculate field size from count
  local market_data_request_message_m_d_entry_types_group_count = buffer(offset + index - 1, 1):uint()
  index = index + market_data_request_message_m_d_entry_types_group_count * 1

  return index
end

-- Display: Market Data Request Message M D Entry Types Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message M D Entry Types Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 8 Encoding: Struct of 2 fields
  index, small_group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: Market Data Request Message M D Entry Types Group
  for market_data_request_message_m_d_entry_types_group_index = 1, num_in_group_uint_8 do
    index, market_data_request_message_m_d_entry_types_group = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_group.dissect(buffer, index, packet, parent, market_data_request_message_m_d_entry_types_group_index)
  end

  return index
end

-- Dissect: Market Data Request Message M D Entry Types Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_m_d_entry_types_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Message Related Sym Group: RelatedSym

binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group = {}

-- Calculate size of: Market Data Request Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Market Data Request Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.fields = function(buffer, offset, packet, parent, market_data_request_message_related_sym_group_index)
  local index = offset

  -- Implicit Market Data Request Message Related Sym Group Index
  if market_data_request_message_related_sym_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_related_sym_group_index, market_data_request_message_related_sym_group_index)
    tree.set_generated(iteration)
  end

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.dissect = function(buffer, offset, packet, parent, market_data_request_message_related_sym_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_related_sym_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.fields(buffer, offset, packet, parent, market_data_request_message_related_sym_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.fields(buffer, offset, packet, parent, market_data_request_message_related_sym_group_index)
  end
end

-- ***********************************************************************
-- Group Size 16 Encoding

binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding = {}

-- Size: Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.size =
  binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.size + 
  binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.size

-- Display: Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length uint 16: uint16
  index, block_length_uint_16 = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.dissect(buffer, index, packet, parent)

  -- Num In Group uint 16: uint16
  index, num_in_group_uint_16 = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_16.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size 16 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.group_size_16_encoding, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Message Related Sym Groups: RelatedSym Block

binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups = {}

-- Calculate size of: Market Data Request Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.size

  -- Calculate field size from count
  local market_data_request_message_related_sym_group_count = buffer(offset + index - 2, 2):le_uint()
  for i = 1, market_data_request_message_related_sym_group_count do
    index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Market Data Request Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 16
  local num_in_group_uint_16 = buffer(index - 2, 2):le_uint()

  -- Repeating: Market Data Request Message Related Sym Group
  for market_data_request_message_related_sym_group_index = 1, num_in_group_uint_16 do
    index, market_data_request_message_related_sym_group = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_group.dissect(buffer, index, packet, parent, market_data_request_message_related_sym_group_index)
  end

  return index
end

-- Dissect: Market Data Request Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message_related_sym_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Data Request Message

binance_binancespot_fixapi_sbe_v1_2.market_data_request_message = {}

-- Calculate size of: Market Data Request Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.subscription_request_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_depth.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.aggregated_book.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.md_req_id.size(buffer, offset + index)

  return index
end

-- Display: Market Data Request Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Request Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subscription Request Type: subscriptionRequestType
  index, subscription_request_type = binance_binancespot_fixapi_sbe_v1_2.subscription_request_type.dissect(buffer, index, packet, parent)

  -- Market Depth: uint16
  index, market_depth = binance_binancespot_fixapi_sbe_v1_2.market_depth.dissect(buffer, index, packet, parent)

  -- Aggregated Book: boolEnum
  index, aggregated_book = binance_binancespot_fixapi_sbe_v1_2.aggregated_book.dissect(buffer, index, packet, parent)

  -- Market Data Request Message Related Sym Groups: Struct of 2 fields
  index, market_data_request_message_related_sym_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_related_sym_groups.dissect(buffer, index, packet, parent)

  -- Market Data Request Message M D Entry Types Groups: Struct of 2 fields
  index, market_data_request_message_m_d_entry_types_groups = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message_m_d_entry_types_groups.dissect(buffer, index, packet, parent)

  -- Md Req Id: Struct of 2 fields
  index, md_req_id = binance_binancespot_fixapi_sbe_v1_2.md_req_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Request Message
binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.market_data_request_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Req Id: InstrumentReqID data struct

binance_binancespot_fixapi_sbe_v1_2.instrument_req_id = {}

-- Calculate size of: Instrument Req Id
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.size

  local instrument_req_id_length = buffer(offset + 0, 1):uint()

  if instrument_req_id_length > 0 then
    -- Parse runtime size of: Instrument Req Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Instrument Req Id
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Instrument Req Id
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Req Id Length: uint8
  index, instrument_req_id_length = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Instrument Req Id Data
  local instrument_req_id_data = nil

  local instrument_req_id_data_exists = instrument_req_id_length > 0

  if instrument_req_id_data_exists then

    -- Runtime Size Of: Instrument Req Id Data
    index, instrument_req_id_data = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id_data.dissect(buffer, index, packet, parent, instrument_req_id_length)
  end

  -- Composite value
  local instrument_req_id = instrument_req_id_data

  return index, instrument_req_id
end

-- Dissect: Instrument Req Id
binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_req_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Currency: Currency data struct

binance_binancespot_fixapi_sbe_v1_2.currency = {}

-- Calculate size of: Currency
binance_binancespot_fixapi_sbe_v1_2.currency.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.currency_length.size

  local currency_length = buffer(offset + 0, 1):uint()

  if currency_length > 0 then
    -- Parse runtime size of: Currency Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Currency
binance_binancespot_fixapi_sbe_v1_2.currency.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Currency
binance_binancespot_fixapi_sbe_v1_2.currency.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Currency Length: uint8
  index, currency_length = binance_binancespot_fixapi_sbe_v1_2.currency_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Currency Data
  local currency_data = nil

  local currency_data_exists = currency_length > 0

  if currency_data_exists then

    -- Runtime Size Of: Currency Data
    index, currency_data = binance_binancespot_fixapi_sbe_v1_2.currency_data.dissect(buffer, index, packet, parent, currency_length)
  end

  -- Composite value
  local currency = currency_data

  return index, currency
end

-- Dissect: Currency
binance_binancespot_fixapi_sbe_v1_2.currency.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.currency, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.currency.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.currency.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.currency.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument List Message Related Sym Group: RelatedSym

binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group = {}

-- Calculate size of: Instrument List Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.min_trade_vol.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.max_trade_vol.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.min_qty_increment.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.start_price_range.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.end_price_range.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.min_price_increment.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.currency.size(buffer, offset + index)

  return index
end

-- Display: Instrument List Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument List Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.fields = function(buffer, offset, packet, parent, instrument_list_message_related_sym_group_index)
  local index = offset

  -- Implicit Instrument List Message Related Sym Group Index
  if instrument_list_message_related_sym_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message_related_sym_group_index, instrument_list_message_related_sym_group_index)
    tree.set_generated(iteration)
  end

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Min Trade Vol: mantissa64
  index, min_trade_vol = binance_binancespot_fixapi_sbe_v1_2.min_trade_vol_calculate.dissect(buffer, index, packet, parent)

  -- Max Trade Vol: mantissa64
  index, max_trade_vol = binance_binancespot_fixapi_sbe_v1_2.max_trade_vol_calculate.dissect(buffer, index, packet, parent)

  -- Min Qty Increment: mantissa64
  index, min_qty_increment = binance_binancespot_fixapi_sbe_v1_2.min_qty_increment_calculate.dissect(buffer, index, packet, parent)

  -- Market Min Trade Vol: mantissa64
  index, market_min_trade_vol = binance_binancespot_fixapi_sbe_v1_2.market_min_trade_vol_calculate.dissect(buffer, index, packet, parent)

  -- Market Max Trade Vol: mantissa64
  index, market_max_trade_vol = binance_binancespot_fixapi_sbe_v1_2.market_max_trade_vol_calculate.dissect(buffer, index, packet, parent)

  -- Market Min Qty Increment: mantissa64
  index, market_min_qty_increment = binance_binancespot_fixapi_sbe_v1_2.market_min_qty_increment_calculate.dissect(buffer, index, packet, parent)

  -- Start Price Range: mantissa64
  index, start_price_range = binance_binancespot_fixapi_sbe_v1_2.start_price_range_calculate.dissect(buffer, index, packet, parent)

  -- End Price Range: mantissa64
  index, end_price_range = binance_binancespot_fixapi_sbe_v1_2.end_price_range_calculate.dissect(buffer, index, packet, parent)

  -- Min Price Increment: mantissa64
  index, min_price_increment = binance_binancespot_fixapi_sbe_v1_2.min_price_increment_calculate.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Currency: Struct of 2 fields
  index, currency = binance_binancespot_fixapi_sbe_v1_2.currency.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument List Message Related Sym Group
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.dissect = function(buffer, offset, packet, parent, instrument_list_message_related_sym_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message_related_sym_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.fields(buffer, offset, packet, parent, instrument_list_message_related_sym_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.fields(buffer, offset, packet, parent, instrument_list_message_related_sym_group_index)
  end
end

-- ***********************************************************************
-- Instrument List Message Related Sym Groups: RelatedSym Block

binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups = {}

-- Calculate size of: Instrument List Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.size

  -- Calculate field size from count
  local instrument_list_message_related_sym_group_count = buffer(offset + index - 2, 2):le_uint()
  for i = 1, instrument_list_message_related_sym_group_count do
    index = index + binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Instrument List Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument List Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 16 Encoding: Struct of 2 fields
  index, group_size_16_encoding = binance_binancespot_fixapi_sbe_v1_2.group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 16
  local num_in_group_uint_16 = buffer(index - 2, 2):le_uint()

  -- Repeating: Instrument List Message Related Sym Group
  for instrument_list_message_related_sym_group_index = 1, num_in_group_uint_16 do
    index, instrument_list_message_related_sym_group = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_group.dissect(buffer, index, packet, parent, instrument_list_message_related_sym_group_index)
  end

  return index
end

-- Dissect: Instrument List Message Related Sym Groups
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message_related_sym_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument List Message

binance_binancespot_fixapi_sbe_v1_2.instrument_list_message = {}

-- Calculate size of: Instrument List Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.size(buffer, offset + index)

  return index
end

-- Display: Instrument List Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument List Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument List Message Related Sym Groups: Struct of 2 fields
  index, instrument_list_message_related_sym_groups = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message_related_sym_groups.dissect(buffer, index, packet, parent)

  -- Instrument Req Id: Struct of 2 fields
  index, instrument_req_id = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument List Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument List Request Message

binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message = {}

-- Calculate size of: Instrument List Request Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Instrument List Request Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument List Request Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument List Request Type: instrumentListRequestType
  index, instrument_list_request_type = binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_type.dissect(buffer, index, packet, parent)

  -- Instrument Req Id: Struct of 2 fields
  index, instrument_req_id = binance_binancespot_fixapi_sbe_v1_2.instrument_req_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument List Request Message
binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.instrument_list_request_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Req Id: ReqID data struct

binance_binancespot_fixapi_sbe_v1_2.req_id = {}

-- Calculate size of: Req Id
binance_binancespot_fixapi_sbe_v1_2.req_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.req_id_length.size

  local req_id_length = buffer(offset + 0, 1):uint()

  if req_id_length > 0 then
    -- Parse runtime size of: Req Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Req Id
binance_binancespot_fixapi_sbe_v1_2.req_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Req Id
binance_binancespot_fixapi_sbe_v1_2.req_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Req Id Length: uint8
  index, req_id_length = binance_binancespot_fixapi_sbe_v1_2.req_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Req Id Data
  local req_id_data = nil

  local req_id_data_exists = req_id_length > 0

  if req_id_data_exists then

    -- Runtime Size Of: Req Id Data
    index, req_id_data = binance_binancespot_fixapi_sbe_v1_2.req_id_data.dissect(buffer, index, packet, parent, req_id_length)
  end

  -- Composite value
  local req_id = req_id_data

  return index, req_id
end

-- Dissect: Req Id
binance_binancespot_fixapi_sbe_v1_2.req_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.req_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.req_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.req_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.req_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Limit Response Message Limit Indicators Group: LimitIndicators

binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group = {}

-- Size: Limit Response Message Limit Indicators Group
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.size =
  binance_binancespot_fixapi_sbe_v1_2.limit_type.size + 
  binance_binancespot_fixapi_sbe_v1_2.limit_count.size + 
  binance_binancespot_fixapi_sbe_v1_2.limit_max.size + 
  binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.size + 
  binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution.size

-- Display: Limit Response Message Limit Indicators Group
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Response Message Limit Indicators Group
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.fields = function(buffer, offset, packet, parent, limit_response_message_limit_indicators_group_index)
  local index = offset

  -- Implicit Limit Response Message Limit Indicators Group Index
  if limit_response_message_limit_indicators_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message_limit_indicators_group_index, limit_response_message_limit_indicators_group_index)
    tree.set_generated(iteration)
  end

  -- Limit Type: limitType
  index, limit_type = binance_binancespot_fixapi_sbe_v1_2.limit_type.dissect(buffer, index, packet, parent)

  -- Limit Count: uint64
  index, limit_count = binance_binancespot_fixapi_sbe_v1_2.limit_count.dissect(buffer, index, packet, parent)

  -- Limit Max: uint64
  index, limit_max = binance_binancespot_fixapi_sbe_v1_2.limit_max.dissect(buffer, index, packet, parent)

  -- Limit Reset Interval: uint32
  index, limit_reset_interval = binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval.dissect(buffer, index, packet, parent)

  -- Limit Reset Interval Resolution: limitResetIntervalResolution
  index, limit_reset_interval_resolution = binance_binancespot_fixapi_sbe_v1_2.limit_reset_interval_resolution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Limit Response Message Limit Indicators Group
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.dissect = function(buffer, offset, packet, parent, limit_response_message_limit_indicators_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message_limit_indicators_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.fields(buffer, offset, packet, parent, limit_response_message_limit_indicators_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.fields(buffer, offset, packet, parent, limit_response_message_limit_indicators_group_index)
  end
end

-- ***********************************************************************
-- Limit Response Message Limit Indicators Groups: LimitIndicators Block

binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups = {}

-- Calculate size of: Limit Response Message Limit Indicators Groups
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size

  -- Calculate field size from count
  local limit_response_message_limit_indicators_group_count = buffer(offset + index - 1, 1):uint()
  index = index + limit_response_message_limit_indicators_group_count * 22

  return index
end

-- Display: Limit Response Message Limit Indicators Groups
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Response Message Limit Indicators Groups
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 8 Encoding: Struct of 2 fields
  index, small_group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: Limit Response Message Limit Indicators Group
  for limit_response_message_limit_indicators_group_index = 1, num_in_group_uint_8 do
    index, limit_response_message_limit_indicators_group = binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_group.dissect(buffer, index, packet, parent, limit_response_message_limit_indicators_group_index)
  end

  return index
end

-- Dissect: Limit Response Message Limit Indicators Groups
binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message_limit_indicators_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Limit Response Message

binance_binancespot_fixapi_sbe_v1_2.limit_response_message = {}

-- Calculate size of: Limit Response Message
binance_binancespot_fixapi_sbe_v1_2.limit_response_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.req_id.size(buffer, offset + index)

  return index
end

-- Display: Limit Response Message
binance_binancespot_fixapi_sbe_v1_2.limit_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Response Message
binance_binancespot_fixapi_sbe_v1_2.limit_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Limit Response Message Limit Indicators Groups: Struct of 2 fields
  index, limit_response_message_limit_indicators_groups = binance_binancespot_fixapi_sbe_v1_2.limit_response_message_limit_indicators_groups.dissect(buffer, index, packet, parent)

  -- Req Id: Struct of 2 fields
  index, req_id = binance_binancespot_fixapi_sbe_v1_2.req_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Limit Response Message
binance_binancespot_fixapi_sbe_v1_2.limit_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_response_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.limit_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.limit_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.limit_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Limit Query Message

binance_binancespot_fixapi_sbe_v1_2.limit_query_message = {}

-- Calculate size of: Limit Query Message
binance_binancespot_fixapi_sbe_v1_2.limit_query_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.req_id.size(buffer, offset + index)

  return index
end

-- Display: Limit Query Message
binance_binancespot_fixapi_sbe_v1_2.limit_query_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Query Message
binance_binancespot_fixapi_sbe_v1_2.limit_query_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Req Id: Struct of 2 fields
  index, req_id = binance_binancespot_fixapi_sbe_v1_2.req_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Limit Query Message
binance_binancespot_fixapi_sbe_v1_2.limit_query_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.limit_query_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.limit_query_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.limit_query_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.limit_query_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Text: ErrorText data struct

binance_binancespot_fixapi_sbe_v1_2.error_text = {}

-- Calculate size of: Error Text
binance_binancespot_fixapi_sbe_v1_2.error_text.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_text_length.size

  local error_text_length = buffer(offset + 0, 2):le_uint()

  if error_text_length > 0 then
    -- Parse runtime size of: Error Text Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Error Text
binance_binancespot_fixapi_sbe_v1_2.error_text.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Error Text
binance_binancespot_fixapi_sbe_v1_2.error_text.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Error Text Length: uint16
  index, error_text_length = binance_binancespot_fixapi_sbe_v1_2.error_text_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Error Text Data
  local error_text_data = nil

  local error_text_data_exists = error_text_length > 0

  if error_text_data_exists then

    -- Runtime Size Of: Error Text Data
    index, error_text_data = binance_binancespot_fixapi_sbe_v1_2.error_text_data.dissect(buffer, index, packet, parent, error_text_length)
  end

  -- Composite value
  local error_text = error_text_data

  return index, error_text
end

-- Dissect: Error Text
binance_binancespot_fixapi_sbe_v1_2.error_text.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.error_text, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.error_text.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.error_text.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.error_text.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Orig Cl Ord Id: OrigClOrdID data struct

binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id = {}

-- Calculate size of: Orig Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.size

  local orig_cl_ord_id_length = buffer(offset + 0, 1):uint()

  if orig_cl_ord_id_length > 0 then
    -- Parse runtime size of: Orig Cl Ord Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Orig Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Orig Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig Cl Ord Id Length: uint8
  index, orig_cl_ord_id_length = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Orig Cl Ord Id Data
  local orig_cl_ord_id_data = nil

  local orig_cl_ord_id_data_exists = orig_cl_ord_id_length > 0

  if orig_cl_ord_id_data_exists then

    -- Runtime Size Of: Orig Cl Ord Id Data
    index, orig_cl_ord_id_data = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id_data.dissect(buffer, index, packet, parent, orig_cl_ord_id_length)
  end

  -- Composite value
  local orig_cl_ord_id = orig_cl_ord_id_data

  return index, orig_cl_ord_id
end

-- Dissect: Orig Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_ord_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cl Ord Id: ClOrdID data struct

binance_binancespot_fixapi_sbe_v1_2.cl_ord_id = {}

-- Calculate size of: Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.size

  local cl_ord_id_length = buffer(offset + 0, 1):uint()

  if cl_ord_id_length > 0 then
    -- Parse runtime size of: Cl Ord Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id Length: uint8
  index, cl_ord_id_length = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Cl Ord Id Data
  local cl_ord_id_data = nil

  local cl_ord_id_data_exists = cl_ord_id_length > 0

  if cl_ord_id_data_exists then

    -- Runtime Size Of: Cl Ord Id Data
    index, cl_ord_id_data = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id_data.dissect(buffer, index, packet, parent, cl_ord_id_length)
  end

  -- Composite value
  local cl_ord_id = cl_ord_id_data

  return index, cl_ord_id
end

-- Dissect: Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_ord_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Amend Reject Message

binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message = {}

-- Calculate size of: Order Amend Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_text.size(buffer, offset + index)

  return index
end

-- Display: Order Amend Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Amend Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Order Qty: mantissa64
  index, order_qty = binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate.dissect(buffer, index, packet, parent)

  -- Error Code: int32
  index, error_code = binance_binancespot_fixapi_sbe_v1_2.error_code.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Struct of 2 fields
  index, orig_cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Error Text: Struct of 2 fields
  index, error_text = binance_binancespot_fixapi_sbe_v1_2.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Amend Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_amend_reject_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Amend Keep Priority Request Message

binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message = {}

-- Calculate size of: Order Amend Keep Priority Request Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Order Amend Keep Priority Request Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Amend Keep Priority Request Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Order Qty: mantissa64
  index, order_qty = binance_binancespot_fixapi_sbe_v1_2.order_qty_calculate.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Struct of 2 fields
  index, orig_cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Amend Keep Priority Request Message
binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_amend_keep_priority_request_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Mass Cancel Report Message

binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message = {}

-- Calculate size of: Order Mass Cancel Report Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_text.size(buffer, offset + index)

  return index
end

-- Display: Order Mass Cancel Report Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Report Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Request Type: massCancelRequestType
  index, mass_cancel_request_type = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.dissect(buffer, index, packet, parent)

  -- Mass Cancel Response: massCancelResponse
  index, mass_cancel_response = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_response.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: massCancelRejectReason
  index, mass_cancel_reject_reason = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Total Affected Orders: int64
  index, total_affected_orders = binance_binancespot_fixapi_sbe_v1_2.total_affected_orders.dissect(buffer, index, packet, parent)

  -- Error Code Optional: int32
  index, error_code_optional = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Error Text: Struct of 2 fields
  index, error_text = binance_binancespot_fixapi_sbe_v1_2.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Mass Cancel Report Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_mass_cancel_report_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Mass Cancel Request Message

binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message = {}

-- Calculate size of: Order Mass Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  return index
end

-- Display: Order Mass Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Request Type: massCancelRequestType
  index, mass_cancel_request_type = binance_binancespot_fixapi_sbe_v1_2.mass_cancel_request_type.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Mass Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_mass_cancel_request_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Orig Cl List Id: OrigClListID data struct

binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id = {}

-- Calculate size of: Orig Cl List Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.size

  local orig_cl_list_id_length = buffer(offset + 0, 1):uint()

  if orig_cl_list_id_length > 0 then
    -- Parse runtime size of: Orig Cl List Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Orig Cl List Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Orig Cl List Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig Cl List Id Length: uint8
  index, orig_cl_list_id_length = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Orig Cl List Id Data
  local orig_cl_list_id_data = nil

  local orig_cl_list_id_data_exists = orig_cl_list_id_length > 0

  if orig_cl_list_id_data_exists then

    -- Runtime Size Of: Orig Cl List Id Data
    index, orig_cl_list_id_data = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id_data.dissect(buffer, index, packet, parent, orig_cl_list_id_length)
  end

  -- Composite value
  local orig_cl_list_id = orig_cl_list_id_data

  return index, orig_cl_list_id
end

-- Dissect: Orig Cl List Id
binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.orig_cl_list_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cl List Id: ClListID data struct

binance_binancespot_fixapi_sbe_v1_2.cl_list_id = {}

-- Calculate size of: Cl List Id
binance_binancespot_fixapi_sbe_v1_2.cl_list_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.size

  local cl_list_id_length = buffer(offset + 0, 1):uint()

  if cl_list_id_length > 0 then
    -- Parse runtime size of: Cl List Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Cl List Id
binance_binancespot_fixapi_sbe_v1_2.cl_list_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Cl List Id
binance_binancespot_fixapi_sbe_v1_2.cl_list_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl List Id Length: uint8
  index, cl_list_id_length = binance_binancespot_fixapi_sbe_v1_2.cl_list_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Cl List Id Data
  local cl_list_id_data = nil

  local cl_list_id_data_exists = cl_list_id_length > 0

  if cl_list_id_data_exists then

    -- Runtime Size Of: Cl List Id Data
    index, cl_list_id_data = binance_binancespot_fixapi_sbe_v1_2.cl_list_id_data.dissect(buffer, index, packet, parent, cl_list_id_length)
  end

  -- Composite value
  local cl_list_id = cl_list_id_data

  return index, cl_list_id
end

-- Dissect: Cl List Id
binance_binancespot_fixapi_sbe_v1_2.cl_list_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cl_list_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.cl_list_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.cl_list_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.cl_list_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- List Status Message List Triggering Instructions Group: ListTriggeringInstructions

binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group = {}

-- Size: List Status Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.size =
  binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.size + 
  binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.size + 
  binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.size

-- Display: List Status Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: List Status Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.fields = function(buffer, offset, packet, parent, list_status_message_list_triggering_instructions_group_index)
  local index = offset

  -- Implicit List Status Message List Triggering Instructions Group Index
  if list_status_message_list_triggering_instructions_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_list_triggering_instructions_group_index, list_status_message_list_triggering_instructions_group_index)
    tree.set_generated(iteration)
  end

  -- List Trigger Type: listTriggerType
  index, list_trigger_type = binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.dissect(buffer, index, packet, parent)

  -- List Trigger Trigger Index: uint8
  index, list_trigger_trigger_index = binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.dissect(buffer, index, packet, parent)

  -- List Trigger Action: listTriggerAction
  index, list_trigger_action = binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: List Status Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.dissect = function(buffer, offset, packet, parent, list_status_message_list_triggering_instructions_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_list_triggering_instructions_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.fields(buffer, offset, packet, parent, list_status_message_list_triggering_instructions_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.fields(buffer, offset, packet, parent, list_status_message_list_triggering_instructions_group_index)
  end
end

-- ***********************************************************************
-- List Status Message List Triggering Instructions Groups: ListTriggeringInstructions Block

binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups = {}

-- Calculate size of: List Status Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size

  -- Calculate field size from count
  local list_status_message_list_triggering_instructions_group_count = buffer(offset + index - 1, 1):uint()
  index = index + list_status_message_list_triggering_instructions_group_count * 3

  return index
end

-- Display: List Status Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: List Status Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 8 Encoding: Struct of 2 fields
  index, small_group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: List Status Message List Triggering Instructions Group
  for list_status_message_list_triggering_instructions_group_index = 1, num_in_group_uint_8 do
    index, list_status_message_list_triggering_instructions_group = binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_group.dissect(buffer, index, packet, parent, list_status_message_list_triggering_instructions_group_index)
  end

  return index
end

-- Dissect: List Status Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_list_triggering_instructions_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- List Status Message Orders Group: Orders

binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group = {}

-- Calculate size of: List Status Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_text.size(buffer, offset + index)

  return index
end

-- Display: List Status Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: List Status Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.fields = function(buffer, offset, packet, parent, list_status_message_orders_group_index)
  local index = offset

  -- Implicit List Status Message Orders Group Index
  if list_status_message_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_orders_group_index, list_status_message_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- Ord Rej Reason: ordRejReason
  index, ord_rej_reason = binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.dissect(buffer, index, packet, parent)

  -- Error Code Optional: int32
  index, error_code_optional = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.dissect(buffer, index, packet, parent)

  -- List Status Message List Triggering Instructions Groups: Struct of 2 fields
  index, list_status_message_list_triggering_instructions_groups = binance_binancespot_fixapi_sbe_v1_2.list_status_message_list_triggering_instructions_groups.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Error Text: Struct of 2 fields
  index, error_text = binance_binancespot_fixapi_sbe_v1_2.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: List Status Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.dissect = function(buffer, offset, packet, parent, list_status_message_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_orders_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.fields(buffer, offset, packet, parent, list_status_message_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.fields(buffer, offset, packet, parent, list_status_message_orders_group_index)
  end
end

-- ***********************************************************************
-- List Status Message Orders Groups: Orders Block

binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups = {}

-- Calculate size of: List Status Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size

  -- Calculate field size from count
  local list_status_message_orders_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, list_status_message_orders_group_count do
    index = index + binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.size(buffer, offset + index)
  end
  return index
end

-- Display: List Status Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: List Status Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 8 Encoding: Struct of 2 fields
  index, small_group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: List Status Message Orders Group
  for list_status_message_orders_group_index = 1, num_in_group_uint_8 do
    index, list_status_message_orders_group = binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_group.dissect(buffer, index, packet, parent, list_status_message_orders_group_index)
  end

  return index
end

-- Dissect: List Status Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message_orders_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- List Status Message

binance_binancespot_fixapi_sbe_v1_2.list_status_message = {}

-- Calculate size of: List Status Message
binance_binancespot_fixapi_sbe_v1_2.list_status_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_status_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_order_status.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_list_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.size(buffer, offset + index)

  return index
end

-- Display: List Status Message
binance_binancespot_fixapi_sbe_v1_2.list_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: List Status Message
binance_binancespot_fixapi_sbe_v1_2.list_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- List Id: ordListId
  index, list_id = binance_binancespot_fixapi_sbe_v1_2.list_id.dissect(buffer, index, packet, parent)

  -- Contingency Type Optional: contingencyType
  index, contingency_type_optional = binance_binancespot_fixapi_sbe_v1_2.contingency_type_optional.dissect(buffer, index, packet, parent)

  -- List Status Type: listStatusType
  index, list_status_type = binance_binancespot_fixapi_sbe_v1_2.list_status_type.dissect(buffer, index, packet, parent)

  -- List Order Status: listOrderStatus
  index, list_order_status = binance_binancespot_fixapi_sbe_v1_2.list_order_status.dissect(buffer, index, packet, parent)

  -- List Reject Reason: listRejectReason
  index, list_reject_reason = binance_binancespot_fixapi_sbe_v1_2.list_reject_reason.dissect(buffer, index, packet, parent)

  -- Transact Time Optional: utcTimestampUs
  index, transact_time_optional = binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.dissect(buffer, index, packet, parent)

  -- List Status Message Orders Groups: Struct of 2 fields
  index, list_status_message_orders_groups = binance_binancespot_fixapi_sbe_v1_2.list_status_message_orders_groups.dissect(buffer, index, packet, parent)

  -- Cl List Id: Struct of 2 fields
  index, cl_list_id = binance_binancespot_fixapi_sbe_v1_2.cl_list_id.dissect(buffer, index, packet, parent)

  -- Orig Cl List Id: Struct of 2 fields
  index, orig_cl_list_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: List Status Message
binance_binancespot_fixapi_sbe_v1_2.list_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.list_status_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.list_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.list_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.list_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Request Message

binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message = {}

-- Calculate size of: Order Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Order Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- List Id: ordListId
  index, list_id = binance_binancespot_fixapi_sbe_v1_2.list_id.dissect(buffer, index, packet, parent)

  -- Cancel Restrictions: cancelRestrictions
  index, cancel_restrictions = binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Struct of 2 fields
  index, orig_cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl List Id: Struct of 2 fields
  index, orig_cl_list_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_request_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order List Message List Triggering Instructions Group: ListTriggeringInstructions

binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group = {}

-- Size: New Order List Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.size =
  binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.size + 
  binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.size + 
  binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.size

-- Display: New Order List Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order List Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.fields = function(buffer, offset, packet, parent, new_order_list_message_list_triggering_instructions_group_index)
  local index = offset

  -- Implicit New Order List Message List Triggering Instructions Group Index
  if new_order_list_message_list_triggering_instructions_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_list_triggering_instructions_group_index, new_order_list_message_list_triggering_instructions_group_index)
    tree.set_generated(iteration)
  end

  -- List Trigger Type: listTriggerType
  index, list_trigger_type = binance_binancespot_fixapi_sbe_v1_2.list_trigger_type.dissect(buffer, index, packet, parent)

  -- List Trigger Trigger Index: uint8
  index, list_trigger_trigger_index = binance_binancespot_fixapi_sbe_v1_2.list_trigger_trigger_index.dissect(buffer, index, packet, parent)

  -- List Trigger Action: listTriggerAction
  index, list_trigger_action = binance_binancespot_fixapi_sbe_v1_2.list_trigger_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order List Message List Triggering Instructions Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.dissect = function(buffer, offset, packet, parent, new_order_list_message_list_triggering_instructions_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_list_triggering_instructions_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.fields(buffer, offset, packet, parent, new_order_list_message_list_triggering_instructions_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.fields(buffer, offset, packet, parent, new_order_list_message_list_triggering_instructions_group_index)
  end
end

-- ***********************************************************************
-- New Order List Message List Triggering Instructions Groups: ListTriggeringInstructions Block

binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups = {}

-- Calculate size of: New Order List Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.size

  -- Calculate field size from count
  local new_order_list_message_list_triggering_instructions_group_count = buffer(offset + index - 1, 1):uint()
  index = index + new_order_list_message_list_triggering_instructions_group_count * 3

  return index
end

-- Display: New Order List Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order List Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 8 Encoding: Struct of 2 fields
  index, small_group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: New Order List Message List Triggering Instructions Group
  for new_order_list_message_list_triggering_instructions_group_index = 1, num_in_group_uint_8 do
    index, new_order_list_message_list_triggering_instructions_group = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_group.dissect(buffer, index, packet, parent, new_order_list_message_list_triggering_instructions_group_index)
  end

  return index
end

-- Dissect: New Order List Message List Triggering Instructions Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_list_triggering_instructions_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order List Message Orders Group: Orders

binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group = {}

-- Calculate size of: New Order List Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.exec_inst.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_action.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_move_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.side.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.time_in_force.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.max_floor.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.target_strategy.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.strategy_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: New Order List Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order List Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.fields = function(buffer, offset, packet, parent, new_order_list_message_orders_group_index)
  local index = offset

  -- Implicit New Order List Message Orders Group Index
  if new_order_list_message_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_orders_group_index, new_order_list_message_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Order Qty Optional: mantissa64
  index, order_qty_optional = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.dissect(buffer, index, packet, parent)

  -- Ord Type: ordType
  index, ord_type = binance_binancespot_fixapi_sbe_v1_2.ord_type.dissect(buffer, index, packet, parent)

  -- Exec Inst: execInst
  index, exec_inst = binance_binancespot_fixapi_sbe_v1_2.exec_inst.dissect(buffer, index, packet, parent)

  -- Price: mantissa64
  index, price = binance_binancespot_fixapi_sbe_v1_2.price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Type: triggerType
  index, trigger_type = binance_binancespot_fixapi_sbe_v1_2.trigger_type.dissect(buffer, index, packet, parent)

  -- Trigger Action: triggerAction
  index, trigger_action = binance_binancespot_fixapi_sbe_v1_2.trigger_action.dissect(buffer, index, packet, parent)

  -- Trigger Price: mantissa64
  index, trigger_price = binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Price Type: triggerPriceType
  index, trigger_price_type = binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.dissect(buffer, index, packet, parent)

  -- Trigger Price Direction: triggerPriceDirection
  index, trigger_price_direction = binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.dissect(buffer, index, packet, parent)

  -- Trigger Trailing Delta Bips: uint64
  index, trigger_trailing_delta_bips = binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.dissect(buffer, index, packet, parent)

  -- Peg Offset Value: uint8
  index, peg_offset_value = binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.dissect(buffer, index, packet, parent)

  -- Peg Price Type: pegPriceType
  index, peg_price_type = binance_binancespot_fixapi_sbe_v1_2.peg_price_type.dissect(buffer, index, packet, parent)

  -- Peg Move Type: pegMoveType
  index, peg_move_type = binance_binancespot_fixapi_sbe_v1_2.peg_move_type.dissect(buffer, index, packet, parent)

  -- Peg Offset Type: pegOffsetType
  index, peg_offset_type = binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.dissect(buffer, index, packet, parent)

  -- Side: side
  index, side = binance_binancespot_fixapi_sbe_v1_2.side.dissect(buffer, index, packet, parent)

  -- Time In Force: timeInForce
  index, time_in_force = binance_binancespot_fixapi_sbe_v1_2.time_in_force.dissect(buffer, index, packet, parent)

  -- Max Floor: mantissa64
  index, max_floor = binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.dissect(buffer, index, packet, parent)

  -- Cash Order Qty: mantissa64
  index, cash_order_qty = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.dissect(buffer, index, packet, parent)

  -- Target Strategy: int32
  index, target_strategy = binance_binancespot_fixapi_sbe_v1_2.target_strategy.dissect(buffer, index, packet, parent)

  -- Strategy Id: int64
  index, strategy_id = binance_binancespot_fixapi_sbe_v1_2.strategy_id.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention Mode: selfTradePreventionMode
  index, self_trade_prevention_mode = binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.dissect(buffer, index, packet, parent)

  -- Quote Notional Limit: mantissa64
  index, quote_notional_limit = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.dissect(buffer, index, packet, parent)

  -- New Order List Message List Triggering Instructions Groups: Struct of 2 fields
  index, new_order_list_message_list_triggering_instructions_groups = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_list_triggering_instructions_groups.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order List Message Orders Group
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.dissect = function(buffer, offset, packet, parent, new_order_list_message_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_orders_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.fields(buffer, offset, packet, parent, new_order_list_message_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.fields(buffer, offset, packet, parent, new_order_list_message_orders_group_index)
  end
end

-- ***********************************************************************
-- Group Size 8 Encoding

binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding = {}

-- Size: Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.size =
  binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.size + 
  binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.size

-- Display: Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length uint 16: uint16
  index, block_length_uint_16 = binance_binancespot_fixapi_sbe_v1_2.block_length_uint_16.dissect(buffer, index, packet, parent)

  -- Num In Group uint 8: uint8
  index, num_in_group_uint_8 = binance_binancespot_fixapi_sbe_v1_2.num_in_group_uint_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size 8 Encoding
binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.group_size_8_encoding, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order List Message Orders Groups: Orders Block

binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups = {}

-- Calculate size of: New Order List Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.size

  -- Calculate field size from count
  local new_order_list_message_orders_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, new_order_list_message_orders_group_count do
    index = index + binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.size(buffer, offset + index)
  end
  return index
end

-- Display: New Order List Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order List Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size 8 Encoding: Struct of 2 fields
  index, group_size_8_encoding = binance_binancespot_fixapi_sbe_v1_2.group_size_8_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 8
  local num_in_group_uint_8 = buffer(index - 1, 1):uint()

  -- Repeating: New Order List Message Orders Group
  for new_order_list_message_orders_group_index = 1, num_in_group_uint_8 do
    index, new_order_list_message_orders_group = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_group.dissect(buffer, index, packet, parent, new_order_list_message_orders_group_index)
  end

  return index
end

-- Dissect: New Order List Message Orders Groups
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message_orders_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order List Message

binance_binancespot_fixapi_sbe_v1_2.new_order_list_message = {}

-- Calculate size of: New Order List Message
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.contingency_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.opo.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_list_id.size(buffer, offset + index)

  return index
end

-- Display: New Order List Message
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order List Message
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Contingency Type: contingencyType
  index, contingency_type = binance_binancespot_fixapi_sbe_v1_2.contingency_type.dissect(buffer, index, packet, parent)

  -- Opo: boolEnum
  index, opo = binance_binancespot_fixapi_sbe_v1_2.opo.dissect(buffer, index, packet, parent)

  -- New Order List Message Orders Groups: Struct of 2 fields
  index, new_order_list_message_orders_groups = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message_orders_groups.dissect(buffer, index, packet, parent)

  -- Cl List Id: Struct of 2 fields
  index, cl_list_id = binance_binancespot_fixapi_sbe_v1_2.cl_list_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order List Message
binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_list_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Single Message

binance_binancespot_fixapi_sbe_v1_2.new_order_single_message = {}

-- Calculate size of: New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.exec_inst.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_action.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_move_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.side.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.time_in_force.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.max_floor.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.target_strategy.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.strategy_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.sor.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Order Qty Optional: mantissa64
  index, order_qty_optional = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.dissect(buffer, index, packet, parent)

  -- Ord Type: ordType
  index, ord_type = binance_binancespot_fixapi_sbe_v1_2.ord_type.dissect(buffer, index, packet, parent)

  -- Exec Inst: execInst
  index, exec_inst = binance_binancespot_fixapi_sbe_v1_2.exec_inst.dissect(buffer, index, packet, parent)

  -- Price: mantissa64
  index, price = binance_binancespot_fixapi_sbe_v1_2.price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Type: triggerType
  index, trigger_type = binance_binancespot_fixapi_sbe_v1_2.trigger_type.dissect(buffer, index, packet, parent)

  -- Trigger Action: triggerAction
  index, trigger_action = binance_binancespot_fixapi_sbe_v1_2.trigger_action.dissect(buffer, index, packet, parent)

  -- Trigger Price: mantissa64
  index, trigger_price = binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Price Type: triggerPriceType
  index, trigger_price_type = binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.dissect(buffer, index, packet, parent)

  -- Trigger Price Direction: triggerPriceDirection
  index, trigger_price_direction = binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.dissect(buffer, index, packet, parent)

  -- Trigger Trailing Delta Bips: uint64
  index, trigger_trailing_delta_bips = binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.dissect(buffer, index, packet, parent)

  -- Peg Offset Value: uint8
  index, peg_offset_value = binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.dissect(buffer, index, packet, parent)

  -- Peg Price Type: pegPriceType
  index, peg_price_type = binance_binancespot_fixapi_sbe_v1_2.peg_price_type.dissect(buffer, index, packet, parent)

  -- Peg Move Type: pegMoveType
  index, peg_move_type = binance_binancespot_fixapi_sbe_v1_2.peg_move_type.dissect(buffer, index, packet, parent)

  -- Peg Offset Type: pegOffsetType
  index, peg_offset_type = binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.dissect(buffer, index, packet, parent)

  -- Side: side
  index, side = binance_binancespot_fixapi_sbe_v1_2.side.dissect(buffer, index, packet, parent)

  -- Time In Force: timeInForce
  index, time_in_force = binance_binancespot_fixapi_sbe_v1_2.time_in_force.dissect(buffer, index, packet, parent)

  -- Max Floor: mantissa64
  index, max_floor = binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.dissect(buffer, index, packet, parent)

  -- Cash Order Qty: mantissa64
  index, cash_order_qty = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.dissect(buffer, index, packet, parent)

  -- Target Strategy: int32
  index, target_strategy = binance_binancespot_fixapi_sbe_v1_2.target_strategy.dissect(buffer, index, packet, parent)

  -- Strategy Id: int64
  index, strategy_id = binance_binancespot_fixapi_sbe_v1_2.strategy_id.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention Mode: selfTradePreventionMode
  index, self_trade_prevention_mode = binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.dissect(buffer, index, packet, parent)

  -- Sor: boolEnum
  index, sor = binance_binancespot_fixapi_sbe_v1_2.sor.dissect(buffer, index, packet, parent)

  -- Quote Notional Limit: mantissa64
  index, quote_notional_limit = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.new_order_single_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Uuid: UUID data struct

binance_binancespot_fixapi_sbe_v1_2.uuid = {}

-- Calculate size of: Uuid
binance_binancespot_fixapi_sbe_v1_2.uuid.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.uuid_length.size

  local uuid_length = buffer(offset + 0, 1):uint()

  if uuid_length > 0 then
    -- Parse runtime size of: Uuid Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Uuid
binance_binancespot_fixapi_sbe_v1_2.uuid.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Uuid
binance_binancespot_fixapi_sbe_v1_2.uuid.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Uuid Length: uint8
  index, uuid_length = binance_binancespot_fixapi_sbe_v1_2.uuid_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Uuid Data
  local uuid_data = nil

  local uuid_data_exists = uuid_length > 0

  if uuid_data_exists then

    -- Runtime Size Of: Uuid Data
    index, uuid_data = binance_binancespot_fixapi_sbe_v1_2.uuid_data.dissect(buffer, index, packet, parent, uuid_length)
  end

  -- Composite value
  local uuid = uuid_data

  return index, uuid
end

-- Dissect: Uuid
binance_binancespot_fixapi_sbe_v1_2.uuid.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.uuid, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.uuid.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.uuid.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.uuid.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Ack Message

binance_binancespot_fixapi_sbe_v1_2.logon_ack_message = {}

-- Calculate size of: Logon Ack Message
binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.encrypt_method.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.uuid.size(buffer, offset + index)

  return index
end

-- Display: Logon Ack Message
binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Ack Message
binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encrypt Method: uint8
  index, encrypt_method = binance_binancespot_fixapi_sbe_v1_2.encrypt_method.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: uint32
  index, heart_bt_int = binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Sbe Schema Id Version Deprecated: boolEnum
  index, sbe_schema_id_version_deprecated = binance_binancespot_fixapi_sbe_v1_2.sbe_schema_id_version_deprecated.dissect(buffer, index, packet, parent)

  -- Uuid: Struct of 2 fields
  index, uuid = binance_binancespot_fixapi_sbe_v1_2.uuid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Ack Message
binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.logon_ack_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Username: Username data struct

binance_binancespot_fixapi_sbe_v1_2.username = {}

-- Calculate size of: Username
binance_binancespot_fixapi_sbe_v1_2.username.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.username_length.size

  local username_length = buffer(offset + 0, 2):le_uint()

  if username_length > 0 then
    -- Parse runtime size of: Username Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Username
binance_binancespot_fixapi_sbe_v1_2.username.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Username
binance_binancespot_fixapi_sbe_v1_2.username.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username Length: uint16
  index, username_length = binance_binancespot_fixapi_sbe_v1_2.username_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Username Data
  local username_data = nil

  local username_data_exists = username_length > 0

  if username_data_exists then

    -- Runtime Size Of: Username Data
    index, username_data = binance_binancespot_fixapi_sbe_v1_2.username_data.dissect(buffer, index, packet, parent, username_length)
  end

  -- Composite value
  local username = username_data

  return index, username
end

-- Dissect: Username
binance_binancespot_fixapi_sbe_v1_2.username.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.username, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.username.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.username.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.username.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Raw Data: RawData data struct

binance_binancespot_fixapi_sbe_v1_2.raw_data = {}

-- Calculate size of: Raw Data
binance_binancespot_fixapi_sbe_v1_2.raw_data.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.raw_data_length.size

  local raw_data_length = buffer(offset + 0, 2):le_uint()

  if raw_data_length > 0 then
    -- Parse runtime size of: Raw Data Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Raw Data
binance_binancespot_fixapi_sbe_v1_2.raw_data.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Raw Data
binance_binancespot_fixapi_sbe_v1_2.raw_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Raw Data Length: uint16
  index, raw_data_length = binance_binancespot_fixapi_sbe_v1_2.raw_data_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Raw Data Data
  local raw_data_data = nil

  local raw_data_data_exists = raw_data_length > 0

  if raw_data_data_exists then

    -- Runtime Size Of: Raw Data Data
    index, raw_data_data = binance_binancespot_fixapi_sbe_v1_2.raw_data_data.dissect(buffer, index, packet, parent, raw_data_length)
  end

  -- Composite value
  local raw_data = raw_data_data

  return index, raw_data
end

-- Dissect: Raw Data
binance_binancespot_fixapi_sbe_v1_2.raw_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.raw_data, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.raw_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.raw_data.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.raw_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Target Comp Id: TargetCompId data struct

binance_binancespot_fixapi_sbe_v1_2.target_comp_id = {}

-- Calculate size of: Target Comp Id
binance_binancespot_fixapi_sbe_v1_2.target_comp_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.size

  local target_comp_id_length = buffer(offset + 0, 1):uint()

  if target_comp_id_length > 0 then
    -- Parse runtime size of: Target Comp Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Target Comp Id
binance_binancespot_fixapi_sbe_v1_2.target_comp_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Target Comp Id
binance_binancespot_fixapi_sbe_v1_2.target_comp_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Target Comp Id Length: uint8
  index, target_comp_id_length = binance_binancespot_fixapi_sbe_v1_2.target_comp_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Target Comp Id Data
  local target_comp_id_data = nil

  local target_comp_id_data_exists = target_comp_id_length > 0

  if target_comp_id_data_exists then

    -- Runtime Size Of: Target Comp Id Data
    index, target_comp_id_data = binance_binancespot_fixapi_sbe_v1_2.target_comp_id_data.dissect(buffer, index, packet, parent, target_comp_id_length)
  end

  -- Composite value
  local target_comp_id = target_comp_id_data

  return index, target_comp_id
end

-- Dissect: Target Comp Id
binance_binancespot_fixapi_sbe_v1_2.target_comp_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.target_comp_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.target_comp_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.target_comp_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.target_comp_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sender Comp Id: SenderCompId data struct

binance_binancespot_fixapi_sbe_v1_2.sender_comp_id = {}

-- Calculate size of: Sender Comp Id
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.size

  local sender_comp_id_length = buffer(offset + 0, 1):uint()

  if sender_comp_id_length > 0 then
    -- Parse runtime size of: Sender Comp Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Sender Comp Id
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Sender Comp Id
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sender Comp Id Length: uint8
  index, sender_comp_id_length = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Sender Comp Id Data
  local sender_comp_id_data = nil

  local sender_comp_id_data_exists = sender_comp_id_length > 0

  if sender_comp_id_data_exists then

    -- Runtime Size Of: Sender Comp Id Data
    index, sender_comp_id_data = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id_data.dissect(buffer, index, packet, parent, sender_comp_id_length)
  end

  -- Composite value
  local sender_comp_id = sender_comp_id_data

  return index, sender_comp_id
end

-- Dissect: Sender Comp Id
binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.sender_comp_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Message

binance_binancespot_fixapi_sbe_v1_2.logon_message = {}

-- Calculate size of: Logon Message
binance_binancespot_fixapi_sbe_v1_2.logon_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.encrypt_method.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.message_handling.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.response_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.execution_report_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.recv_window.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.target_comp_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.raw_data.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.username.size(buffer, offset + index)

  return index
end

-- Display: Logon Message
binance_binancespot_fixapi_sbe_v1_2.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
binance_binancespot_fixapi_sbe_v1_2.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encrypt Method: uint8
  index, encrypt_method = binance_binancespot_fixapi_sbe_v1_2.encrypt_method.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: uint32
  index, heart_bt_int = binance_binancespot_fixapi_sbe_v1_2.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Reset Seq Num Flag: boolEnum
  index, reset_seq_num_flag = binance_binancespot_fixapi_sbe_v1_2.reset_seq_num_flag.dissect(buffer, index, packet, parent)

  -- Message Handling: messageHandling
  index, message_handling = binance_binancespot_fixapi_sbe_v1_2.message_handling.dissect(buffer, index, packet, parent)

  -- Response Mode: responseMode
  index, response_mode = binance_binancespot_fixapi_sbe_v1_2.response_mode.dissect(buffer, index, packet, parent)

  -- Execution Report Type: executionReportType
  index, execution_report_type = binance_binancespot_fixapi_sbe_v1_2.execution_report_type.dissect(buffer, index, packet, parent)

  -- Drop Copy Flag: boolEnum
  index, drop_copy_flag = binance_binancespot_fixapi_sbe_v1_2.drop_copy_flag.dissect(buffer, index, packet, parent)

  -- Recv Window: durationUs
  index, recv_window = binance_binancespot_fixapi_sbe_v1_2.recv_window.dissect(buffer, index, packet, parent)

  -- Sender Comp Id: Struct of 2 fields
  index, sender_comp_id = binance_binancespot_fixapi_sbe_v1_2.sender_comp_id.dissect(buffer, index, packet, parent)

  -- Target Comp Id: Struct of 2 fields
  index, target_comp_id = binance_binancespot_fixapi_sbe_v1_2.target_comp_id.dissect(buffer, index, packet, parent)

  -- Raw Data: Struct of 2 fields
  index, raw_data = binance_binancespot_fixapi_sbe_v1_2.raw_data.dissect(buffer, index, packet, parent)

  -- Username: Struct of 2 fields
  index, username = binance_binancespot_fixapi_sbe_v1_2.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
binance_binancespot_fixapi_sbe_v1_2.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.logon_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Cl Ord Id: CancelClOrdID data struct

binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id = {}

-- Calculate size of: Cancel Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.size

  local cancel_cl_ord_id_length = buffer(offset + 0, 1):uint()

  if cancel_cl_ord_id_length > 0 then
    -- Parse runtime size of: Cancel Cl Ord Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Cancel Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Cancel Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cancel Cl Ord Id Length: uint8
  index, cancel_cl_ord_id_length = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Cancel Cl Ord Id Data
  local cancel_cl_ord_id_data = nil

  local cancel_cl_ord_id_data_exists = cancel_cl_ord_id_length > 0

  if cancel_cl_ord_id_data_exists then

    -- Runtime Size Of: Cancel Cl Ord Id Data
    index, cancel_cl_ord_id_data = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id_data.dissect(buffer, index, packet, parent, cancel_cl_ord_id_length)
  end

  -- Composite value
  local cancel_cl_ord_id = cancel_cl_ord_id_data

  return index, cancel_cl_ord_id
end

-- Dissect: Cancel Cl Ord Id
binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.cancel_cl_ord_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Request And New Order Single Message

binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message = {}

-- Calculate size of: Order Cancel Request And New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.exec_inst.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_action.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_move_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.side.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.time_in_force.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.max_floor.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.target_strategy.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.strategy_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  return index
end

-- Display: Order Cancel Request And New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request And New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Cancel Request And New Order Single Mode: orderCancelRequestAndNewOrderSingleMode
  index, order_cancel_request_and_new_order_single_mode = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_mode.dissect(buffer, index, packet, parent)

  -- Order Rate Limit Exceeded Mode: orderRateLimitExceededMode
  index, order_rate_limit_exceeded_mode = binance_binancespot_fixapi_sbe_v1_2.order_rate_limit_exceeded_mode.dissect(buffer, index, packet, parent)

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- Cancel Restrictions: cancelRestrictions
  index, cancel_restrictions = binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.dissect(buffer, index, packet, parent)

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Order Qty Optional: mantissa64
  index, order_qty_optional = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.dissect(buffer, index, packet, parent)

  -- Ord Type: ordType
  index, ord_type = binance_binancespot_fixapi_sbe_v1_2.ord_type.dissect(buffer, index, packet, parent)

  -- Exec Inst: execInst
  index, exec_inst = binance_binancespot_fixapi_sbe_v1_2.exec_inst.dissect(buffer, index, packet, parent)

  -- Price: mantissa64
  index, price = binance_binancespot_fixapi_sbe_v1_2.price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Type: triggerType
  index, trigger_type = binance_binancespot_fixapi_sbe_v1_2.trigger_type.dissect(buffer, index, packet, parent)

  -- Trigger Action: triggerAction
  index, trigger_action = binance_binancespot_fixapi_sbe_v1_2.trigger_action.dissect(buffer, index, packet, parent)

  -- Trigger Price: mantissa64
  index, trigger_price = binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Price Type: triggerPriceType
  index, trigger_price_type = binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.dissect(buffer, index, packet, parent)

  -- Trigger Price Direction: triggerPriceDirection
  index, trigger_price_direction = binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.dissect(buffer, index, packet, parent)

  -- Trigger Trailing Delta Bips: uint64
  index, trigger_trailing_delta_bips = binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.dissect(buffer, index, packet, parent)

  -- Peg Offset Value: uint8
  index, peg_offset_value = binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.dissect(buffer, index, packet, parent)

  -- Peg Price Type: pegPriceType
  index, peg_price_type = binance_binancespot_fixapi_sbe_v1_2.peg_price_type.dissect(buffer, index, packet, parent)

  -- Peg Move Type: pegMoveType
  index, peg_move_type = binance_binancespot_fixapi_sbe_v1_2.peg_move_type.dissect(buffer, index, packet, parent)

  -- Peg Offset Type: pegOffsetType
  index, peg_offset_type = binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.dissect(buffer, index, packet, parent)

  -- Side: side
  index, side = binance_binancespot_fixapi_sbe_v1_2.side.dissect(buffer, index, packet, parent)

  -- Time In Force: timeInForce
  index, time_in_force = binance_binancespot_fixapi_sbe_v1_2.time_in_force.dissect(buffer, index, packet, parent)

  -- Max Floor: mantissa64
  index, max_floor = binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.dissect(buffer, index, packet, parent)

  -- Cash Order Qty: mantissa64
  index, cash_order_qty = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.dissect(buffer, index, packet, parent)

  -- Target Strategy: int32
  index, target_strategy = binance_binancespot_fixapi_sbe_v1_2.target_strategy.dissect(buffer, index, packet, parent)

  -- Strategy Id: int64
  index, strategy_id = binance_binancespot_fixapi_sbe_v1_2.strategy_id.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention Mode: selfTradePreventionMode
  index, self_trade_prevention_mode = binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.dissect(buffer, index, packet, parent)

  -- Quote Notional Limit: mantissa64
  index, quote_notional_limit = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.dissect(buffer, index, packet, parent)

  -- Cancel Cl Ord Id: Struct of 2 fields
  index, cancel_cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cancel_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Struct of 2 fields
  index, orig_cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request And New Order Single Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_request_and_new_order_single_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Reject Message

binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message = {}

-- Calculate size of: Order Cancel Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_text.size(buffer, offset + index)

  return index
end

-- Display: Order Cancel Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- List Id: ordListId
  index, list_id = binance_binancespot_fixapi_sbe_v1_2.list_id.dissect(buffer, index, packet, parent)

  -- Cancel Restrictions: cancelRestrictions
  index, cancel_restrictions = binance_binancespot_fixapi_sbe_v1_2.cancel_restrictions.dissect(buffer, index, packet, parent)

  -- Cxl Rej Response To: cxlRejResponseTo
  index, cxl_rej_response_to = binance_binancespot_fixapi_sbe_v1_2.cxl_rej_response_to.dissect(buffer, index, packet, parent)

  -- Error Code: int32
  index, error_code = binance_binancespot_fixapi_sbe_v1_2.error_code.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Struct of 2 fields
  index, orig_cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl List Id: Struct of 2 fields
  index, orig_cl_list_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_list_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Error Text: Struct of 2 fields
  index, error_text = binance_binancespot_fixapi_sbe_v1_2.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Reject Message
binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.order_cancel_reject_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Counter Symbol: CounterSymbol data struct

binance_binancespot_fixapi_sbe_v1_2.counter_symbol = {}

-- Calculate size of: Counter Symbol
binance_binancespot_fixapi_sbe_v1_2.counter_symbol.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.size

  local counter_symbol_length = buffer(offset + 0, 1):uint()

  if counter_symbol_length > 0 then
    -- Parse runtime size of: Counter Symbol Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Counter Symbol
binance_binancespot_fixapi_sbe_v1_2.counter_symbol.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Counter Symbol
binance_binancespot_fixapi_sbe_v1_2.counter_symbol.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Counter Symbol Length: uint8
  index, counter_symbol_length = binance_binancespot_fixapi_sbe_v1_2.counter_symbol_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Counter Symbol Data
  local counter_symbol_data = nil

  local counter_symbol_data_exists = counter_symbol_length > 0

  if counter_symbol_data_exists then

    -- Runtime Size Of: Counter Symbol Data
    index, counter_symbol_data = binance_binancespot_fixapi_sbe_v1_2.counter_symbol_data.dissect(buffer, index, packet, parent, counter_symbol_length)
  end

  -- Composite value
  local counter_symbol = counter_symbol_data

  return index, counter_symbol
end

-- Dissect: Counter Symbol
binance_binancespot_fixapi_sbe_v1_2.counter_symbol.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.counter_symbol, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.counter_symbol.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.counter_symbol.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.counter_symbol.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Secondary Symbol: SecondarySymbol data struct

binance_binancespot_fixapi_sbe_v1_2.secondary_symbol = {}

-- Calculate size of: Secondary Symbol
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.size

  local secondary_symbol_length = buffer(offset + 0, 1):uint()

  if secondary_symbol_length > 0 then
    -- Parse runtime size of: Secondary Symbol Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Secondary Symbol
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Secondary Symbol
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Secondary Symbol Length: uint8
  index, secondary_symbol_length = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Secondary Symbol Data
  local secondary_symbol_data = nil

  local secondary_symbol_data_exists = secondary_symbol_length > 0

  if secondary_symbol_data_exists then

    -- Runtime Size Of: Secondary Symbol Data
    index, secondary_symbol_data = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol_data.dissect(buffer, index, packet, parent, secondary_symbol_length)
  end

  -- Composite value
  local secondary_symbol = secondary_symbol_data

  return index, secondary_symbol
end

-- Dissect: Secondary Symbol
binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.secondary_symbol, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Misc Fee Curr: MiscFeeCurr data struct

binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr = {}

-- Calculate size of: Misc Fee Curr
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.size

  local misc_fee_curr_length = buffer(offset + 0, 1):uint()

  if misc_fee_curr_length > 0 then
    -- Parse runtime size of: Misc Fee Curr Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Misc Fee Curr
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Misc Fee Curr
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Misc Fee Curr Length: uint8
  index, misc_fee_curr_length = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Misc Fee Curr Data
  local misc_fee_curr_data = nil

  local misc_fee_curr_data_exists = misc_fee_curr_length > 0

  if misc_fee_curr_data_exists then

    -- Runtime Size Of: Misc Fee Curr Data
    index, misc_fee_curr_data = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr_data.dissect(buffer, index, packet, parent, misc_fee_curr_length)
  end

  -- Composite value
  local misc_fee_curr = misc_fee_curr_data

  return index, misc_fee_curr
end

-- Dissect: Misc Fee Curr
binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.misc_fee_curr, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Message Misc Fees Group: MiscFees

binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group = {}

-- Calculate size of: Execution Report Message Misc Fees Group
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.size(buffer, offset + index)

  return index
end

-- Display: Execution Report Message Misc Fees Group
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message Misc Fees Group
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.fields = function(buffer, offset, packet, parent, execution_report_message_misc_fees_group_index)
  local index = offset

  -- Implicit Execution Report Message Misc Fees Group Index
  if execution_report_message_misc_fees_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message_misc_fees_group_index, execution_report_message_misc_fees_group_index)
    tree.set_generated(iteration)
  end

  -- Exponent: exponent8
  index, exponent = binance_binancespot_fixapi_sbe_v1_2.exponent.dissect(buffer, index, packet, parent)

  -- Store Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.exponent.current = exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.exponent.last = exponent
  end

  -- Misc Fee Amt: mantissa64
  index, misc_fee_amt = binance_binancespot_fixapi_sbe_v1_2.misc_fee_amt_calculate.dissect(buffer, index, packet, parent)

  -- Misc Fee Type: miscFeeType
  index, misc_fee_type = binance_binancespot_fixapi_sbe_v1_2.misc_fee_type.dissect(buffer, index, packet, parent)

  -- Misc Fee Curr: Struct of 2 fields
  index, misc_fee_curr = binance_binancespot_fixapi_sbe_v1_2.misc_fee_curr.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Message Misc Fees Group
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.dissect = function(buffer, offset, packet, parent, execution_report_message_misc_fees_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message_misc_fees_group, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.fields(buffer, offset, packet, parent, execution_report_message_misc_fees_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.fields(buffer, offset, packet, parent, execution_report_message_misc_fees_group_index)
  end
end

-- ***********************************************************************
-- Execution Report Message Misc Fees Groups: MiscFees Block

binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups = {}

-- Calculate size of: Execution Report Message Misc Fees Groups
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.size

  -- Calculate field size from count
  local execution_report_message_misc_fees_group_count = buffer(offset + index - 2, 2):le_uint()
  for i = 1, execution_report_message_misc_fees_group_count do
    index = index + binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Execution Report Message Misc Fees Groups
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message Misc Fees Groups
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Small Group Size 16 Encoding: Struct of 2 fields
  index, small_group_size_16_encoding = binance_binancespot_fixapi_sbe_v1_2.small_group_size_16_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group uint 16
  local num_in_group_uint_16 = buffer(index - 2, 2):le_uint()

  -- Repeating: Execution Report Message Misc Fees Group
  for execution_report_message_misc_fees_group_index = 1, num_in_group_uint_16 do
    index, execution_report_message_misc_fees_group = binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_group.dissect(buffer, index, packet, parent, execution_report_message_misc_fees_group_index)
  end

  return index
end

-- Dissect: Execution Report Message Misc Fees Groups
binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message_misc_fees_groups, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Message

binance_binancespot_fixapi_sbe_v1_2.execution_report_message = {}

-- Calculate size of: Execution Report Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.price_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.qty_exponent.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.exec_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_qty_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.side.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.exec_inst.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_action.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_price_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_move_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.pegged_price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.time_in_force.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_creation_time.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.max_floor.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cash_order_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.target_strategy.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.strategy_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_capacity.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.exec_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cum_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.leaves_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.last_px.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.last_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_status.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.alloc_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.match_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.working_floor.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.working_indicator.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.working_time.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trailing_time.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.trade_group_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.counter_order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.prevented_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.sor.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.expiry_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.counter_symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_text.size(buffer, offset + index)

  return index
end

-- Display: Execution Report Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price Exponent: exponent8
  index, price_exponent = binance_binancespot_fixapi_sbe_v1_2.price_exponent.dissect(buffer, index, packet, parent)

  -- Store Price Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = price_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.price_exponent.last = price_exponent
  end

  -- Qty Exponent: exponent8
  index, qty_exponent = binance_binancespot_fixapi_sbe_v1_2.qty_exponent.dissect(buffer, index, packet, parent)

  -- Store Qty Exponent Value
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = qty_exponent

  if not packet.visited then
    binance_binancespot_fixapi_sbe_v1_2.conversation.current.qty_exponent.last = qty_exponent
  end

  -- Exec Id: executionId
  index, exec_id = binance_binancespot_fixapi_sbe_v1_2.exec_id.dissect(buffer, index, packet, parent)

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- Order Qty Optional: mantissa64
  index, order_qty_optional = binance_binancespot_fixapi_sbe_v1_2.order_qty_optional_calculate.dissect(buffer, index, packet, parent)

  -- Ord Type: ordType
  index, ord_type = binance_binancespot_fixapi_sbe_v1_2.ord_type.dissect(buffer, index, packet, parent)

  -- Side: side
  index, side = binance_binancespot_fixapi_sbe_v1_2.side.dissect(buffer, index, packet, parent)

  -- Exec Inst: execInst
  index, exec_inst = binance_binancespot_fixapi_sbe_v1_2.exec_inst.dissect(buffer, index, packet, parent)

  -- Price: mantissa64
  index, price = binance_binancespot_fixapi_sbe_v1_2.price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Type: triggerType
  index, trigger_type = binance_binancespot_fixapi_sbe_v1_2.trigger_type.dissect(buffer, index, packet, parent)

  -- Trigger Action: triggerAction
  index, trigger_action = binance_binancespot_fixapi_sbe_v1_2.trigger_action.dissect(buffer, index, packet, parent)

  -- Trigger Price: mantissa64
  index, trigger_price = binance_binancespot_fixapi_sbe_v1_2.trigger_price_calculate.dissect(buffer, index, packet, parent)

  -- Trigger Price Type: triggerPriceType
  index, trigger_price_type = binance_binancespot_fixapi_sbe_v1_2.trigger_price_type.dissect(buffer, index, packet, parent)

  -- Trigger Price Direction: triggerPriceDirection
  index, trigger_price_direction = binance_binancespot_fixapi_sbe_v1_2.trigger_price_direction.dissect(buffer, index, packet, parent)

  -- Trigger Trailing Delta Bips: uint64
  index, trigger_trailing_delta_bips = binance_binancespot_fixapi_sbe_v1_2.trigger_trailing_delta_bips.dissect(buffer, index, packet, parent)

  -- Peg Offset Value: uint8
  index, peg_offset_value = binance_binancespot_fixapi_sbe_v1_2.peg_offset_value.dissect(buffer, index, packet, parent)

  -- Peg Price Type: pegPriceType
  index, peg_price_type = binance_binancespot_fixapi_sbe_v1_2.peg_price_type.dissect(buffer, index, packet, parent)

  -- Peg Move Type: pegMoveType
  index, peg_move_type = binance_binancespot_fixapi_sbe_v1_2.peg_move_type.dissect(buffer, index, packet, parent)

  -- Peg Offset Type: pegOffsetType
  index, peg_offset_type = binance_binancespot_fixapi_sbe_v1_2.peg_offset_type.dissect(buffer, index, packet, parent)

  -- Pegged Price: mantissa64
  index, pegged_price = binance_binancespot_fixapi_sbe_v1_2.pegged_price_calculate.dissect(buffer, index, packet, parent)

  -- Time In Force: timeInForce
  index, time_in_force = binance_binancespot_fixapi_sbe_v1_2.time_in_force.dissect(buffer, index, packet, parent)

  -- Transact Time Optional: utcTimestampUs
  index, transact_time_optional = binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.dissect(buffer, index, packet, parent)

  -- Order Creation Time: utcTimestampUs
  index, order_creation_time = binance_binancespot_fixapi_sbe_v1_2.order_creation_time.dissect(buffer, index, packet, parent)

  -- Max Floor: mantissa64
  index, max_floor = binance_binancespot_fixapi_sbe_v1_2.max_floor_calculate.dissect(buffer, index, packet, parent)

  -- List Id: ordListId
  index, list_id = binance_binancespot_fixapi_sbe_v1_2.list_id.dissect(buffer, index, packet, parent)

  -- Cash Order Qty: mantissa64
  index, cash_order_qty = binance_binancespot_fixapi_sbe_v1_2.cash_order_qty_calculate.dissect(buffer, index, packet, parent)

  -- Target Strategy: int32
  index, target_strategy = binance_binancespot_fixapi_sbe_v1_2.target_strategy.dissect(buffer, index, packet, parent)

  -- Strategy Id: int64
  index, strategy_id = binance_binancespot_fixapi_sbe_v1_2.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Capacity: orderCapacity
  index, order_capacity = binance_binancespot_fixapi_sbe_v1_2.order_capacity.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention Mode: selfTradePreventionMode
  index, self_trade_prevention_mode = binance_binancespot_fixapi_sbe_v1_2.self_trade_prevention_mode.dissect(buffer, index, packet, parent)

  -- Exec Type: execType
  index, exec_type = binance_binancespot_fixapi_sbe_v1_2.exec_type.dissect(buffer, index, packet, parent)

  -- Cum Qty: mantissa64
  index, cum_qty = binance_binancespot_fixapi_sbe_v1_2.cum_qty_calculate.dissect(buffer, index, packet, parent)

  -- Leaves Qty: mantissa64
  index, leaves_qty = binance_binancespot_fixapi_sbe_v1_2.leaves_qty_calculate.dissect(buffer, index, packet, parent)

  -- Cum Quote Qty: mantissa64
  index, cum_quote_qty = binance_binancespot_fixapi_sbe_v1_2.cum_quote_qty_calculate.dissect(buffer, index, packet, parent)

  -- Aggressor Indicator: boolEnum
  index, aggressor_indicator = binance_binancespot_fixapi_sbe_v1_2.aggressor_indicator.dissect(buffer, index, packet, parent)

  -- Trade Id Optional: tradeId
  index, trade_id_optional = binance_binancespot_fixapi_sbe_v1_2.trade_id_optional.dissect(buffer, index, packet, parent)

  -- Last Px: mantissa64
  index, last_px = binance_binancespot_fixapi_sbe_v1_2.last_px_calculate.dissect(buffer, index, packet, parent)

  -- Last Qty: mantissa64
  index, last_qty = binance_binancespot_fixapi_sbe_v1_2.last_qty_calculate.dissect(buffer, index, packet, parent)

  -- Ord Status: ordStatus
  index, ord_status = binance_binancespot_fixapi_sbe_v1_2.ord_status.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: ordId
  index, secondary_order_id = binance_binancespot_fixapi_sbe_v1_2.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Secondary External Account Id: int64
  index, secondary_external_account_id = binance_binancespot_fixapi_sbe_v1_2.secondary_external_account_id.dissect(buffer, index, packet, parent)

  -- Alloc Id: allocId
  index, alloc_id = binance_binancespot_fixapi_sbe_v1_2.alloc_id.dissect(buffer, index, packet, parent)

  -- Match Type: matchType
  index, match_type = binance_binancespot_fixapi_sbe_v1_2.match_type.dissect(buffer, index, packet, parent)

  -- Working Floor: workingFloor
  index, working_floor = binance_binancespot_fixapi_sbe_v1_2.working_floor.dissect(buffer, index, packet, parent)

  -- Working Indicator: boolEnum
  index, working_indicator = binance_binancespot_fixapi_sbe_v1_2.working_indicator.dissect(buffer, index, packet, parent)

  -- Working Time: utcTimestampUs
  index, working_time = binance_binancespot_fixapi_sbe_v1_2.working_time.dissect(buffer, index, packet, parent)

  -- Trailing Time: utcTimestampUs
  index, trailing_time = binance_binancespot_fixapi_sbe_v1_2.trailing_time.dissect(buffer, index, packet, parent)

  -- Prevented Match Id: preventedMatchId
  index, prevented_match_id = binance_binancespot_fixapi_sbe_v1_2.prevented_match_id.dissect(buffer, index, packet, parent)

  -- Prevented Execution Price: mantissa64
  index, prevented_execution_price = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_price_calculate.dissect(buffer, index, packet, parent)

  -- Prevented Execution Qty: mantissa64
  index, prevented_execution_qty = binance_binancespot_fixapi_sbe_v1_2.prevented_execution_qty_calculate.dissect(buffer, index, packet, parent)

  -- Trade Group Id: tradeGroupId
  index, trade_group_id = binance_binancespot_fixapi_sbe_v1_2.trade_group_id.dissect(buffer, index, packet, parent)

  -- Counter Order Id: ordId
  index, counter_order_id = binance_binancespot_fixapi_sbe_v1_2.counter_order_id.dissect(buffer, index, packet, parent)

  -- Prevented Qty: mantissa64
  index, prevented_qty = binance_binancespot_fixapi_sbe_v1_2.prevented_qty_calculate.dissect(buffer, index, packet, parent)

  -- Last Prevented Qty: mantissa64
  index, last_prevented_qty = binance_binancespot_fixapi_sbe_v1_2.last_prevented_qty_calculate.dissect(buffer, index, packet, parent)

  -- Sor: boolEnum
  index, sor = binance_binancespot_fixapi_sbe_v1_2.sor.dissect(buffer, index, packet, parent)

  -- Ord Rej Reason: ordRejReason
  index, ord_rej_reason = binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.dissect(buffer, index, packet, parent)

  -- Error Code Optional: int32
  index, error_code_optional = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.dissect(buffer, index, packet, parent)

  -- Expiry Reason: expiryReason
  index, expiry_reason = binance_binancespot_fixapi_sbe_v1_2.expiry_reason.dissect(buffer, index, packet, parent)

  -- Quote Notional Limit: mantissa64
  index, quote_notional_limit = binance_binancespot_fixapi_sbe_v1_2.quote_notional_limit_calculate.dissect(buffer, index, packet, parent)

  -- Effective Self Trade Prevention Mode: selfTradePreventionMode
  index, effective_self_trade_prevention_mode = binance_binancespot_fixapi_sbe_v1_2.effective_self_trade_prevention_mode.dissect(buffer, index, packet, parent)

  -- Execution Report Message Misc Fees Groups: Struct of 2 fields
  index, execution_report_message_misc_fees_groups = binance_binancespot_fixapi_sbe_v1_2.execution_report_message_misc_fees_groups.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Struct of 2 fields
  index, orig_cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Secondary Symbol: Struct of 2 fields
  index, secondary_symbol = binance_binancespot_fixapi_sbe_v1_2.secondary_symbol.dissect(buffer, index, packet, parent)

  -- Counter Symbol: Struct of 2 fields
  index, counter_symbol = binance_binancespot_fixapi_sbe_v1_2.counter_symbol.dissect(buffer, index, packet, parent)

  -- Error Text: Struct of 2 fields
  index, error_text = binance_binancespot_fixapi_sbe_v1_2.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.execution_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.execution_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.execution_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Report Ack Message

binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message = {}

-- Calculate size of: Execution Report Ack Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.order_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.list_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.exec_type.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_status.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.symbol.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_text.size(buffer, offset + index)

  return index
end

-- Display: Execution Report Ack Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Ack Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: ordId
  index, order_id = binance_binancespot_fixapi_sbe_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- List Id: ordListId
  index, list_id = binance_binancespot_fixapi_sbe_v1_2.list_id.dissect(buffer, index, packet, parent)

  -- Transact Time Optional: utcTimestampUs
  index, transact_time_optional = binance_binancespot_fixapi_sbe_v1_2.transact_time_optional.dissect(buffer, index, packet, parent)

  -- Exec Type: execType
  index, exec_type = binance_binancespot_fixapi_sbe_v1_2.exec_type.dissect(buffer, index, packet, parent)

  -- Ord Status: ordStatus
  index, ord_status = binance_binancespot_fixapi_sbe_v1_2.ord_status.dissect(buffer, index, packet, parent)

  -- Ord Rej Reason: ordRejReason
  index, ord_rej_reason = binance_binancespot_fixapi_sbe_v1_2.ord_rej_reason.dissect(buffer, index, packet, parent)

  -- Error Code Optional: int32
  index, error_code_optional = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Struct of 2 fields
  index, cl_ord_id = binance_binancespot_fixapi_sbe_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = binance_binancespot_fixapi_sbe_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Error Text: Struct of 2 fields
  index, error_text = binance_binancespot_fixapi_sbe_v1_2.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Ack Message
binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.execution_report_ack_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message

binance_binancespot_fixapi_sbe_v1_2.logout_message = {}

-- Calculate size of: Logout Message
binance_binancespot_fixapi_sbe_v1_2.logout_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.text.size(buffer, offset + index)

  return index
end

-- Display: Logout Message
binance_binancespot_fixapi_sbe_v1_2.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
binance_binancespot_fixapi_sbe_v1_2.logout_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Text: Struct of 2 fields
  index, text = binance_binancespot_fixapi_sbe_v1_2.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Message
binance_binancespot_fixapi_sbe_v1_2.logout_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.logout_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.logout_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.logout_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.logout_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ref Msg Type: RefMsgType data struct

binance_binancespot_fixapi_sbe_v1_2.ref_msg_type = {}

-- Calculate size of: Ref Msg Type
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.size

  local ref_msg_type_length = buffer(offset + 0, 1):uint()

  if ref_msg_type_length > 0 then
    -- Parse runtime size of: Ref Msg Type Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Ref Msg Type
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Ref Msg Type
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ref Msg Type Length: uint8
  index, ref_msg_type_length = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Ref Msg Type Data
  local ref_msg_type_data = nil

  local ref_msg_type_data_exists = ref_msg_type_length > 0

  if ref_msg_type_data_exists then

    -- Runtime Size Of: Ref Msg Type Data
    index, ref_msg_type_data = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type_data.dissect(buffer, index, packet, parent, ref_msg_type_length)
  end

  -- Composite value
  local ref_msg_type = ref_msg_type_data

  return index, ref_msg_type
end

-- Dissect: Ref Msg Type
binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.ref_msg_type, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject Message

binance_binancespot_fixapi_sbe_v1_2.reject_message = {}

-- Calculate size of: Reject Message
binance_binancespot_fixapi_sbe_v1_2.reject_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.error_code_optional.size

  index = index + binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.size(buffer, offset + index)

  index = index + binance_binancespot_fixapi_sbe_v1_2.text.size(buffer, offset + index)

  return index
end

-- Display: Reject Message
binance_binancespot_fixapi_sbe_v1_2.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
binance_binancespot_fixapi_sbe_v1_2.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ref Seq Num: uint32
  index, ref_seq_num = binance_binancespot_fixapi_sbe_v1_2.ref_seq_num.dissect(buffer, index, packet, parent)

  -- Ref Tag Id: uint32
  index, ref_tag_id = binance_binancespot_fixapi_sbe_v1_2.ref_tag_id.dissect(buffer, index, packet, parent)

  -- Session Reject Reason: sessionRejectReason
  index, session_reject_reason = binance_binancespot_fixapi_sbe_v1_2.session_reject_reason.dissect(buffer, index, packet, parent)

  -- Error Code Optional: int32
  index, error_code_optional = binance_binancespot_fixapi_sbe_v1_2.error_code_optional.dissect(buffer, index, packet, parent)

  -- Ref Msg Type: Struct of 2 fields
  index, ref_msg_type = binance_binancespot_fixapi_sbe_v1_2.ref_msg_type.dissect(buffer, index, packet, parent)

  -- Text: Struct of 2 fields
  index, text = binance_binancespot_fixapi_sbe_v1_2.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
binance_binancespot_fixapi_sbe_v1_2.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.reject_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Req Id: TestReqID data struct

binance_binancespot_fixapi_sbe_v1_2.test_req_id = {}

-- Calculate size of: Test Req Id
binance_binancespot_fixapi_sbe_v1_2.test_req_id.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.size

  local test_req_id_length = buffer(offset + 0, 1):uint()

  if test_req_id_length > 0 then
    -- Parse runtime size of: Test Req Id Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Test Req Id
binance_binancespot_fixapi_sbe_v1_2.test_req_id.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Test Req Id
binance_binancespot_fixapi_sbe_v1_2.test_req_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Test Req Id Length: uint8
  index, test_req_id_length = binance_binancespot_fixapi_sbe_v1_2.test_req_id_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Test Req Id Data
  local test_req_id_data = nil

  local test_req_id_data_exists = test_req_id_length > 0

  if test_req_id_data_exists then

    -- Runtime Size Of: Test Req Id Data
    index, test_req_id_data = binance_binancespot_fixapi_sbe_v1_2.test_req_id_data.dissect(buffer, index, packet, parent, test_req_id_length)
  end

  -- Composite value
  local test_req_id = test_req_id_data

  return index, test_req_id
end

-- Dissect: Test Req Id
binance_binancespot_fixapi_sbe_v1_2.test_req_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_req_id, buffer(offset, 0))
    local index, value = binance_binancespot_fixapi_sbe_v1_2.test_req_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.test_req_id.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.test_req_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Request Message

binance_binancespot_fixapi_sbe_v1_2.test_request_message = {}

-- Calculate size of: Test Request Message
binance_binancespot_fixapi_sbe_v1_2.test_request_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.test_req_id.size(buffer, offset + index)

  return index
end

-- Display: Test Request Message
binance_binancespot_fixapi_sbe_v1_2.test_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Request Message
binance_binancespot_fixapi_sbe_v1_2.test_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Test Req Id: Struct of 2 fields
  index, test_req_id = binance_binancespot_fixapi_sbe_v1_2.test_req_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Test Request Message
binance_binancespot_fixapi_sbe_v1_2.test_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.test_request_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.test_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.test_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.test_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message

binance_binancespot_fixapi_sbe_v1_2.heartbeat_message = {}

-- Calculate size of: Heartbeat Message
binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.size = function(buffer, offset)
  local index = 0

  index = index + binance_binancespot_fixapi_sbe_v1_2.test_req_id.size(buffer, offset + index)

  return index
end

-- Display: Heartbeat Message
binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Test Req Id: Struct of 2 fields
  index, test_req_id = binance_binancespot_fixapi_sbe_v1_2.test_req_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.heartbeat_message, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: FIX SBE message body

binance_binancespot_fixapi_sbe_v1_2.payload = {}

-- Dispatch: Payload
binance_binancespot_fixapi_sbe_v1_2.payload.dispatch = {
  [20001] = binance_binancespot_fixapi_sbe_v1_2.heartbeat_message.dissect,
  [20002] = binance_binancespot_fixapi_sbe_v1_2.test_request_message.dissect,
  [20003] = binance_binancespot_fixapi_sbe_v1_2.reject_message.dissect,
  [20004] = binance_binancespot_fixapi_sbe_v1_2.logout_message.dissect,
  [198] = binance_binancespot_fixapi_sbe_v1_2.execution_report_ack_message.dissect,
  [98] = binance_binancespot_fixapi_sbe_v1_2.execution_report_message.dissect,
  [96] = binance_binancespot_fixapi_sbe_v1_2.order_cancel_reject_message.dissect,
  [97] = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_and_new_order_single_message.dissect,
  [20008] = binance_binancespot_fixapi_sbe_v1_2.logon_message.dissect,
  [20009] = binance_binancespot_fixapi_sbe_v1_2.logon_ack_message.dissect,
  [99] = binance_binancespot_fixapi_sbe_v1_2.new_order_single_message.dissect,
  [100] = binance_binancespot_fixapi_sbe_v1_2.new_order_list_message.dissect,
  [101] = binance_binancespot_fixapi_sbe_v1_2.order_cancel_request_message.dissect,
  [102] = binance_binancespot_fixapi_sbe_v1_2.list_status_message.dissect,
  [103] = binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_request_message.dissect,
  [104] = binance_binancespot_fixapi_sbe_v1_2.order_mass_cancel_report_message.dissect,
  [105] = binance_binancespot_fixapi_sbe_v1_2.order_amend_keep_priority_request_message.dissect,
  [106] = binance_binancespot_fixapi_sbe_v1_2.order_amend_reject_message.dissect,
  [120] = binance_binancespot_fixapi_sbe_v1_2.limit_query_message.dissect,
  [121] = binance_binancespot_fixapi_sbe_v1_2.limit_response_message.dissect,
  [200] = binance_binancespot_fixapi_sbe_v1_2.instrument_list_request_message.dissect,
  [201] = binance_binancespot_fixapi_sbe_v1_2.instrument_list_message.dissect,
  [202] = binance_binancespot_fixapi_sbe_v1_2.market_data_request_message.dissect,
  [203] = binance_binancespot_fixapi_sbe_v1_2.market_data_request_reject_message.dissect,
  [204] = binance_binancespot_fixapi_sbe_v1_2.market_data_snapshot_message.dissect,
  [205] = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_trade_message.dissect,
  [206] = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_book_ticker_message.dissect,
  [207] = binance_binancespot_fixapi_sbe_v1_2.market_data_incremental_depth_message.dissect,
  [20100] = binance_binancespot_fixapi_sbe_v1_2.news_message.dissect,
}

-- Dissect: Payload
binance_binancespot_fixapi_sbe_v1_2.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = binance_binancespot_fixapi_sbe_v1_2.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Template ID and length of message root

binance_binancespot_fixapi_sbe_v1_2.message_header = {}

-- Size: Message Header
binance_binancespot_fixapi_sbe_v1_2.message_header.size =
  binance_binancespot_fixapi_sbe_v1_2.block_length.size + 
  binance_binancespot_fixapi_sbe_v1_2.template_id.size + 
  binance_binancespot_fixapi_sbe_v1_2.schema_id.size + 
  binance_binancespot_fixapi_sbe_v1_2.version.size + 
  binance_binancespot_fixapi_sbe_v1_2.seq_num.size + 
  binance_binancespot_fixapi_sbe_v1_2.sending_time.size

-- Display: Message Header
binance_binancespot_fixapi_sbe_v1_2.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
binance_binancespot_fixapi_sbe_v1_2.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = binance_binancespot_fixapi_sbe_v1_2.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = binance_binancespot_fixapi_sbe_v1_2.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = binance_binancespot_fixapi_sbe_v1_2.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = binance_binancespot_fixapi_sbe_v1_2.version.dissect(buffer, index, packet, parent)

  -- Seq Num: uint32
  index, seq_num = binance_binancespot_fixapi_sbe_v1_2.seq_num.dissect(buffer, index, packet, parent)

  -- Sending Time: utcTimestampUs
  index, sending_time = binance_binancespot_fixapi_sbe_v1_2.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
binance_binancespot_fixapi_sbe_v1_2.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.message_header, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Open Framing Header: Framing header so that FIX SBE servers and clients know the length of
-- each message

binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header = {}

-- Size: Simple Open Framing Header
binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.size =
  binance_binancespot_fixapi_sbe_v1_2.message_length.size + 
  binance_binancespot_fixapi_sbe_v1_2.encoding_type.size

-- Display: Simple Open Framing Header
binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Open Framing Header
binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: uint32
  index, message_length = binance_binancespot_fixapi_sbe_v1_2.message_length.dissect(buffer, index, packet, parent)

  -- Encoding Type: uint16
  index, encoding_type = binance_binancespot_fixapi_sbe_v1_2.encoding_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Open Framing Header
binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.simple_open_framing_header, buffer(offset, 0))
    local index = binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: One FIX SBE message: the unit the Tcp stream repeats

binance_binancespot_fixapi_sbe_v1_2.message = {}

-- Display: Message
binance_binancespot_fixapi_sbe_v1_2.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
binance_binancespot_fixapi_sbe_v1_2.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Simple Open Framing Header: Struct of 2 fields
  index, simple_open_framing_header = binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 6 fields
  index, message_header = binance_binancespot_fixapi_sbe_v1_2.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 18, 2):le_uint()

  -- Payload: Runtime Type with 29 branches
  index = binance_binancespot_fixapi_sbe_v1_2.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
binance_binancespot_fixapi_sbe_v1_2.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(binance_binancespot_fixapi_sbe_v1_2.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_binance_binancespot_fixapi_sbe_v1_2.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_binance_binancespot_fixapi_sbe_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = binance_binancespot_fixapi_sbe_v1_2.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(binance_binancespot_fixapi_sbe_v1_2.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_binance_binancespot_fixapi_sbe_v1_2.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_binance_binancespot_fixapi_sbe_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.size then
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

-- ***********************************************************************
-- Packet: Binance Spot FIX SBE messages carried by a Tcp segment

binance_binancespot_fixapi_sbe_v1_2.packet = {}

-- Verify required size of Tcp packet
binance_binancespot_fixapi_sbe_v1_2.packet.requiredsize = function(buffer)
  return buffer:len() >= binance_binancespot_fixapi_sbe_v1_2.simple_open_framing_header.size + binance_binancespot_fixapi_sbe_v1_2.message_header.size
end

-- Dissect Packet
binance_binancespot_fixapi_sbe_v1_2.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = binance_binancespot_fixapi_sbe_v1_2.conversation.data(packet)
  if not packet.visited then
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.exponent.frames[packet.number] = data.exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
    data.price_exponent.frames[packet.number] = data.price_exponent.last
    data.qty_exponent.frames[packet.number] = data.qty_exponent.last
  end
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.exponent.current = data.exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = data.price_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = data.qty_exponent.frames[packet.number]
  binance_binancespot_fixapi_sbe_v1_2.conversation.current = data

  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 6 then
      parent:add_proto_expert_info(omi_binance_binancespot_fixapi_sbe_v1_2.experts.message_length_too_small, "Message of "..size_of_message.." bytes ends inside its Simple Open Framing Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = binance_binancespot_fixapi_sbe_v1_2.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_binance_binancespot_fixapi_sbe_v1_2.init()
  binance_binancespot_fixapi_sbe_v1_2.price_exponent.current = nil
  binance_binancespot_fixapi_sbe_v1_2.qty_exponent.current = nil
  binance_binancespot_fixapi_sbe_v1_2.exponent.current = nil
  binance_binancespot_fixapi_sbe_v1_2.conversation.current = nil
  binance_binancespot_fixapi_sbe_v1_2.conversation.flows = {}
end

-- Dissector for Binance BinanceSpot FixApi Sbe 1.2
function omi_binance_binancespot_fixapi_sbe_v1_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_binance_binancespot_fixapi_sbe_v1_2.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_binance_binancespot_fixapi_sbe_v1_2, buffer(), omi_binance_binancespot_fixapi_sbe_v1_2.description, "("..buffer:len().." Bytes)")
  return binance_binancespot_fixapi_sbe_v1_2.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
binance_binancespot_fixapi_sbe_v1_2.packet.fingerprint = function(buffer)
  if buffer:len() < 10 then
    return false
  end

  local template_id = buffer(8, 2):le_uint()

  -- Heartbeat Message
  if template_id == 20001 then
    return true
  end

  -- Test Request Message
  if template_id == 20002 then
    return true
  end

  -- Reject Message
  if template_id == 20003 then
    return true
  end

  -- Logout Message
  if template_id == 20004 then
    return true
  end

  -- Execution Report Ack Message
  if template_id == 198 then
    return true
  end

  -- Execution Report Message
  if template_id == 98 then
    return true
  end

  -- Order Cancel Reject Message
  if template_id == 96 then
    return true
  end

  -- Order Cancel Request And New Order Single Message
  if template_id == 97 then
    return true
  end

  -- Logon Message
  if template_id == 20008 then
    return true
  end

  -- Logon Ack Message
  if template_id == 20009 then
    return true
  end

  -- New Order Single Message
  if template_id == 99 then
    return true
  end

  -- New Order List Message
  if template_id == 100 then
    return true
  end

  -- Order Cancel Request Message
  if template_id == 101 then
    return true
  end

  -- List Status Message
  if template_id == 102 then
    return true
  end

  -- Order Mass Cancel Request Message
  if template_id == 103 then
    return true
  end

  -- Order Mass Cancel Report Message
  if template_id == 104 then
    return true
  end

  -- Order Amend Keep Priority Request Message
  if template_id == 105 then
    return true
  end

  -- Order Amend Reject Message
  if template_id == 106 then
    return true
  end

  -- Limit Query Message
  if template_id == 120 then
    return true
  end

  -- Limit Response Message
  if template_id == 121 then
    return true
  end

  -- Instrument List Request Message
  if template_id == 200 then
    return true
  end

  -- Instrument List Message
  if template_id == 201 then
    return true
  end

  -- Market Data Request Message
  if template_id == 202 then
    return true
  end

  -- Market Data Request Reject Message
  if template_id == 203 then
    return true
  end

  -- Market Data Snapshot Message
  if template_id == 204 then
    return true
  end

  -- Market Data Incremental Trade Message
  if template_id == 205 then
    return true
  end

  -- Market Data Incremental Book Ticker Message
  if template_id == 206 then
    return true
  end

  -- Market Data Incremental Depth Message
  if template_id == 207 then
    return true
  end

  -- News Message
  if template_id == 20100 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
binance_binancespot_fixapi_sbe_v1_2.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 10 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(10, 2):le_uint()

  if value == 1 then
    return true
  end

  return false
end

-- Verify Version Field
binance_binancespot_fixapi_sbe_v1_2.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 12 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(12, 2):le_uint()

  if value == 2 then
    return true
  end

  return false
end

-- Dissector Heuristic for Binance BinanceSpot FixApi Sbe 1.2 (Tcp)
local function omi_binance_binancespot_fixapi_sbe_v1_2_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not binance_binancespot_fixapi_sbe_v1_2.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not binance_binancespot_fixapi_sbe_v1_2.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not binance_binancespot_fixapi_sbe_v1_2.version.verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not binance_binancespot_fixapi_sbe_v1_2.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_binance_binancespot_fixapi_sbe_v1_2
  omi_binance_binancespot_fixapi_sbe_v1_2.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Binance BinanceSpot FixApi Sbe 1.2
omi_binance_binancespot_fixapi_sbe_v1_2:register_heuristic("tcp", omi_binance_binancespot_fixapi_sbe_v1_2_tcp_heuristic)

-- Register Binance BinanceSpot FixApi Sbe 1.2 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_binance_binancespot_fixapi_sbe_v1_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Binance
--   Version: 1.2
--   Date: Wednesday, November 11, 2026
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
