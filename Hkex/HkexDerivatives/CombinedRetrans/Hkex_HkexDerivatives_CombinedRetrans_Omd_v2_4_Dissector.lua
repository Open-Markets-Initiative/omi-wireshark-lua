-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Hkex HkexDerivatives CombinedRetrans Omd 2.4 Protocol
local omi_hkex_hkexderivatives_combinedretrans_omd_v2_4 = Proto("Omi.Hkex.HkexDerivatives.CombinedRetrans.Omd.v2.4", "Hkex HkexDerivatives CombinedRetrans Omd 2.4")

-- Protocol table
local hkex_hkexderivatives_combinedretrans_omd_v2_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Hkex HkexDerivatives CombinedRetrans Omd 2.4 Fields
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.actual_start_date = ProtoField.new("Actual Start Date", "hkex.hkexderivatives.combinedretrans.omd.v2.4.actualstartdate", ftypes.STRING, nil, nil, nil, "UTC Start Date")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.actual_start_time = ProtoField.new("Actual Start Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.actualstarttime", ftypes.STRING, nil, nil, nil, "UTC Start Time")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_imp_quantity = ProtoField.new("Aggregate Imp Quantity", "hkex.hkexderivatives.combinedretrans.omd.v2.4.aggregateimpquantity", ftypes.UINT32, nil, nil, nil, "Aggregated implied quantity at this Price Level")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_quantity = ProtoField.new("Aggregate Quantity", "hkex.hkexderivatives.combinedretrans.omd.v2.4.aggregatequantity", ftypes.UINT32, nil, nil, nil, "Aggregated quantity of normal order at this Price Level")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.alert_id = ProtoField.new("Alert Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.alertid", ftypes.UINT64, nil, nil, nil, "The reference ID for this alert, unique for any given day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.amendment_execution_time_utc = ProtoField.new("Amendment Execution Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.amendmentexecutiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time of the trade amendment execution. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.amendment_execution_time = ProtoField.new("Amendment Execution Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.amendmentexecutiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time of the trade amendment execution. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.base_currency = ProtoField.new("Base Currency", "hkex.hkexderivatives.combinedretrans.omd.v2.4.basecurrency", ftypes.STRING, nil, nil, nil, "Defines the trading currency")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v2.4.beginseqnum", ftypes.UINT32, nil, nil, nil, "Beginning of sequence")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.bid_ask_flag = ProtoField.new("Bid Ask Flag", "hkex.hkexderivatives.combinedretrans.omd.v2.4.bidaskflag", ftypes.UINT8, nil, nil, nil, "Indicates if the quote request is for a Bid or Ask or both")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.block_trade_turnover = ProtoField.new("Block Trade Turnover", "hkex.hkexderivatives.combinedretrans.omd.v2.4.blocktradeturnover", ftypes.UINT64, nil, nil, nil, "Total turnover of block trades for the respective Session")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.book_entry = ProtoField.new("Book Entry", "hkex.hkexderivatives.combinedretrans.omd.v2.4.bookentry", ftypes.STRING, nil, nil, nil, "The aggregate order book is sent whenever there is a orderbook change")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.book_entry_side = ProtoField.new("Book Entry Side", "hkex.hkexderivatives.combinedretrans.omd.v2.4.bookentryside", ftypes.UINT8, nil, nil, nil, "Side of the order")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.business_time_utc = ProtoField.new("Business Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.businesstime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction time. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond. Null means N/A.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.business_time = ProtoField.new("Business Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.businesstime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction time. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond. Null means N/A.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.ca_created = ProtoField.new("Ca Created", "hkex.hkexderivatives.combinedretrans.omd.v2.4.cacreated", ftypes.STRING, nil, nil, nil, "Whether it is created by Capital Adjustment (CA) process")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_price = ProtoField.new("Calculated Opening Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.calculatedopeningprice", ftypes.INT64)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_quantity = ProtoField.new("Calculated Opening Quantity", "hkex.hkexderivatives.combinedretrans.omd.v2.4.calculatedopeningquantity", ftypes.UINT64, nil, nil, nil, "Shows the quantity available at Calculated Opening Price")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.channel_id = ProtoField.new("Channel Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.channelid", ftypes.UINT16, nil, nil, nil, "Multicast Channel ID to which")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.combo_orderbook_id = ProtoField.new("Combo Orderbook Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.comboorderbookid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies a combination instrument")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.combo_trade = ProtoField.new("Combo Trade", "hkex.hkexderivatives.combinedretrans.omd.v2.4.combotrade", ftypes.UINT8, nil, nil, nil, "Indicates whether the trade is involved in a combo trade execution.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_code = ProtoField.new("Commodity Code", "hkex.hkexderivatives.combinedretrans.omd.v2.4.commoditycode", ftypes.UINT32, nil, nil, nil, "Numerical identifier of the Underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_id = ProtoField.new("Commodity Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.commodityid", ftypes.STRING, nil, nil, nil, "Commodity ID of the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_name = ProtoField.new("Commodity Name", "hkex.hkexderivatives.combinedretrans.omd.v2.4.commodityname", ftypes.STRING, nil, nil, nil, "Descriptive Name of the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.compression_mode = ProtoField.new("Compression Mode", "hkex.hkexderivatives.combinedretrans.omd.v2.4.compressionmode", ftypes.UINT8, nil, nil, nil, "Indicates if compression is applied on messages in the packet")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.content = ProtoField.new("Content", "hkex.hkexderivatives.combinedretrans.omd.v2.4.content", ftypes.BYTES, nil, nil, nil, "Market Alert Content")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.contract_size = ProtoField.new("Contract Size", "hkex.hkexderivatives.combinedretrans.omd.v2.4.contractsize", ftypes.UINT32, nil, nil, nil, "Number of Underlying entities per contract")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_end_time_utc = ProtoField.new("Cooling Off End Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.coolingoffendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the cooling off period ends (UTC timestamp)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_end_time = ProtoField.new("Cooling Off End Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.coolingoffendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the cooling off period ends (UTC timestamp)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_start_time_utc = ProtoField.new("Cooling Off Start Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.coolingoffstarttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the cooling off period starts (UTC timestamp)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_start_time = ProtoField.new("Cooling Off Start Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.coolingoffstarttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the cooling off period starts (UTC timestamp)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_first_trading_utc = ProtoField.new("Date Time First Trading", "hkex.hkexderivatives.combinedretrans.omd.v2.4.datetimefirsttrading.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The first trading time of the instrument in UTC timestamp (nanoseconds since 1970)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_first_trading = ProtoField.new("Date Time First Trading", "hkex.hkexderivatives.combinedretrans.omd.v2.4.datetimefirsttrading", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The first trading time of the instrument in UTC timestamp (nanoseconds since 1970)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_last_trading_utc = ProtoField.new("Date Time Last Trading", "hkex.hkexderivatives.combinedretrans.omd.v2.4.datetimelasttrading.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The last trading time of the instrument in UTC timestamp (nanoseconds since 1970)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_last_trading = ProtoField.new("Date Time Last Trading", "hkex.hkexderivatives.combinedretrans.omd.v2.4.datetimelasttrading", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The last trading time of the instrument in UTC timestamp (nanoseconds since 1970)")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.day_indicator = ProtoField.new("Day Indicator", "hkex.hkexderivatives.combinedretrans.omd.v2.4.dayindicator", ftypes.UINT16, nil, nil, nil, "Session indicator used to distinguish between the previous and current business days for Settlement, GrossOI and NetOI")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_contract_size = ProtoField.new("Decimal In Contract Size", "hkex.hkexderivatives.combinedretrans.omd.v2.4.decimalincontractsize", ftypes.UINT8, nil, nil, nil, "Implicit decimals in Contract Size and Price Quotation Factor")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_price = ProtoField.new("Decimal In Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.decimalinprice", ftypes.UINT8, nil, nil, nil, "Number of implicit decimals in Price fields and Tick Size")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_strike_price = ProtoField.new("Decimal In Strike Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.decimalinstrikeprice", ftypes.UINT8, nil, nil, nil, "Number of implicit decimals in the Strike Price")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_underlying_price = ProtoField.new("Decimal In Underlying Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.decimalinunderlyingprice", ftypes.UINT8, nil, nil, nil, "Number of implicit decimals in the underlying price")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.dr_status = ProtoField.new("Dr Status", "hkex.hkexderivatives.combinedretrans.omd.v2.4.drstatus", ftypes.UINT32, nil, nil, nil, "Status during site failover")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.effective_last_trading_date = ProtoField.new("Effective Last Trading Date", "hkex.hkexderivatives.combinedretrans.omd.v2.4.effectivelasttradingdate", ftypes.UINT32, nil, nil, nil, "Sets the effective last trading date")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.effective_tomorrow = ProtoField.new("Effective Tomorrow", "hkex.hkexderivatives.combinedretrans.omd.v2.4.effectivetomorrow", ftypes.UINT8, nil, nil, nil, "Declaration for instrument to be traded the next day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.end_seq_num = ProtoField.new("End Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v2.4.endseqnum", ftypes.UINT32, nil, nil, nil, "Message sequence number of")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.exchange = ProtoField.new("Exchange", "hkex.hkexderivatives.combinedretrans.omd.v2.4.exchange", ftypes.UINT16, nil, nil, nil, "Exchange Identifier")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_1 = ProtoField.new("Filler 1", "hkex.hkexderivatives.combinedretrans.omd.v2.4.filler1", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_2 = ProtoField.new("Filler 2", "hkex.hkexderivatives.combinedretrans.omd.v2.4.filler2", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_3 = ProtoField.new("Filler 3", "hkex.hkexderivatives.combinedretrans.omd.v2.4.filler3", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_4 = ProtoField.new("Filler 4", "hkex.hkexderivatives.combinedretrans.omd.v2.4.filler4", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_6 = ProtoField.new("Filler 6", "hkex.hkexderivatives.combinedretrans.omd.v2.4.filler6", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_7 = ProtoField.new("Filler 7", "hkex.hkexderivatives.combinedretrans.omd.v2.4.filler7", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_8 = ProtoField.new("Filler 8", "hkex.hkexderivatives.combinedretrans.omd.v2.4.filler8", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.financial_product = ProtoField.new("Financial Product", "hkex.hkexderivatives.combinedretrans.omd.v2.4.financialproduct", ftypes.STRING)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.gross_oi = ProtoField.new("Gross Oi", "hkex.hkexderivatives.combinedretrans.omd.v2.4.grossoi", ftypes.INT32, nil, nil, nil, "If DayIndicator = 1, Gross Open Interest right before the start of the current business day; if DayIndicator = 0, Gross Open Interest up to the close of the T session of the current business day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.header = ProtoField.new("Header", "hkex.hkexderivatives.combinedretrans.omd.v2.4.header", ftypes.BYTES, nil, nil, nil, "Header. In the case of multiple fragments, this field is only populated in the first fragment.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.high_price = ProtoField.new("High Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.highprice", ftypes.INT64, nil, nil, nil, "Highest price of normal trades in the session")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_price = ProtoField.new("Implied Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.impliedprice", ftypes.INT64, nil, nil, nil, "Implied Price. Decimal places determined from Class Definition field “DecimalInPrice”. Null means N/A")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_quantity = ProtoField.new("Implied Quantity", "hkex.hkexderivatives.combinedretrans.omd.v2.4.impliedquantity", ftypes.UINT64, nil, nil, nil, "Aggregated Implied Quantity at Implied Price")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_volatility = ProtoField.new("Implied Volatility", "hkex.hkexderivatives.combinedretrans.omd.v2.4.impliedvolatility", ftypes.DOUBLE, nil, nil, nil, "Implied Volatility. 4 implied decimal places")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.info_type = ProtoField.new("Info Type", "hkex.hkexderivatives.combinedretrans.omd.v2.4.infotype", ftypes.UINT8, nil, nil, nil, "Information Type")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_id = ProtoField.new("Instrument Class Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentclassid", ftypes.STRING, nil, nil, nil, "The ASCII representation of the instrument class")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_key = ProtoField.new("Instrument Class Key", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentclasskey", ftypes.UINT32, nil, nil, nil, "A short-cut key of the Instrument Class")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_name = ProtoField.new("Instrument Class Name", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentclassname", ftypes.STRING, nil, nil, nil, "The full ASCII representation")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_contract_size = ProtoField.new("Instrument Contract Size", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentcontractsize", ftypes.UINT32, nil, nil, nil, "Number of Underlying entities per contract")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_definition_status_code = ProtoField.new("Instrument Definition Status Code", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentdefinitionstatuscode", ftypes.UINT8, nil, nil, nil, "The actual status of the instrument at start of the day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_group = ProtoField.new("Instrument Group", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentgroup", ftypes.UINT16)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_price_quotation_factor = ProtoField.new("Instrument Price Quotation Factor", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentpricequotationfactor", ftypes.UINT32, nil, nil, nil, "Implies the contracted value of the product")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_status_code = ProtoField.new("Instrument Status Code", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentstatuscode", ftypes.UINT8, nil, nil, nil, "The actual status of the instrument at start of the day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.isin_code = ProtoField.new("Isin Code", "hkex.hkexderivatives.combinedretrans.omd.v2.4.isincode", ftypes.STRING, nil, nil, nil, "International Securities Identification Number. Null If Not Available")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_fragment = ProtoField.new("Last Fragment", "hkex.hkexderivatives.combinedretrans.omd.v2.4.lastfragment", ftypes.STRING, nil, nil, nil, "Indicates whether this message is the last in a sequence of messages.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_price = ProtoField.new("Last Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.lastprice", ftypes.INT64, nil, nil, nil, "Last Traded Price")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_seq_num = ProtoField.new("Last Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v2.4.lastseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number with which")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_trading_date = ProtoField.new("Last Trading Date", "hkex.hkexderivatives.combinedretrans.omd.v2.4.lasttradingdate", ftypes.UINT32, nil, nil, nil, "Last trading date of the instrument")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.leg_orderbook_id = ProtoField.new("Leg Orderbook Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.legorderbookid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies a leg instrument")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.leg_ratio = ProtoField.new("Leg Ratio", "hkex.hkexderivatives.combinedretrans.omd.v2.4.legratio", ftypes.INT32, nil, nil, nil, "Relative numbers of bid and ask contracts between legs")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.leg_side = ProtoField.new("Leg Side", "hkex.hkexderivatives.combinedretrans.omd.v2.4.legside", ftypes.UINT8, nil, nil, nil, "Identifies the leg side within the combination")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.lot_type = ProtoField.new("Lot Type", "hkex.hkexderivatives.combinedretrans.omd.v2.4.lottype", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.low_price = ProtoField.new("Low Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.lowprice", ftypes.INT64, nil, nil, nil, "Lowest price of normal trades in the session")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.market = ProtoField.new("Market", "hkex.hkexderivatives.combinedretrans.omd.v2.4.market", ftypes.UINT16, nil, nil, nil, "Market Code")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.match_type = ProtoField.new("Match Type", "hkex.hkexderivatives.combinedretrans.omd.v2.4.matchtype", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.message_buffer = ProtoField.new("Message Buffer", "hkex.hkexderivatives.combinedretrans.omd.v2.4.messagebuffer", ftypes.STRING, nil, nil, nil, "The packet's message area: the messages it counts, or one ZliB block holding them")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.modifier = ProtoField.new("Modifier", "hkex.hkexderivatives.combinedretrans.omd.v2.4.modifier", ftypes.UINT8, nil, nil, nil, "Value is incremented by one each time the instrument is involved in an issue, split, etc")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_count = ProtoField.new("Msg Count", "hkex.hkexderivatives.combinedretrans.omd.v2.4.msgcount", ftypes.UINT8, nil, nil, nil, "Number of messages included in the packet")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_size = ProtoField.new("Msg Size", "hkex.hkexderivatives.combinedretrans.omd.v2.4.msgsize", ftypes.UINT16, nil, nil, nil, "Length of the message")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_type = ProtoField.new("Msg Type", "hkex.hkexderivatives.combinedretrans.omd.v2.4.msgtype", ftypes.UINT16, nil, nil, nil, "Code identifying this message type")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.net_oi = ProtoField.new("Net Oi", "hkex.hkexderivatives.combinedretrans.omd.v2.4.netoi", ftypes.INT32, nil, nil, nil, "If DayIndicator = 1, Net Open Interest right before the start of the current business day; if DayIndicator = 0, Net Open Interest up to the close of the T session of the current business day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.new_seq_no = ProtoField.new("New Seq No", "hkex.hkexderivatives.combinedretrans.omd.v2.4.newseqno", ftypes.UINT32, nil, nil, nil, "New sequence number")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.no_entries = ProtoField.new("No Entries", "hkex.hkexderivatives.combinedretrans.omd.v2.4.noentries", ftypes.UINT8, nil, nil, nil, "Number of book entries within the message")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.noof_lines = ProtoField.new("Noof Lines", "hkex.hkexderivatives.combinedretrans.omd.v2.4.nooflines", ftypes.UINT8, nil, nil, nil, "Maximum 3 lines")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.number_of_legs = ProtoField.new("Number Of Legs", "hkex.hkexderivatives.combinedretrans.omd.v2.4.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the instrument")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.number_of_orders = ProtoField.new("Number Of Orders", "hkex.hkexderivatives.combinedretrans.omd.v2.4.numberoforders", ftypes.UINT16, nil, nil, nil, "Number of normal orders; 0 when only implied quantity is presented, but no normal order, at this Price Level")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.open_price = ProtoField.new("Open Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.openprice", ftypes.INT64, nil, nil, nil, "Price of the first committed Trade in the instrument during the respective Session")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.order_book_position = ProtoField.new("Order Book Position", "hkex.hkexderivatives.combinedretrans.omd.v2.4.orderbookposition", ftypes.UINT32, nil, nil, nil, "Order rank information for the order position within the order book")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.order_id = ProtoField.new("Order Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier per instrument and side for each order")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.order_type = ProtoField.new("Order Type", "hkex.hkexderivatives.combinedretrans.omd.v2.4.ordertype", ftypes.UINT8, nil, nil, nil, "Additional order attributes")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.orderbook_id = ProtoField.new("Orderbook Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.orderbookid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies an instrument available for trading")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.pkt_size = ProtoField.new("Pkt Size", "hkex.hkexderivatives.combinedretrans.omd.v2.4.pktsize", ftypes.UINT16, nil, nil, nil, "Size of the packet including this field")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.planned_start_date = ProtoField.new("Planned Start Date", "hkex.hkexderivatives.combinedretrans.omd.v2.4.plannedstartdate", ftypes.STRING, nil, nil, nil, "UTC next planned Date")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.planned_start_time = ProtoField.new("Planned Start Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.plannedstarttime", ftypes.STRING, nil, nil, nil, "UTC next planned time")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price = ProtoField.new("Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.price", ftypes.INT64, nil, nil, nil, "Price. Decimal places determined from Class Definition field DecimalInPrice. Null means N/A.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price_level = ProtoField.new("Price Level", "hkex.hkexderivatives.combinedretrans.omd.v2.4.pricelevel", ftypes.UINT8, nil, nil, nil, "Indicates the price level (within top 10) of the information carried in the message")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price_quotation_factor = ProtoField.new("Price Quotation Factor", "hkex.hkexderivatives.combinedretrans.omd.v2.4.pricequotationfactor", ftypes.UINT32, nil, nil, nil, "Implies the contracted value of the product")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.priority = ProtoField.new("Priority", "hkex.hkexderivatives.combinedretrans.omd.v2.4.priority", ftypes.STRING)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.put_or_call = ProtoField.new("Put Or Call", "hkex.hkexderivatives.combinedretrans.omd.v2.4.putorcall", ftypes.UINT8, nil, nil, nil, "Identifies whether the series is a put or call type")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.quantity = ProtoField.new("Quantity", "hkex.hkexderivatives.combinedretrans.omd.v2.4.quantity", ftypes.UINT32, nil, nil, nil, "Number of contracts")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.quote_quantity = ProtoField.new("Quote Quantity", "hkex.hkexderivatives.combinedretrans.omd.v2.4.quotequantity", ftypes.INT32, nil, nil, nil, "Quantity")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.retrans_status = ProtoField.new("Retrans Status", "hkex.hkexderivatives.combinedretrans.omd.v2.4.retransstatus", ftypes.UINT8, nil, nil, nil, "Status of the Retransmission response")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.send_time_utc = ProtoField.new("Send Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.send_time = ProtoField.new("Send Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.seq_num = ProtoField.new("Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v2.4.seqnum", ftypes.UINT32, nil, nil, nil, "Sequence number field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.session = ProtoField.new("Session", "hkex.hkexderivatives.combinedretrans.omd.v2.4.session", ftypes.UINT8, nil, nil, nil, "Session indicator used to distinguish between the T and T+1 sessions")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.session_status = ProtoField.new("Session Status", "hkex.hkexderivatives.combinedretrans.omd.v2.4.sessionstatus", ftypes.UINT8, nil, nil, nil, "Status of the session")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.settlement_currency_id = ProtoField.new("Settlement Currency Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.settlementcurrencyid", ftypes.STRING, nil, nil, nil, "Full descriptive name of the Settlement Currency")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.settlement_price = ProtoField.new("Settlement Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.settlementprice", ftypes.INT64, nil, nil, nil, "If DayIndicator = 1, Settlement Price determined after the T session of the previous business day; if DayIndicator = 0, Settlement Price determined after the T session of the current business day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.side = ProtoField.new("Side", "hkex.hkexderivatives.combinedretrans.omd.v2.4.side", ftypes.UINT8, nil, nil, nil, "Side of the order")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.source = ProtoField.new("Source", "hkex.hkexderivatives.combinedretrans.omd.v2.4.source", ftypes.STRING, nil, nil, nil, "Source ID for this alert message")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.state = ProtoField.new("State", "hkex.hkexderivatives.combinedretrans.omd.v2.4.state", ftypes.UINT16, nil, nil, nil, "Numeric identification of the State Type")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.state_level = ProtoField.new("State Level", "hkex.hkexderivatives.combinedretrans.omd.v2.4.statelevel", ftypes.STRING, nil, nil, nil, "Indicates the level which a state applies to")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.statistics_update = ProtoField.new("Statistics Update", "hkex.hkexderivatives.combinedretrans.omd.v2.4.statisticsupdate", ftypes.UINT8, nil, nil, nil, "Statistics update indicator.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.strike_price = ProtoField.new("Strike Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.strikeprice", ftypes.INT64, nil, nil, nil, "Price at which a specific options instrument can be exercised")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.suspended = ProtoField.new("Suspended", "hkex.hkexderivatives.combinedretrans.omd.v2.4.suspended", ftypes.STRING, nil, nil, nil, "Defines if the commodity or instrument class is suspended or not")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.suspension_indicator = ProtoField.new("Suspension Indicator", "hkex.hkexderivatives.combinedretrans.omd.v2.4.suspensionindicator", ftypes.UINT8, nil, nil, nil, "Indicates if the instrument is suspended or not")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.symbol = ProtoField.new("Symbol", "hkex.hkexderivatives.combinedretrans.omd.v2.4.symbol", ftypes.STRING)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.thm_status = ProtoField.new("Thm Status", "hkex.hkexderivatives.combinedretrans.omd.v2.4.thmstatus", ftypes.UINT8, nil, nil, nil, "Status of the THM")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.tick_size = ProtoField.new("Tick Size", "hkex.hkexderivatives.combinedretrans.omd.v2.4.ticksize", ftypes.INT64, nil, nil, nil, "Minimum Fluctuation of the product")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.tradable = ProtoField.new("Tradable", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradable", ftypes.UINT8, nil, nil, nil, "Defines if the instrument is a tradable instrument")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_id = ProtoField.new("Trade Id", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradeid", ftypes.UINT64, nil, nil, nil, "Unique trade identification.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_state = ProtoField.new("Trade State", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradestate", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_subtype = ProtoField.new("Trade Subtype", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradesubtype", ftypes.UINT8, nil, nil, nil, "The condition in which a trade was executed.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_time_utc = ProtoField.new("Trade Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time of the trade. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_time = ProtoField.new("Trade Time", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time of the trade. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to nearest microsecond.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_type = ProtoField.new("Trade Type", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradetype", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trading_session = ProtoField.new("Trading Session", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradingsession", ftypes.UINT8, nil, nil, nil, "Business Trading State")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.turnover = ProtoField.new("Turnover", "hkex.hkexderivatives.combinedretrans.omd.v2.4.turnover", ftypes.UINT64, nil, nil, nil, "Cumulative turnover for the respective Session")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.underlying_code = ProtoField.new("Underlying Code", "hkex.hkexderivatives.combinedretrans.omd.v2.4.underlyingcode", ftypes.STRING, nil, nil, nil, "Underlying Code of the Commodity")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.underlying_source = ProtoField.new("Underlying Source", "hkex.hkexderivatives.combinedretrans.omd.v2.4.underlyingsource", ftypes.STRING, nil, nil, nil, "Underlying Code Reference source")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.underlying_type = ProtoField.new("Underlying Type", "hkex.hkexderivatives.combinedretrans.omd.v2.4.underlyingtype", ftypes.STRING, nil, nil, nil, "Type of the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.update_action = ProtoField.new("Update Action", "hkex.hkexderivatives.combinedretrans.omd.v2.4.updateaction", ftypes.UINT8, nil, nil, nil, "Type of market data update action")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.username = ProtoField.new("Username", "hkex.hkexderivatives.combinedretrans.omd.v2.4.username", ftypes.STRING, nil, nil, nil, "Username to log on, padded")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_flag = ProtoField.new("Vcm Flag", "hkex.hkexderivatives.combinedretrans.omd.v2.4.vcmflag", ftypes.UINT8, nil, nil, nil, "Indicate whether Volatility Control Mechanism (VCM) is applicable")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_lower_price = ProtoField.new("Vcm Lower Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.vcmlowerprice", ftypes.INT64, nil, nil, nil, "Lower price in the price band allowed during the cooling off period")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_reference_price = ProtoField.new("Vcm Reference Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.vcmreferenceprice", ftypes.INT64, nil, nil, nil, "Reference Price")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_upper_price = ProtoField.new("Vcm Upper Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.vcmupperprice", ftypes.INT64, nil, nil, nil, "Upper price in the price band allowed during the cooling off period")

-- Hkex HkexDerivatives CombinedRetrans Omd 2.4 Framing
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.message = ProtoField.new("Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.message", ftypes.STRING)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_header = ProtoField.new("Msg Header", "hkex.hkexderivatives.combinedretrans.omd.v2.4.msgheader", ftypes.STRING, nil, nil, nil, "Omd message header")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.packet = ProtoField.new("Packet", "hkex.hkexderivatives.combinedretrans.omd.v2.4.packet", ftypes.STRING, nil, nil, nil, "Omd Tcp Packet")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.packet_header = ProtoField.new("Packet Header", "hkex.hkexderivatives.combinedretrans.omd.v2.4.packetheader", ftypes.STRING, nil, nil, nil, "Omd packet header (byte-identical to the Udp form; SeqNum and SendTime set to 0 on Tcp per §3.5)")

-- Hkex HkexDerivatives CombinedRetrans 2.4 Application Messages
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.add_order = ProtoField.new("Add Order", "hkex.hkexderivatives.combinedretrans.omd.v2.4.addorder", ftypes.STRING, nil, nil, nil, "Generated when a new normal order is inserted into the order book.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_implied_quantity = ProtoField.new("Aggregate Implied Quantity", "hkex.hkexderivatives.combinedretrans.omd.v2.4.aggregateimpliedquantity", ftypes.STRING, nil, nil, nil, "Generated whenever there is an update on implied order at the given implied price.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_order_book_update_message = ProtoField.new("Aggregate Order Book Update Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.aggregateorderbookupdatemessage", ftypes.STRING, nil, nil, nil, "The aggregate order book is sent whenever there is a orderbook change")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_price_message = ProtoField.new("Calculated Opening Price Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.calculatedopeningpricemessage", ftypes.STRING, nil, nil, nil, "The Calculated Opening Price (COP) message indicates an instrument's theoretical opening price during the pre-opening phases of the market prior to an auction")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.class_definition = ProtoField.new("Class Definition", "hkex.hkexderivatives.combinedretrans.omd.v2.4.classdefinition", ftypes.STRING, nil, nil, nil, "Describes individual instrument classes available from the OMD-D system.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.combination_definition = ProtoField.new("Combination Definition", "hkex.hkexderivatives.combinedretrans.omd.v2.4.combinationdefinition", ftypes.STRING, nil, nil, nil, "Describes the composition of a combination instrument.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_and_class_status = ProtoField.new("Commodity And Class Status", "hkex.hkexderivatives.combinedretrans.omd.v2.4.commodityandclassstatus", ftypes.STRING, nil, nil, nil, "Generated whenever a commodity and / or instrument class status changes.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_definition = ProtoField.new("Commodity Definition", "hkex.hkexderivatives.combinedretrans.omd.v2.4.commoditydefinition", ftypes.STRING, nil, nil, nil, "Describes individual commodities available from the OMD-D system")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.delete_order = ProtoField.new("Delete Order", "hkex.hkexderivatives.combinedretrans.omd.v2.4.deleteorder", ftypes.STRING, nil, nil, nil, "Generated when an existing normal order identified by OrderBookID, OrderID and Side is deleted.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.disaster_recovery_signal_message = ProtoField.new("Disaster Recovery Signal Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.disasterrecoverysignalmessage", ftypes.STRING, nil, nil, nil, "The Disaster Recovery Signal message is sent on a dedicated multicast channel whenever a site failover scenario is triggered")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_volatility_message = ProtoField.new("Implied Volatility Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.impliedvolatilitymessage", ftypes.STRING, nil, nil, nil, "Contains implied volitility")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_definition = ProtoField.new("Instrument Definition", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentdefinition", ftypes.STRING, nil, nil, nil, "Describes instrument static data.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_status = ProtoField.new("Instrument Status", "hkex.hkexderivatives.combinedretrans.omd.v2.4.instrumentstatus", ftypes.STRING, nil, nil, nil, "Generated whenever there is a change to suspension indicator or instrument status.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.logon = ProtoField.new("Logon", "hkex.hkexderivatives.combinedretrans.omd.v2.4.logon", ftypes.STRING)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.logon_response = ProtoField.new("Logon Response", "hkex.hkexderivatives.combinedretrans.omd.v2.4.logonresponse", ftypes.STRING, nil, nil, nil, "LogonResponse")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.market_alert_message = ProtoField.new("Market Alert Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.marketalertmessage", ftypes.STRING, nil, nil, nil, "The Market Alert message is generated periodically to relay market announcements and alerts.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.market_status = ProtoField.new("Market Status", "hkex.hkexderivatives.combinedretrans.omd.v2.4.marketstatus", ftypes.STRING, nil, nil, nil, "Indicates the state of the Market, Instrument Type, or Class.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.modify_order = ProtoField.new("Modify Order", "hkex.hkexderivatives.combinedretrans.omd.v2.4.modifyorder", ftypes.STRING, nil, nil, nil, "Generated when an existing normal order identified by the OrderID is modified.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.open_interest_message = ProtoField.new("Open Interest Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.openinterestmessage", ftypes.STRING, nil, nil, nil, "Issued to show the Previous Day settlement price and open interest")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.orderbook_clear_message = ProtoField.new("Orderbook Clear Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "The Orderbook Clear message is used to inform clients that all existing orders should be removed from both the bid and ask sides of the specified orderbook")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.quote_request = ProtoField.new("Quote Request", "hkex.hkexderivatives.combinedretrans.omd.v2.4.quoterequest", ftypes.STRING, nil, nil, nil, "The Quote Request message is generated whenever market participants request a new quotation")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.refresh_complete = ProtoField.new("Refresh Complete", "hkex.hkexderivatives.combinedretrans.omd.v2.4.refreshcomplete", ftypes.STRING, nil, nil, nil, "RefreshComplete")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.retransmission_request = ProtoField.new("Retransmission Request", "hkex.hkexderivatives.combinedretrans.omd.v2.4.retransmissionrequest", ftypes.STRING, nil, nil, nil, "RetransmissionRequest")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.retransmission_response = ProtoField.new("Retransmission Response", "hkex.hkexderivatives.combinedretrans.omd.v2.4.retransmissionresponse", ftypes.STRING, nil, nil, nil, "RetransmissionResponse")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.sequence_reset = ProtoField.new("Sequence Reset", "hkex.hkexderivatives.combinedretrans.omd.v2.4.sequencereset", ftypes.STRING, nil, nil, nil, "The Sequence Reset message is sent on each multicast channel at start of day")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.thm_trigger = ProtoField.new("Thm Trigger", "hkex.hkexderivatives.combinedretrans.omd.v2.4.thmtrigger", ftypes.STRING, nil, nil, nil, "Generated when trading halt is triggered on a particular instrument class.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade = ProtoField.new("Trade", "hkex.hkexderivatives.combinedretrans.omd.v2.4.trade", ftypes.STRING, nil, nil, nil, "The trade message is generated each time a trade has been performed.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_amendment_message = ProtoField.new("Trade Amendment Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradeamendmentmessage", ftypes.STRING, nil, nil, nil, "Represents a trade amendment or cancellation.")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_statistics_message = ProtoField.new("Trade Statistics Message", "hkex.hkexderivatives.combinedretrans.omd.v2.4.tradestatisticsmessage", ftypes.STRING, nil, nil, nil, "Trade information for completed deals")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_trigger = ProtoField.new("Vcm Trigger", "hkex.hkexderivatives.combinedretrans.omd.v2.4.vcmtrigger", ftypes.STRING, nil, nil, nil, "Generated when VCM is triggered on a particular instrument.")

-- Hkex HkexDerivatives CombinedRetrans Omd 2.4 Generated Fields
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.book_entry_index = ProtoField.new("Book Entry Index", "hkex.hkexderivatives.combinedretrans.omd.v2.4.bookentryindex", ftypes.UINT16)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.content_index = ProtoField.new("Content Index", "hkex.hkexderivatives.combinedretrans.omd.v2.4.contentindex", ftypes.UINT16)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.message_index = ProtoField.new("Message Index", "hkex.hkexderivatives.combinedretrans.omd.v2.4.messageindex", ftypes.UINT16)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_calculated_opening_price = ProtoField.new("Scaled Calculated Opening Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledcalculatedopeningprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_high_price = ProtoField.new("Scaled High Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledhighprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_implied_price = ProtoField.new("Scaled Implied Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledimpliedprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_instrument_contract_size = ProtoField.new("Scaled Instrument Contract Size", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledinstrumentcontractsize", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_instrument_price_quotation_factor = ProtoField.new("Scaled Instrument Price Quotation Factor", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledinstrumentpricequotationfactor", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_last_price = ProtoField.new("Scaled Last Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledlastprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_low_price = ProtoField.new("Scaled Low Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledlowprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_open_price = ProtoField.new("Scaled Open Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledopenprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_price = ProtoField.new("Scaled Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_settlement_price = ProtoField.new("Scaled Settlement Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledsettlementprice", ftypes.DOUBLE)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_strike_price = ProtoField.new("Scaled Strike Price", "hkex.hkexderivatives.combinedretrans.omd.v2.4.scaledstrikeprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.undecoded = ProtoExpert.new("hkex.hkexderivatives.combinedretrans.omd.v2.4.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.trailing_bytes = ProtoExpert.new("hkex.hkexderivatives.combinedretrans.omd.v2.4.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.pkt_size_too_small = ProtoExpert.new("hkex.hkexderivatives.combinedretrans.omd.v2.4.pktsizetoosmall", "Pkt Size too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Hkex HkexDerivatives CombinedRetrans Omd 2.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format = 3

-- Scaled Price format (true = decimal-scaled, false = raw mantissa)
hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Hkex HkexDerivatives CombinedRetrans Omd 2.4 Element Dissection Options
show.records = true
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Hkex HkexDerivatives CombinedRetrans Omd 2.4 Show Options
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.resolve_records = Pref.bool("Store Records", show.records, "Cache records and resolve cross-packet lookups")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.resolve_records then
    show.records = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.resolve_records
  end
  if show.application_messages ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_application_messages then
    show.application_messages = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_application_messages
  end
  if show.headers ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_headers then
    show.headers = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_headers
  end
  if show.padding ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_padding then
    show.padding = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_padding
  end
  if show.repeating_groups ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_repeating_groups then
    show.repeating_groups = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_repeating_groups
  end
  if show.structs ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_structs then
    show.structs = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_structs
  end
  if show.indexes ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_indexes then
    show.indexes = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.show_indexes
  end
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.format_decimals then
    hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.format_decimals
  end
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format ~= omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.timestamp_format then
    hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.prefs.timestamp_format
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

-- Record caches every conversation of the capture reads
hkex_hkexderivatives_combinedretrans_omd_v2_4.captured = {}
hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.class_definition = {}
hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.instrument_definition = {}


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


-- Zlib decompression: wireshark built in inflate (uncompress_zlib from 4.4, uncompress before)
local function zlib_decompress(range)
  local ok, decompressed = pcall(function() return range:uncompress_zlib("Decompressed") end)

  if ok then
    return decompressed
  end

  return range:uncompress("Decompressed")
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Hkex HkexDerivatives CombinedRetrans Omd 2.4 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Actual Start Date: UTC Start Date

hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date = {}

-- Size: Actual Start Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date.size = 8

-- Display: Actual Start Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date.display = function(value)
  if #value < 8 then
    return "Actual Start Date: "..value
  end

  return "Actual Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Actual Start Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.actual_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Actual Start Time: UTC Start Time

hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time = {}

-- Size: Actual Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time.size = 6

-- Display: Actual Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time.display = function(value)
  if #value < 6 then
    return "Actual Start Time: "..value
  end

  return "Actual Start Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Actual Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.actual_start_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Aggregate Imp Quantity: Aggregated implied quantity at this Price Level

hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity = {}

-- Size: Aggregate Imp Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.size = 4

-- Parse: Aggregate Imp Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.parse = TvbRange.le_uint

-- Display: Aggregate Imp Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.display = function(value)
  return "Aggregate Imp Quantity: "..value
end

-- Dissect: Aggregate Imp Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_imp_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Aggregate Quantity: Aggregated quantity of normal order at this Price Level

hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity = {}

-- Size: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.size = 4

-- Parse: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.parse = TvbRange.le_uint

-- Display: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.display = function(value)
  return "Aggregate Quantity: "..value
end

-- Dissect: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alert Id: The reference ID for this alert, unique for any given day

hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id = {}

-- Size: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.size = 8

-- Parse: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.parse = TvbRange.le_uint64

-- Display: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.display = function(value)
  return "Alert Id: "..value
end

-- Dissect: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.alert_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Amendment Execution Time: Date and time of the trade amendment execution. UTC nanoseconds since
-- 1970-01-01 00:00:00 GMT, precision to nearest microsecond.

hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time = {}

-- Size: Amendment Execution Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time.size = 8

-- Parse: Amendment Execution Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time.parse = TvbRange.le_uint64

-- Dissect: Amendment Execution Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.amendment_execution_time
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.amendment_execution_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Currency: Defines the trading currency

hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency = {}

-- Size: Base Currency
hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.size = 3

-- Display: Base Currency
hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.display = function(value)
  return "Base Currency: "..value
end

-- Dissect: Base Currency
hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.base_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: Beginning of sequence

hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num = {}

-- Size: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.size = 4

-- Parse: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Ask Flag: Indicates if the quote request is for a Bid or Ask or both

hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag = {}

-- Size: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.size = 1

-- Parse: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.parse = TvbRange.uint

-- Display: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.labels = {
  [0] = "Bid Ask Flag: Bid (0)",
  [1] = "Bid Ask Flag: Ask (1)",
  [2] = "Bid Ask Flag: Bid And Ask (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.labels[value] or "Bid Ask Flag: Unknown("..value..")"
end

-- Dissect: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.bid_ask_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Trade Turnover: Total turnover of block trades for the respective Session

hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover = {}

-- Size: Block Trade Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.size = 8

-- Parse: Block Trade Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.parse = TvbRange.le_uint64

-- Display: Block Trade Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.display = function(value)
  return "Block Trade Turnover: "..value
end

-- Dissect: Block Trade Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.block_trade_turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Entry Side: Side of the order

hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side = {}

-- Size: Book Entry Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.size = 1

-- Parse: Book Entry Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.parse = TvbRange.uint

-- Display: Book Entry Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.labels = {
  [0] = "Book Entry Side: Bid (0)",
  [1] = "Book Entry Side: Ask (1)",
  [2] = "Book Entry Side: Bid & Ask (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.labels[value] or "Book Entry Side: Unknown("..value..")"
end

-- Dissect: Book Entry Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.book_entry_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Business Time: Transaction time. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision to
-- nearest microsecond. Null means N/A.

hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time = {}

-- Size: Business Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.size = 8

-- Parse: Business Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.parse = TvbRange.le_uint64

-- Dissect: Business Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.business_time
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.business_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ca Created: Whether it is created by Capital Adjustment (CA) process

hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created = {}

-- Size: Ca Created
hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.size = 1

-- Parse: Ca Created
hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.parse = TvbRange.string

-- Display: Ca Created
hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.labels = {
  ["Y"] = "Ca Created: Yes (Y)",
  ["N"] = "Ca Created: No (N)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.labels[value] or "Ca Created: Unknown("..value..")"
end

-- Dissect: Ca Created
hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.ca_created, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculated Opening Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price = {}

-- Size: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.size = 8

-- Parse: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.parse = TvbRange.le_int64

-- Display: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Calculated Opening Price: No Value"
  end

  return "Calculated Opening Price: "..value
end

-- Dissect: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculated Opening Quantity: Shows the quantity available at Calculated Opening Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity = {}

-- Size: Calculated Opening Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.size = 8

-- Parse: Calculated Opening Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.parse = TvbRange.le_uint64

-- Display: Calculated Opening Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.display = function(value)
  return "Calculated Opening Quantity: "..value
end

-- Dissect: Calculated Opening Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: Multicast Channel ID to which

hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id = {}

-- Size: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.size = 2

-- Parse: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Combo Orderbook Id: Uniquely identifies a combination instrument

hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id = {}

-- Size: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.size = 4

-- Parse: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.parse = TvbRange.le_uint

-- Display: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.display = function(value)
  return "Combo Orderbook Id: "..value
end

-- Dissect: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.combo_orderbook_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Combo Trade: Indicates whether the trade is involved in a combo trade execution.

hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade = {}

-- Size: Combo Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.size = 1

-- Parse: Combo Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.parse = TvbRange.uint

-- Display: Combo Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.labels = {
  [1] = "Combo Trade: Yes (1)",
  [2] = "Combo Trade: No (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.labels[value] or "Combo Trade: Unknown("..value..")"
end

-- Dissect: Combo Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.combo_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Commodity Code: Numerical identifier of the Underlying

hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code = {}

-- Size: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size = 4

-- Parse: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.parse = TvbRange.le_uint

-- Display: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.display = function(value)
  return "Commodity Code: "..value
end

-- Dissect: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Commodity Id: Commodity ID of the underlying

hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id = {}

-- Size: Commodity Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id.size = 6

-- Display: Commodity Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id.display = function(value)
  return "Commodity Id: "..value
end

-- Dissect: Commodity Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Commodity Name: Descriptive Name of the underlying

hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name = {}

-- Size: Commodity Name
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name.size = 40

-- Display: Commodity Name
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name.display = function(value)
  return "Commodity Name: "..value
end

-- Dissect: Commodity Name
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compression Mode: Indicates if compression is applied on messages in the packet

hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode = {}

-- Size: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.size = 1

-- Parse: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.parse = TvbRange.uint

-- Display: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.labels = {
  [0] = "Compression Mode: No Compression Applied (0)",
  [1] = "Compression Mode: Compression Applied (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.labels[value] or "Compression Mode: Unknown("..value..")"
end

-- Dissect: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.compression_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Content: Market Alert Content

hkex_hkexderivatives_combinedretrans_omd_v2_4.content = {}

-- Size: Content
hkex_hkexderivatives_combinedretrans_omd_v2_4.content.size = 320

-- Parse: Content
hkex_hkexderivatives_combinedretrans_omd_v2_4.content.parse = TvbRange.string

-- Display: Content
hkex_hkexderivatives_combinedretrans_omd_v2_4.content.display = function(value)
  return "Content: "..value
end

-- Dissect: Content
hkex_hkexderivatives_combinedretrans_omd_v2_4.content.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.content.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.content.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.content.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.content, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Size: Number of Underlying entities per contract

hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size = {}

-- Size: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.size = 4

-- Parse: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.parse = TvbRange.le_uint

-- Display: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.contract_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cooling Off End Time: Time when the cooling off period ends (UTC timestamp)

hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time = {}

-- Size: Cooling Off End Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time.size = 8

-- Parse: Cooling Off End Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time.parse = TvbRange.le_uint64

-- Dissect: Cooling Off End Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_end_time
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_end_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cooling Off Start Time: Time when the cooling off period starts (UTC timestamp)

hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time = {}

-- Size: Cooling Off Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time.size = 8

-- Parse: Cooling Off Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time.parse = TvbRange.le_uint64

-- Dissect: Cooling Off Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_start_time
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.cooling_off_start_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date Time First Trading: The first trading time of the instrument in UTC timestamp (nanoseconds
-- since 1970)

hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading = {}

-- Size: Date Time First Trading
hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading.size = 8

-- Parse: Date Time First Trading
hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading.parse = TvbRange.le_uint64

-- Dissect: Date Time First Trading
hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_first_trading
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_first_trading_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date Time Last Trading: The last trading time of the instrument in UTC timestamp (nanoseconds
-- since 1970)

hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading = {}

-- Size: Date Time Last Trading
hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading.size = 8

-- Parse: Date Time Last Trading
hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading.parse = TvbRange.le_uint64

-- Dissect: Date Time Last Trading
hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_last_trading
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.date_time_last_trading_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Indicator: Session indicator used to distinguish between the previous and current business
-- days for Settlement, GrossOI and NetOI

hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator = {}

-- Size: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.size = 2

-- Parse: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.parse = TvbRange.le_uint

-- Display: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.labels = {
  [0] = "Day Indicator: Current Business Day (0)",
  [1] = "Day Indicator: Previous Business Day (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.labels[value] or "Day Indicator: Unknown("..value..")"
end

-- Dissect: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.day_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Contract Size: Implicit decimals in Contract Size and Price Quotation Factor

hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size = {}

-- Size: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.size = 1

-- Parse: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.parse = TvbRange.uint

-- Display: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.display = function(value)
  return "Decimal In Contract Size: "..value
end

-- Dissect: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_contract_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Price: Number of implicit decimals in Price fields and Tick Size

hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price = {}

-- Size: Decimal In Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.size = 1

-- Parse: Decimal In Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.parse = TvbRange.uint

-- Display: Decimal In Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.display = function(value)
  return "Decimal In Price: "..value
end

-- Dissect: Decimal In Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Strike Price: Number of implicit decimals in the Strike Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price = {}

-- Size: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.size = 1

-- Parse: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.parse = TvbRange.uint

-- Display: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.display = function(value)
  return "Decimal In Strike Price: "..value
end

-- Dissect: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Underlying Price: Number of implicit decimals in the underlying price

hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price = {}

-- Size: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.size = 1

-- Parse: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.parse = TvbRange.uint

-- Display: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.display = function(value)
  return "Decimal In Underlying Price: "..value
end

-- Dissect: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_underlying_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dr Status: Status during site failover

hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status = {}

-- Size: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.size = 4

-- Parse: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.parse = TvbRange.le_uint

-- Display: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.labels = {
  [1] = "Dr Status: Dr In Progress (1)",
  [2] = "Dr Status: Dr Completed (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.labels[value] or "Dr Status: Unknown("..value..")"
end

-- Dissect: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.dr_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Last Trading Date: Sets the effective last trading date

hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date = {}

-- Size: Effective Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.size = 4

-- Parse: Effective Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.parse = TvbRange.le_uint

-- Display: Effective Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Effective Last Trading Date: Not Available"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Effective Last Trading Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Effective Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.effective_last_trading_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Tomorrow: Declaration for instrument to be traded the next day

hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow = {}

-- Size: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.size = 1

-- Parse: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.parse = TvbRange.uint

-- Display: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.labels = {
  [0] = "Effective Tomorrow: False (0)",
  [1] = "Effective Tomorrow: True (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.labels[value] or "Effective Tomorrow: Unknown("..value..")"
end

-- Dissect: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.effective_tomorrow, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: Message sequence number of

hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num = {}

-- Size: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.size = 4

-- Parse: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange: Exchange Identifier

hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange = {}

-- Size: Exchange
hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.size = 2

-- Parse: Exchange
hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.parse = TvbRange.le_uint

-- Display: Exchange
hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.display = function(value)
  return "Exchange: "..value
end

-- Dissect: Exchange
hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.exchange, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 1: Padding

hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1 = {}

-- Size: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size = 1

-- Parse: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Padding

hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2 = {}

-- Size: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size = 2

-- Parse: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 3: Padding

hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3 = {}

-- Size: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size = 3

-- Parse: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.parse = TvbRange.bytes

-- Display: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.display = function(value)
  return "Filler 3: "..value
end

-- Dissect: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 4: Padding

hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4 = {}

-- Size: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.size = 4

-- Parse: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.parse = TvbRange.bytes

-- Display: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.display = function(value)
  return "Filler 4: "..value
end

-- Dissect: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 6: Padding

hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6 = {}

-- Size: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.size = 6

-- Parse: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.parse = TvbRange.bytes

-- Display: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.display = function(value)
  return "Filler 6: "..value
end

-- Dissect: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_6, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 7: Padding

hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7 = {}

-- Size: Filler 7
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.size = 7

-- Parse: Filler 7
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.parse = TvbRange.bytes

-- Display: Filler 7
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.display = function(value)
  return "Filler 7: "..value
end

-- Dissect: Filler 7
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_7, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 8: Padding

hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8 = {}

-- Size: Filler 8
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.size = 8

-- Parse: Filler 8
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.parse = TvbRange.bytes

-- Display: Filler 8
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.display = function(value)
  return "Filler 8: "..value
end

-- Dissect: Filler 8
hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.filler_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Financial Product

hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product = {}

-- Size: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.size = 1

-- Parse: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.parse = TvbRange.string

-- Display: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.display = function(value)
  if value == "O" then
    return "Financial Product: Options (O)"
  end
  if value == "F" then
    return "Financial Product: Forward (F)"
  end
  if value == "U" then
    return "Financial Product: Futures (U)"
  end
  if value == "A" then
    return "Financial Product: Fra (A)"
  end
  if value == "C" then
    return "Financial Product: Cash (C)"
  end
  if value == "P" then
    return "Financial Product: Payment (P)"
  end
  if value == "E" then
    return "Financial Product: Exchange Rate (E)"
  end
  if value == "S" then
    return "Financial Product: Interest Rate Swap (S)"
  end
  if value == " " then
    return "Financial Product: Not Available (<whitespace>)"
  end

  return "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.financial_product, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gross Oi: If DayIndicator = 1, Gross Open Interest right before the start of the current business
-- day; if DayIndicator = 0, Gross Open Interest up to the close of the T session of the current
-- business day

hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi = {}

-- Size: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.size = 4

-- Parse: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.parse = TvbRange.le_int

-- Display: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Gross Oi: No Value"
  end

  return "Gross Oi: "..value
end

-- Dissect: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.gross_oi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Header: Header. In the case of multiple fragments, this field is only populated in the first
-- fragment.

hkex_hkexderivatives_combinedretrans_omd_v2_4.header = {}

-- Size: Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.header.size = 320

-- Parse: Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.header.parse = TvbRange.string

-- Display: Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.header.display = function(value)
  return "Header: "..value
end

-- Dissect: Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.header.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.header.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.header.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.header.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.header, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: Highest price of normal trades in the session

hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price = {}

-- Size: High Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.size = 8

-- Parse: High Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.parse = TvbRange.le_int64

-- Display: High Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "High Price: No Value"
  end

  return "High Price: "..value
end

-- Dissect: High Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Implied Price: Implied Price. Decimal places determined from Class Definition field
-- “DecimalInPrice”. Null means N/A

hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price = {}

-- Size: Implied Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.size = 8

-- Parse: Implied Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.parse = TvbRange.le_int64

-- Display: Implied Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Implied Price: No Value"
  end

  return "Implied Price: "..value
end

-- Dissect: Implied Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Implied Quantity: Aggregated Implied Quantity at Implied Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity = {}

-- Size: Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.size = 8

-- Parse: Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.parse = TvbRange.le_uint64

-- Display: Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.display = function(value)
  return "Implied Quantity: "..value
end

-- Dissect: Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Implied Volatility: Implied Volatility. 4 implied decimal places

hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility = {}

-- Size: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.size = 4

-- Parse: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.parse = TvbRange.le_uint

-- Display: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.display = function(value)
  return "Implied Volatility: "..value
end

-- Translate: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.translate = function(raw)
  return raw/10000
end

-- Dissect: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.size
  local range = buffer(offset, length)
  local raw = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.parse(range)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.translate(raw)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_volatility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Info Type: Information Type

hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type = {}

-- Size: Info Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.size = 1

-- Parse: Info Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.parse = TvbRange.uint

-- Display: Info Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.labels = {
  [0] = "Info Type: Not Specified (0)",
  [1] = "Info Type: Market Message (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.labels[value] or "Info Type: Unknown("..value..")"
end

-- Dissect: Info Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.info_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Class Id: The ASCII representation of the instrument class

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id = {}

-- Size: Instrument Class Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id.size = 14

-- Display: Instrument Class Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id.display = function(value)
  return "Instrument Class Id: "..value
end

-- Dissect: Instrument Class Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Class Key: A short-cut key of the Instrument Class

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key = {}

-- Size: Instrument Class Key
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size = 4

-- Parse: Instrument Class Key
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.parse = TvbRange.le_uint

-- Lookup: Instrument Class Key
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.lookup = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.display(value, buffer, offset, packet, parent)

  if not show.records then
    hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current = nil
    tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_key, range, value, display)

    return offset + length, value
  end

  -- Lookup Class Definition record
  local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.class_definition[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current = record

  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_key, range, value, display)

  if record ~= nil then
    if record.decimal_in_strike_price ~= nil then
      local entry_decimal_in_strike_price = tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_strike_price, record.decimal_in_strike_price)
      tree.set_generated(entry_decimal_in_strike_price)
    end
    if record.decimal_in_price ~= nil then
      local entry_decimal_in_price = tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_price, record.decimal_in_price)
      tree.set_generated(entry_decimal_in_price)
    end
    if record.decimal_in_contract_size ~= nil then
      local entry_decimal_in_contract_size = tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.decimal_in_contract_size, record.decimal_in_contract_size)
      tree.set_generated(entry_decimal_in_contract_size)
    end
  end

  return offset + length, value, record
end

-- Display: Instrument Class Key
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.display = function(value)
  return "Instrument Class Key: "..value
end

-- Dissect: Instrument Class Key
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_key, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Class Name: The full ASCII representation

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name = {}

-- Size: Instrument Class Name
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name.size = 40

-- Display: Instrument Class Name
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name.display = function(value)
  return "Instrument Class Name: "..value
end

-- Dissect: Instrument Class Name
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Contract Size: Number of Underlying entities per contract

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size = {}

-- Size: Instrument Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.size = 4

-- Parse: Instrument Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.parse = TvbRange.le_uint

-- Display: Instrument Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.display = function(value)
  return "Instrument Contract Size: "..value
end

-- Dissect: Instrument Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_contract_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Definition Status Code: The actual status of the instrument at start of the day

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code = {}

-- Size: Instrument Definition Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.size = 1

-- Parse: Instrument Definition Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.parse = TvbRange.uint

-- Display: Instrument Definition Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.labels = {
  [0] = "Instrument Definition Status Code: If Not Applicable (0)",
  [1] = "Instrument Definition Status Code: Active (1)",
  [2] = "Instrument Definition Status Code: Suspended (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.labels[value] or "Instrument Definition Status Code: Unknown("..value..")"
end

-- Dissect: Instrument Definition Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_definition_status_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Group

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group = {}

-- Size: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.size = 2

-- Parse: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.parse = TvbRange.le_uint

-- Display: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.labels = {
  [4] = "Instrument Group: Futures (4)",
  [6] = "Instrument Group: Call American Style (6)",
  [7] = "Instrument Group: Put American Style (7)",
  [22] = "Instrument Group: Call European Style (22)",
  [23] = "Instrument Group: Put European Style (23)",
  [170] = "Instrument Group: Options Straddle (170)",
  [171] = "Instrument Group: Options Strangle (171)",
  [172] = "Instrument Group: Standard Combination Instrument For Stock Options Market Som Synthetic Futures (172)",
  [201] = "Instrument Group: Time Spread Level 01 (201)",
  [202] = "Instrument Group: Time Spread Level 02 (202)",
  [203] = "Instrument Group: Time Spread Level 03 (203)",
  [204] = "Instrument Group: Time Spread Level 04 (204)",
  [205] = "Instrument Group: Time Spread Level 05 (205)",
  [206] = "Instrument Group: Time Spread Level 06 (206)",
  [207] = "Instrument Group: Time Spread Level 07 (207)",
  [208] = "Instrument Group: Time Spread Level 08 (208)",
  [209] = "Instrument Group: Time Spread Level 09 (209)",
  [210] = "Instrument Group: Time Spread Level 10 (210)",
  [211] = "Instrument Group: Time Spread Level 11 (211)",
  [212] = "Instrument Group: Time Spread Level 12 (212)",
  [213] = "Instrument Group: Time Spread Level 13 (213)",
  [214] = "Instrument Group: Time Spread Level 14 (214)",
  [215] = "Instrument Group: Time Spread Level 15 (215)",
  [216] = "Instrument Group: Time Spread Level 16 (216)",
  [217] = "Instrument Group: Time Spread Level 17 (217)",
  [218] = "Instrument Group: Time Spread Level 18 (218)",
  [219] = "Instrument Group: Time Spread Level 19 (219)",
  [220] = "Instrument Group: Time Spread Level 20 (220)",
  [221] = "Instrument Group: Time Spread Level 21 (221)",
  [222] = "Instrument Group: Time Spread Level 22 (222)",
  [223] = "Instrument Group: Time Spread Level 23 (223)",
  [250] = "Instrument Group: Tailor Made Combination (250)",
  [254] = "Instrument Group: Exchange Rate (254)",
  [255] = "Instrument Group: Payment Currency (255)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.labels[value] or "Instrument Group: Unknown("..value..")"
end

-- Dissect: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Price Quotation Factor: Implies the contracted value of the product

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor = {}

-- Size: Instrument Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.size = 4

-- Parse: Instrument Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.parse = TvbRange.le_uint

-- Display: Instrument Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.display = function(value)
  return "Instrument Price Quotation Factor: "..value
end

-- Dissect: Instrument Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_price_quotation_factor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Status Code: The actual status of the instrument at start of the day

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code = {}

-- Size: Instrument Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.size = 1

-- Parse: Instrument Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.parse = TvbRange.uint

-- Display: Instrument Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.labels = {
  [1] = "Instrument Status Code: Active (1)",
  [2] = "Instrument Status Code: Suspended (2)",
  [4] = "Instrument Status Code: Delisted (4)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.labels[value] or "Instrument Status Code: Unknown("..value..")"
end

-- Dissect: Instrument Status Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_status_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code: International Securities Identification Number. Null If Not Available

hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code = {}

-- Size: Isin Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code.size = 12

-- Display: Isin Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code.display = function(value)
  return "Isin Code: "..value
end

-- Dissect: Isin Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Fragment: Indicates whether this message is the last in a sequence of messages.

hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment = {}

-- Size: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.size = 1

-- Parse: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.parse = TvbRange.string

-- Display: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.labels = {
  ["Y"] = "Last Fragment: Complete (Y)",
  ["N"] = "Last Fragment: Not Complete (N)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.labels[value] or "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_fragment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Price: Last Traded Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price = {}

-- Size: Last Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.size = 8

-- Parse: Last Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.parse = TvbRange.le_int64

-- Display: Last Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Price: No Value"
  end

  return "Last Price: "..value
end

-- Dissect: Last Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: Sequence number with which

hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num = {}

-- Size: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.size = 4

-- Parse: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trading Date: Last trading date of the instrument

hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date = {}

-- Size: Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.size = 4

-- Parse: Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.parse = TvbRange.le_uint

-- Display: Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Last Trading Date: Not Available"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Last Trading Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Last Trading Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_trading_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Orderbook Id: Uniquely identifies a leg instrument

hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id = {}

-- Size: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.size = 4

-- Parse: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.parse = TvbRange.le_uint

-- Display: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.display = function(value)
  return "Leg Orderbook Id: "..value
end

-- Dissect: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.leg_orderbook_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio: Relative numbers of bid and ask contracts between legs

hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio = {}

-- Size: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.size = 4

-- Parse: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: Identifies the leg side within the combination

hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side = {}

-- Size: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.size = 1

-- Parse: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.parse = TvbRange.uint

-- Display: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.labels = {
  [0] = "Leg Side: Same Direction (0)",
  [1] = "Leg Side: Opposite Direction (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Type

hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type = {}

-- Size: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.size = 1

-- Parse: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.parse = TvbRange.uint

-- Display: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.labels = {
  [2] = "Lot Type: Round Lot (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.labels[value] or "Lot Type: Unknown("..value..")"
end

-- Dissect: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.lot_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: Lowest price of normal trades in the session

hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price = {}

-- Size: Low Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.size = 8

-- Parse: Low Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.parse = TvbRange.le_int64

-- Display: Low Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Low Price: No Value"
  end

  return "Low Price: "..value
end

-- Dissect: Low Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market: Market Code

hkex_hkexderivatives_combinedretrans_omd_v2_4.market = {}

-- Size: Market
hkex_hkexderivatives_combinedretrans_omd_v2_4.market.size = 2

-- Parse: Market
hkex_hkexderivatives_combinedretrans_omd_v2_4.market.parse = TvbRange.le_uint

-- Display: Market
hkex_hkexderivatives_combinedretrans_omd_v2_4.market.labels = {
  [1] = "Market: Cesc Index Futures Options (1)",
  [2] = "Market: Stock Futures Market 2 (2)",
  [16] = "Market: Mini Hang Seng Index Futures Options (16)",
  [18] = "Market: Weekly Stock Options Market 18 (18)",
  [20] = "Market: Stock Options Market 20 (20)",
  [24] = "Market: Hibor (24)",
  [27] = "Market: Dividend Futures (27)",
  [32] = "Market: Physically Settled Options On Futures Contracts On Hang Seng Index Futures (32)",
  [34] = "Market: Hang Seng Index Futures Options (34)",
  [35] = "Market: Flexible Hang Seng Index Options (35)",
  [37] = "Market: Flexible Hang Seng China Enterprises Index Options (37)",
  [38] = "Market: Hang Seng China Enterprises Index Futures Options (38)",
  [39] = "Market: Weekly Hang Seng Index Options (39)",
  [40] = "Market: Physically Settled Options On Futures Contracts On Hang Seng China Enterprises Index Futures (40)",
  [51] = "Market: Hsi Volatility Index Futures (51)",
  [60] = "Market: Sector Index Futures (60)",
  [70] = "Market: Renminbi Currency Futures Options (70)",
  [80] = "Market: Hang Seng Biotech Index Futures (80)",
  [83] = "Market: Physically Settled Options On Futures Contracts On Hang Seng Tech Index Futures Options (83)",
  [84] = "Market: Weekly Hang Seng Tech Index Options (84)",
  [86] = "Market: Hang Seng Tech Index Futures Options Hang Seng Index Hang Seng China Enterprises Index Gross Net Total Return Index Futures (86)",
  [87] = "Market: Weekly Hang Seng China Enterprises Index Options (87)",
  [108] = "Market: Msci Ax J Futures Ntr (108)",
  [111] = "Market: Physically Settled Usd Silver Futures (111)",
  [112] = "Market: Physically Settled Cnh Silver Futures (112)",
  [115] = "Market: Physically Settled Cnh Gold Futures (115)",
  [116] = "Market: Physically Settled Usd Gold Futures (116)",
  [117] = "Market: China 5 Year Government Bond Futures (117)",
  [118] = "Market: Usd Base And Ferrous Futures (118)",
  [120] = "Market: Cnh London Metal Mini Futures (120)",
  [122] = "Market: Cash Settled Rmb Currency Futures (122)",
  [125] = "Market: Cash Settled Cnhusd Futures (125)",
  [141] = "Market: Stock Futures Market 141 (141)",
  [143] = "Market: Stock Options Market 143 (143)",
  [145] = "Market: Weekly Stock Options Market 145 (145)",
  [153] = "Market: Msci China A 50 Connect Index Futures (153)",
  [161] = "Market: Msci Usd Index Futures Ntr (161)",
  [163] = "Market: Msci Usd Index Futures Options Price Market 163 (163)",
  [164] = "Market: Msci Usd Index Futures Options Price Market 164 (164)",
  [166] = "Market: Msci Usd Index Futures Options Price Market 166 (166)",
  [168] = "Market: Msci Usd Index Futures Options Price Market 168 (168)",
  [170] = "Market: Msci Sgd Index Futures Price (170)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.market.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.market.labels[value] or "Market: Unknown("..value..")"
end

-- Dissect: Market
hkex_hkexderivatives_combinedretrans_omd_v2_4.market.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.market.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.market.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Type

hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type = {}

-- Size: Match Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.size = 1

-- Parse: Match Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.parse = TvbRange.uint

-- Display: Match Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.labels = {
  [0] = "Match Type: Continuous Match (0)",
  [1] = "Match Type: Opening Uncross (1)",
  [2] = "Match Type: Block Trade (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.labels[value] or "Match Type: Unknown("..value..")"
end

-- Dissect: Match Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.match_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modifier: Value is incremented by one each time the instrument is involved in an issue, split,
-- etc

hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier = {}

-- Size: Modifier
hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.size = 1

-- Parse: Modifier
hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.parse = TvbRange.uint

-- Display: Modifier
hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.display = function(value)
  return "Modifier: "..value
end

-- Dissect: Modifier
hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Count: Number of messages included in the packet

hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count = {}

-- Size: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.size = 1

-- Parse: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.parse = TvbRange.uint

-- Display: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.display = function(value)
  return "Msg Count: "..value
end

-- Dissect: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Size: Length of the message

hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size = {}

-- Size: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.size = 2

-- Parse: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.parse = TvbRange.le_uint

-- Display: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.display = function(value)
  return "Msg Size: "..value
end

-- Dissect: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Type: Code identifying this message type

hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type = {}

-- Size: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.size = 2

-- Parse: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.parse = TvbRange.le_uint

-- Display: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.labels = {
  [330] = "Msg Type: Add Order (330)",
  [337] = "Msg Type: Aggregate Implied Quantity (337)",
  [353] = "Msg Type: Aggregate Order Book Update Message (353)",
  [364] = "Msg Type: Calculated Opening Price Message (364)",
  [100] = "Msg Type: Sequence Reset (100)",
  [105] = "Msg Type: Disaster Recovery Signal Message (105)",
  [332] = "Msg Type: Delete Order (332)",
  [367] = "Msg Type: Implied Volatility Message (367)",
  [323] = "Msg Type: Market Alert Message (323)",
  [331] = "Msg Type: Modify Order (331)",
  [366] = "Msg Type: Open Interest Message (366)",
  [335] = "Msg Type: Orderbook Clear Message (335)",
  [336] = "Msg Type: Quote Request (336)",
  [301] = "Msg Type: Commodity Definition (301)",
  [302] = "Msg Type: Class Definition (302)",
  [303] = "Msg Type: Instrument Definition (303)",
  [305] = "Msg Type: Combination Definition (305)",
  [203] = "Msg Type: Refresh Complete (203)",
  [101] = "Msg Type: Logon (101)",
  [102] = "Msg Type: Logon Response (102)",
  [201] = "Msg Type: Retransmission Request (201)",
  [202] = "Msg Type: Retransmission Response (202)",
  [320] = "Msg Type: Market Status (320)",
  [321] = "Msg Type: Instrument Status (321)",
  [322] = "Msg Type: Commodity And Class Status (322)",
  [324] = "Msg Type: Vcm Trigger (324)",
  [325] = "Msg Type: Thm Trigger (325)",
  [350] = "Msg Type: Trade (350)",
  [356] = "Msg Type: Trade Amendment Message (356)",
  [360] = "Msg Type: Trade Statistics Message (360)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Oi: If DayIndicator = 1, Net Open Interest right before the start of the current business
-- day; if DayIndicator = 0, Net Open Interest up to the close of the T session of the current
-- business day

hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi = {}

-- Size: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.size = 4

-- Parse: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.parse = TvbRange.le_int

-- Display: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Net Oi: No Value"
  end

  return "Net Oi: "..value
end

-- Dissect: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.net_oi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Seq No: New sequence number

hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no = {}

-- Size: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.size = 4

-- Parse: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.parse = TvbRange.le_uint

-- Display: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.display = function(value)
  return "New Seq No: "..value
end

-- Dissect: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.new_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Entries: Number of book entries within the message

hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries = {}

-- Size: No Entries
hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.size = 1

-- Parse: No Entries
hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.parse = TvbRange.uint

-- Display: No Entries
hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.display = function(value)
  return "No Entries: "..value
end

-- Dissect: No Entries
hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.no_entries, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Noof Lines: Maximum 3 lines

hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines = {}

-- Size: Noof Lines
hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.size = 1

-- Parse: Noof Lines
hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.parse = TvbRange.uint

-- Display: Noof Lines
hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.display = function(value)
  return "Noof Lines: "..value
end

-- Dissect: Noof Lines
hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.noof_lines, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Legs: Number of legs in the instrument

hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs = {}

-- Size: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.size = 1

-- Parse: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders: Number of normal orders; 0 when only implied quantity is presented, but no
-- normal order, at this Price Level

hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders = {}

-- Size: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.size = 2

-- Parse: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.parse = TvbRange.le_uint

-- Display: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Price: Price of the first committed Trade in the instrument during the respective Session

hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price = {}

-- Size: Open Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.size = 8

-- Parse: Open Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.parse = TvbRange.le_int64

-- Display: Open Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Open Price: No Value"
  end

  return "Open Price: "..value
end

-- Dissect: Open Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book Position: Order rank information for the order position within the order book

hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position = {}

-- Size: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.size = 4

-- Parse: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.parse = TvbRange.le_uint

-- Display: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.display = function(value)
  return "Order Book Position: "..value
end

-- Dissect: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.order_book_position, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Unique identifier per instrument and side for each order

hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id = {}

-- Size: Order Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.size = 8

-- Parse: Order Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type: Additional order attributes

hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type = {}

-- Size: Order Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.size = 1

-- Parse: Order Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.parse = TvbRange.uint

-- Display: Order Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.labels = {
  [1] = "Order Type: Market (1)",
  [2] = "Order Type: Limit (2)",
  [3] = "Order Type: Market To Limit (3)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook Id: Uniquely identifies an instrument available for trading

hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id = {}

-- Size: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size = 4

-- Parse: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.parse = TvbRange.le_uint

-- Lookup: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.display(value, buffer, offset, packet, parent)

  if not show.records then
    hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.current = nil
    hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current = nil
    tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.orderbook_id, range, value, display)

    return offset + length, value
  end

  -- Lookup Instrument Definition record
  local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.instrument_definition[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.current = record

  -- Reach Class Definition record through the Instrument Class Key it keeps
  local through = nil
  if record ~= nil then
    through = hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.class_definition[record.instrument_class_key]
  end
  while through ~= nil and through.record_frame > packet.number do
    through = through.record_previous
  end
  hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current = through
  if record ~= nil and record.symbol ~= nil then
    display = "Orderbook Id: " .. tostring(record.symbol) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.orderbook_id, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.instrument_class_key ~= nil then
      local entry_instrument_class_key = tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_class_key, record.instrument_class_key)
      tree.set_generated(entry_instrument_class_key)
    end
  end

  return offset + length, value, record
end

-- Display: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.display = function(value)
  return "Orderbook Id: "..value
end

-- Dissect: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.orderbook_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pkt Size: Size of the packet including this field

hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size = {}

-- Size: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.size = 2

-- Parse: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.pkt_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Planned Start Date: UTC next planned Date

hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date = {}

-- Size: Planned Start Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date.size = 8

-- Display: Planned Start Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date.display = function(value)
  if #value < 8 then
    return "Planned Start Date: "..value
  end

  return "Planned Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Planned Start Date
hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.planned_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Planned Start Time: UTC next planned time

hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time = {}

-- Size: Planned Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time.size = 6

-- Display: Planned Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time.display = function(value)
  if #value < 6 then
    return "Planned Start Time: "..value
  end

  return "Planned Start Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Planned Start Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.planned_start_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price. Decimal places determined from Class Definition field DecimalInPrice. Null means
-- N/A.

hkex_hkexderivatives_combinedretrans_omd_v2_4.price = {}

-- Size: Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size = 8

-- Parse: Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.price.parse = TvbRange.le_int64

-- Display: Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Dissect: Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Level: Indicates the price level (within top 10) of the information carried in the message

hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level = {}

-- Size: Price Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.size = 1

-- Parse: Price Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.parse = TvbRange.uint

-- Display: Price Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.display = function(value)
  return "Price Level: "..value
end

-- Dissect: Price Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Quotation Factor: Implies the contracted value of the product

hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor = {}

-- Size: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.size = 4

-- Parse: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.parse = TvbRange.le_uint

-- Display: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.display = function(value)
  return "Price Quotation Factor: "..value
end

-- Dissect: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price_quotation_factor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority

hkex_hkexderivatives_combinedretrans_omd_v2_4.priority = {}

-- Size: Priority
hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.size = 1

-- Parse: Priority
hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.parse = TvbRange.string

-- Display: Priority
hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.labels = {
  ["C"] = "Priority: Critical (C)",
  ["I"] = "Priority: Important (I)",
  ["N"] = "Priority: Normal (N)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.labels[value] or "Priority: Unknown("..value..")"
end

-- Dissect: Priority
hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Or Call: Identifies whether the series is a put or call type

hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call = {}

-- Size: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.size = 1

-- Parse: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.labels = {
  [0] = "Put Or Call: Undefined (0)",
  [1] = "Put Or Call: Call (1)",
  [2] = "Put Or Call: Put (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.put_or_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Number of contracts

hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity = {}

-- Size: Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.size = 4

-- Parse: Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.parse = TvbRange.le_uint

-- Display: Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Quantity: Quantity

hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity = {}

-- Size: Quote Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.size = 4

-- Parse: Quote Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.parse = TvbRange.le_int

-- Display: Quote Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.display = function(value)
  return "Quote Quantity: "..value
end

-- Dissect: Quote Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.quote_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retrans Status: Status of the Retransmission response

hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status = {}

-- Size: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.size = 1

-- Parse: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.parse = TvbRange.uint

-- Display: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.labels = {
  [0] = "Retrans Status: Request Accepted (0)",
  [1] = "Retrans Status: Unknown Unauthorized Channel Id (1)",
  [2] = "Retrans Status: Messages Not Available (2)",
  [100] = "Retrans Status: Exceeds Maximum Sequence Range (100)",
  [101] = "Retrans Status: Exceeds Maximum Requests In A Day (101)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.labels[value] or "Retrans Status: Unknown("..value..")"
end

-- Dissect: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.retrans_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Send Time: Send time field — set to 0 on Tcp retrans per §3.5

hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time = {}

-- Size: Send Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time.size = 8

-- Parse: Send Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.send_time
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seq Num: Sequence number field — set to 0 on Tcp retrans per §3.5

hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num = {}

-- Size: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.size = 4

-- Parse: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session: Session indicator used to distinguish between the T and T+1 sessions

hkex_hkexderivatives_combinedretrans_omd_v2_4.session = {}

-- Size: Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.session.size = 1

-- Parse: Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.session.parse = TvbRange.uint

-- Display: Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.session.labels = {
  [0] = "Session: Statistics For T Session (0)",
  [1] = "Session: Statistics For T Plus One Session (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.session.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.session.labels[value] or "Session: Unknown("..value..")"
end

-- Dissect: Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.session.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.session.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.session.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Status: Status of the session

hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status = {}

-- Size: Session Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.size = 1

-- Parse: Session Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.parse = TvbRange.uint

-- Display: Session Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.labels = {
  [0] = "Session Status: Session Active (0)",
  [5] = "Session Status: Invalid Username Or Ip Address (5)",
  [100] = "Session Status: User Already Connected (100)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.labels[value] or "Session Status: Unknown("..value..")"
end

-- Dissect: Session Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.session_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Currency Id: Full descriptive name of the Settlement Currency

hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id = {}

-- Size: Settlement Currency Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id.size = 3

-- Display: Settlement Currency Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id.display = function(value)
  return "Settlement Currency Id: "..value
end

-- Dissect: Settlement Currency Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.settlement_currency_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Price: If DayIndicator = 1, Settlement Price determined after the T session of the
-- previous business day; if DayIndicator = 0, Settlement Price determined after the T session of
-- the current business day

hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price = {}

-- Size: Settlement Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.size = 8

-- Parse: Settlement Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Settlement Price: No Value"
  end

  return "Settlement Price: "..value
end

-- Dissect: Settlement Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.settlement_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the order

hkex_hkexderivatives_combinedretrans_omd_v2_4.side = {}

-- Size: Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.side.size = 1

-- Parse: Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.side.parse = TvbRange.uint

-- Display: Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.side.labels = {
  [0] = "Side: Bid (0)",
  [1] = "Side: Ask (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.side.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
hkex_hkexderivatives_combinedretrans_omd_v2_4.side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.side.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.side.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source: Source ID for this alert message

hkex_hkexderivatives_combinedretrans_omd_v2_4.source = {}

-- Size: Source
hkex_hkexderivatives_combinedretrans_omd_v2_4.source.size = 1

-- Parse: Source
hkex_hkexderivatives_combinedretrans_omd_v2_4.source.parse = TvbRange.string

-- Display: Source
hkex_hkexderivatives_combinedretrans_omd_v2_4.source.labels = {
  ["N"] = "Source: News (N)",
  ["M"] = "Source: Other Market Alerts (M)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.source.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.source.labels[value] or "Source: Unknown("..value..")"
end

-- Dissect: Source
hkex_hkexderivatives_combinedretrans_omd_v2_4.source.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.source.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.source.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- State: Numeric identification of the State Type

hkex_hkexderivatives_combinedretrans_omd_v2_4.state = {}

-- Size: State
hkex_hkexderivatives_combinedretrans_omd_v2_4.state.size = 2

-- Parse: State
hkex_hkexderivatives_combinedretrans_omd_v2_4.state.parse = TvbRange.le_uint

-- Display: State
hkex_hkexderivatives_combinedretrans_omd_v2_4.state.labels = {
  [1] = "State: Sod (1)",
  [2] = "State: Intervention (2)",
  [3] = "State: Dayend (3)",
  [11] = "State: Aht Pre Mkt Act (11)",
  [12] = "State: Pre Mkt Act (12)",
  [13] = "State: Preopen (13)",
  [14] = "State: Preopenalloc (14)",
  [15] = "State: Openalloc (15)",
  [16] = "State: Uncross (16)",
  [17] = "State: Blk Trade Only (17)",
  [18] = "State: Open (18)",
  [19] = "State: Open Dpl Vcm Am (19)",
  [20] = "State: Open Dpl Vcm (20)",
  [21] = "State: Aht Open (21)",
  [22] = "State: Aht Open Pl (22)",
  [23] = "State: Close (23)",
  [24] = "State: Pause (24)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.state.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.state.labels[value] or "State: Unknown("..value..")"
end

-- Dissect: State
hkex_hkexderivatives_combinedretrans_omd_v2_4.state.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.state.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.state.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- State Level: Indicates the level which a state applies to

hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level = {}

-- Size: State Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.size = 1

-- Parse: State Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.parse = TvbRange.string

-- Display: State Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.labels = {
  ["M"] = "State Level: Market (M)",
  ["T"] = "State Level: Instrument Type (T)",
  ["t"] = "State Level: Combo Type (t)",
  ["C"] = "State Level: Instrument Class (C)",
  ["c"] = "State Level: Combo Class (c)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.labels[value] or "State Level: Unknown("..value..")"
end

-- Dissect: State Level
hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.state_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Statistics Update: Statistics update indicator.

hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update = {}

-- Size: Statistics Update
hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.size = 1

-- Parse: Statistics Update
hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.parse = TvbRange.uint

-- Display: Statistics Update
hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.labels = {
  [0] = "Statistics Update: No Update (0)",
  [1] = "Statistics Update: Open High Low Last Price And Turnover Update (1)",
  [2] = "Statistics Update: Turnover Update Only (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.labels[value] or "Statistics Update: Unknown("..value..")"
end

-- Dissect: Statistics Update
hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.statistics_update, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Price at which a specific options instrument can be exercised

hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price = {}

-- Size: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.size = 8

-- Parse: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suspended: Defines if the commodity or instrument class is suspended or not

hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended = {}

-- Size: Suspended
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.size = 1

-- Parse: Suspended
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.parse = TvbRange.string

-- Display: Suspended
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.labels = {
  ["Y"] = "Suspended: Yes (Y)",
  ["N"] = "Suspended: No (N)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.labels[value] or "Suspended: Unknown("..value..")"
end

-- Dissect: Suspended
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.suspended, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suspension Indicator: Indicates if the instrument is suspended or not

hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator = {}

-- Size: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.size = 1

-- Parse: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.parse = TvbRange.uint

-- Display: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.labels = {
  [1] = "Suspension Indicator: Not Suspended (1)",
  [2] = "Suspension Indicator: Suspended For Trading (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.labels[value] or "Suspension Indicator: Unknown("..value..")"
end

-- Dissect: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.suspension_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol

hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol = {}

-- Size: Symbol
hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol.size = 32

-- Display: Symbol
hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Thm Status: Status of the THM

hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status = {}

-- Size: Thm Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.size = 1

-- Parse: Thm Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.parse = TvbRange.uint

-- Display: Thm Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.labels = {
  [0] = "Thm Status: Trading Halted (0)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.labels[value] or "Thm Status: Unknown("..value..")"
end

-- Dissect: Thm Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.thm_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size: Minimum Fluctuation of the product

hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size = {}

-- Size: Tick Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.size = 8

-- Parse: Tick Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.parse = TvbRange.le_int64

-- Display: Tick Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tradable: Defines if the instrument is a tradable instrument

hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable = {}

-- Size: Tradable
hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.size = 1

-- Parse: Tradable
hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.parse = TvbRange.uint

-- Display: Tradable
hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.labels = {
  [1] = "Tradable: Yes (1)",
  [2] = "Tradable: No (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.tradable, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique trade identification.

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id = {}

-- Size: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.size = 8

-- Parse: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade State

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state = {}

-- Size: Trade State
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.size = 1

-- Parse: Trade State
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.parse = TvbRange.uint

-- Display: Trade State
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.labels = {
  [1] = "Trade State: Cancelled (1)",
  [2] = "Trade State: Amended (2)",
  [3] = "Trade State: Partial Cancelled (3)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.labels[value] or "Trade State: Unknown("..value..")"
end

-- Dissect: Trade State
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Subtype: The condition in which a trade was executed.

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype = {}

-- Size: Trade Subtype
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.size = 1

-- Parse: Trade Subtype
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.parse = TvbRange.uint

-- Display: Trade Subtype
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.labels = {
  [0] = "Trade Subtype: Not Available (0)",
  [1] = "Trade Subtype: Explicit Order Vs Explicit Order (1)",
  [2] = "Trade Subtype: Explicit Order Vs Implied Order (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.labels[value] or "Trade Subtype: Unknown("..value..")"
end

-- Dissect: Trade Subtype
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_subtype, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Time: Date and time of the trade. UTC nanoseconds since 1970-01-01 00:00:00 GMT, precision
-- to nearest microsecond.

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time = {}

-- Size: Trade Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time.size = 8

-- Parse: Trade Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time.parse = TvbRange.le_uint64

-- Dissect: Trade Time
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_time
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Type

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type = {}

-- Size: Trade Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.size = 1

-- Parse: Trade Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.parse = TvbRange.uint

-- Display: Trade Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.labels = {
  [0] = "Trade Type: T Session Trade (0)",
  [10] = "Trade Type: T Plus One Aht Session Trade (10)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Session: Business Trading State

hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session = {}

-- Size: Trading Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.size = 1

-- Parse: Trading Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.parse = TvbRange.uint

-- Display: Trading Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.labels = {
  [1] = "Trading Session: Morning (1)",
  [2] = "Trading Session: Afternoon (2)",
  [3] = "Trading Session: Day (3)",
  [4] = "Trading Session: After Hours (4)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.labels[value] or "Trading Session: Unknown("..value..")"
end

-- Dissect: Trading Session
hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trading_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover: Cumulative turnover for the respective Session

hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover = {}

-- Size: Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.size = 8

-- Parse: Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.parse = TvbRange.le_uint64

-- Display: Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.display = function(value)
  return "Turnover: "..value
end

-- Dissect: Turnover
hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Code: Underlying Code of the Commodity

hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code = {}

-- Size: Underlying Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code.size = 20

-- Display: Underlying Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code.display = function(value)
  return "Underlying Code: "..value
end

-- Dissect: Underlying Code
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.underlying_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Source: Underlying Code Reference source

hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source = {}

-- Size: Underlying Source
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.size = 6

-- Display: Underlying Source
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.labels = {
  ["1"] = "Underlying Source: Omd C (1)",
  ["2"] = "Underlying Source: Omd Index (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.labels[value] or "Underlying Source: Unknown("..value..")"
end

-- Dissect: Underlying Source
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.underlying_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Type: Type of the underlying

hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type = {}

-- Size: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.size = 1

-- Parse: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.parse = TvbRange.string

-- Display: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.labels = {
  ["S"] = "Underlying Type: Stock (S)",
  ["C"] = "Underlying Type: Currency (C)",
  ["I"] = "Underlying Type: Fixed Income (I)",
  ["E"] = "Underlying Type: Energy Power (E)",
  ["A"] = "Underlying Type: Commodity (A)",
  ["M"] = "Underlying Type: Metal (M)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.labels[value] or "Underlying Type: Unknown("..value..")"
end

-- Dissect: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.underlying_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Action: Type of market data update action

hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action = {}

-- Size: Update Action
hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.size = 1

-- Parse: Update Action
hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.parse = TvbRange.uint

-- Display: Update Action
hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.labels = {
  [0] = "Update Action: New (0)",
  [1] = "Update Action: Change (1)",
  [2] = "Update Action: Delete (2)",
  [74] = "Update Action: Clear (74)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.labels[value] or "Update Action: Unknown("..value..")"
end

-- Dissect: Update Action
hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.update_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username to log on, padded

hkex_hkexderivatives_combinedretrans_omd_v2_4.username = {}

-- Size: Username
hkex_hkexderivatives_combinedretrans_omd_v2_4.username.size = 12

-- Display: Username
hkex_hkexderivatives_combinedretrans_omd_v2_4.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
hkex_hkexderivatives_combinedretrans_omd_v2_4.username.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.username.size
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

  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Flag: Indicate whether Volatility Control Mechanism (VCM) is applicable

hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag = {}

-- Size: Vcm Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.size = 1

-- Parse: Vcm Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.parse = TvbRange.uint

-- Display: Vcm Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.labels = {
  [0] = "Vcm Flag: Not Applicable (0)",
  [1] = "Vcm Flag: Applicable (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.labels[value] or "Vcm Flag: Unknown("..value..")"
end

-- Dissect: Vcm Flag
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Lower Price: Lower price in the price band allowed during the cooling off period

hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price = {}

-- Size: Vcm Lower Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.size = 8

-- Parse: Vcm Lower Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.parse = TvbRange.le_int64

-- Display: Vcm Lower Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.display = function(value)
  return "Vcm Lower Price: "..value
end

-- Dissect: Vcm Lower Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_lower_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Reference Price: Reference Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price = {}

-- Size: Vcm Reference Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.size = 8

-- Parse: Vcm Reference Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.parse = TvbRange.le_int64

-- Display: Vcm Reference Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.display = function(value)
  return "Vcm Reference Price: "..value
end

-- Dissect: Vcm Reference Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Upper Price: Upper price in the price band allowed during the cooling off period

hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price = {}

-- Size: Vcm Upper Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.size = 8

-- Parse: Vcm Upper Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.parse = TvbRange.le_int64

-- Display: Vcm Upper Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.display = function(value)
  return "Vcm Upper Price: "..value
end

-- Dissect: Vcm Upper Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_upper_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scaled Calculated Opening Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_calculated_opening_price = {}

-- Display: Scaled Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_calculated_opening_price.display = function(value)
  return "Scaled Calculated Opening Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_calculated_opening_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_calculated_opening_price, range, 0/0, "Scaled Calculated Opening Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_calculated_opening_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_calculated_opening_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_calculated_opening_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_calculated_opening_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled High Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_high_price = {}

-- Display: Scaled High Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_high_price.display = function(value)
  return "Scaled High Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled High Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_high_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_high_price, range, 0/0, "Scaled High Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.high_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_high_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_high_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.high_price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled High Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_high_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_high_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Implied Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_implied_price = {}

-- Display: Scaled Implied Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_implied_price.display = function(value)
  return "Scaled Implied Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Implied Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_implied_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_implied_price, range, 0/0, "Scaled Implied Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_implied_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_implied_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Implied Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_implied_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_implied_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Instrument Contract Size

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_contract_size = {}

-- Display: Scaled Instrument Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_contract_size.display = function(value)
  return "Scaled Instrument Contract Size: " .. string.format("%.15g", value)
end

-- Composite: Scaled Instrument Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_contract_size.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.decimal_in_contract_size)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_contract_size.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_instrument_contract_size, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_contract_size, range, mantissa, mantissa_display)

  local decimal_in_contract_size_entry = tree.add(field_tree, "Decimal In Contract Size: " .. tostring(record.decimal_in_contract_size))
  tree.set_generated(decimal_in_contract_size_entry)

  return offset + length, value
end

-- Dissect: Scaled Instrument Contract Size
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_contract_size.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_contract_size ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_contract_size.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Instrument Price Quotation Factor

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_price_quotation_factor = {}

-- Display: Scaled Instrument Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_price_quotation_factor.display = function(value)
  return "Scaled Instrument Price Quotation Factor: " .. string.format("%.15g", value)
end

-- Composite: Scaled Instrument Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_price_quotation_factor.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.decimal_in_contract_size)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_price_quotation_factor.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_instrument_price_quotation_factor, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_price_quotation_factor, range, mantissa, mantissa_display)

  local decimal_in_contract_size_entry = tree.add(field_tree, "Decimal In Contract Size: " .. tostring(record.decimal_in_contract_size))
  tree.set_generated(decimal_in_contract_size_entry)

  return offset + length, value
end

-- Dissect: Scaled Instrument Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_price_quotation_factor.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_contract_size ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_price_quotation_factor.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Last Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_last_price = {}

-- Display: Scaled Last Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_last_price.display = function(value)
  return "Scaled Last Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Last Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_last_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_last_price, range, 0/0, "Scaled Last Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_last_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_last_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.last_price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Last Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_last_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_last_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Low Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_low_price = {}

-- Display: Scaled Low Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_low_price.display = function(value)
  return "Scaled Low Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Low Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_low_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_low_price, range, 0/0, "Scaled Low Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.low_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_low_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_low_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.low_price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Low Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_low_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_low_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Open Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_open_price = {}

-- Display: Scaled Open Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_open_price.display = function(value)
  return "Scaled Open Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Open Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_open_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_open_price, range, 0/0, "Scaled Open Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.open_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_open_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_open_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.open_price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Open Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_open_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_open_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price = {}

-- Display: Scaled Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.display = function(value)
  return "Scaled Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_price, range, 0/0, "Scaled Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Settlement Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_settlement_price = {}

-- Display: Scaled Settlement Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_settlement_price.display = function(value)
  return "Scaled Settlement Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Settlement Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_settlement_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()

  if mantissa == Int64(0x00000000, 0x80000000) then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_settlement_price, range, 0/0, "Scaled Settlement Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.settlement_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa:tonumber() / (10 ^ record.decimal_in_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_settlement_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_settlement_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.settlement_price, range, mantissa, mantissa_display)

  local decimal_in_price_entry = tree.add(field_tree, "Decimal In Price: " .. tostring(record.decimal_in_price))
  tree.set_generated(decimal_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Settlement Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_settlement_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_settlement_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Strike Price

hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_strike_price = {}

-- Display: Scaled Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_strike_price.display = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_strike_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int64()
  local value = mantissa:tonumber() / (10 ^ record.decimal_in_strike_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_strike_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.scaled_strike_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.strike_price, range, mantissa, mantissa_display)

  local decimal_in_strike_price_entry = tree.add(field_tree, "Decimal In Strike Price: " .. tostring(record.decimal_in_strike_price))
  tree.set_generated(decimal_in_strike_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Strike Price
hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_strike_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v2_4.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.current
    if record ~= nil and record.decimal_in_strike_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_strike_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Hkex HkexDerivatives CombinedRetrans Omd 2.4
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Trade Statistics Message: Trade information for completed deals

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message = {}

-- Size: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.last_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.session.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.open_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.high_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.low_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size

-- Display: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Last Price: Int64
  index, last_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_last_price.dissect(buffer, index, packet, parent)

  -- Session: Uint8
  index, session = hkex_hkexderivatives_combinedretrans_omd_v2_4.session.dissect(buffer, index, packet, parent)

  -- Open Price: Int64
  index, open_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_open_price.dissect(buffer, index, packet, parent)

  -- High Price: Int64
  index, high_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Int64
  index, low_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_low_price.dissect(buffer, index, packet, parent)

  -- Block Trade Turnover: Uint64
  index, block_trade_turnover = hkex_hkexderivatives_combinedretrans_omd_v2_4.block_trade_turnover.dissect(buffer, index, packet, parent)

  -- Turnover: Uint64
  index, turnover = hkex_hkexderivatives_combinedretrans_omd_v2_4.turnover.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  return index
end

-- Dissect: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_statistics_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Amendment Message: Represents a trade amendment or cancellation.

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message = {}

-- Size: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size

-- Display: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Trade Id: Uint64
  index, trade_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Int64
  index, price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.dissect(buffer, index, packet, parent)

  -- Quantity: Uint32
  index, quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.dissect(buffer, index, packet, parent)

  -- Amendment Execution Time: Uint64
  index, amendment_execution_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.amendment_execution_time.dissect(buffer, index, packet, parent)

  -- Trade State: Uint8
  index, trade_state = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_state.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  return index
end

-- Dissect: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade_amendment_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade: The trade message is generated each time a trade has been performed.

hkex_hkexderivatives_combinedretrans_omd_v2_4.trade = {}

-- Size: Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time.size

-- Display: Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int64
  index, price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.dissect(buffer, index, packet, parent)

  -- Trade Id: Uint64
  index, trade_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_id.dissect(buffer, index, packet, parent)

  -- Combo Trade: Uint8
  index, combo_trade = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_trade.dissect(buffer, index, packet, parent)

  -- Statistics Update: Uint8
  index, statistics_update = hkex_hkexderivatives_combinedretrans_omd_v2_4.statistics_update.dissect(buffer, index, packet, parent)

  -- Match Type: Uint8
  index, match_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.match_type.dissect(buffer, index, packet, parent)

  -- Trade Type: Uint8
  index, trade_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_type.dissect(buffer, index, packet, parent)

  -- Trade Subtype: Uint8
  index, trade_subtype = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_subtype.dissect(buffer, index, packet, parent)

  -- Filler 7: String
  if show.padding then
    index, filler_7 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.size
  end

  -- Quantity: Uint32
  index, quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.dissect(buffer, index, packet, parent)

  -- Trade Time: Uint64
  index, trade_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade
hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.trade, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Thm Trigger: Generated when trading halt is triggered on a particular instrument class.

hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger = {}

-- Size: Thm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.market.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size

-- Display: Thm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Thm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Class Key: Uint32 (record lookup)
  index, instrument_class_key, instrument_class_key_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.lookup(buffer, index, packet, parent)

  -- Market: Uint16
  index, market = hkex_hkexderivatives_combinedretrans_omd_v2_4.market.dissect(buffer, index, packet, parent)

  -- Instrument Group: Uint16
  index, instrument_group = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.dissect(buffer, index, packet, parent)

  -- Modifier: Uint8
  index, modifier = hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.dissect(buffer, index, packet, parent)

  -- Commodity Code: Uint32
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.dissect(buffer, index, packet, parent)

  -- Thm Status: Uint8
  index, thm_status = hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_status.dissect(buffer, index, packet, parent)

  -- Filler 2: 2 Byte
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size
  end

  return index
end

-- Dissect: Thm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.thm_trigger, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Vcm Trigger: Generated when VCM is triggered on a particular instrument.

hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger = {}

-- Size: Vcm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size

-- Display: Vcm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Vcm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Cooling Off Start Time: Uint64
  index, cooling_off_start_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_start_time.dissect(buffer, index, packet, parent)

  -- Cooling Off End Time: Uint64
  index, cooling_off_end_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.cooling_off_end_time.dissect(buffer, index, packet, parent)

  -- Vcm Reference Price: Int64
  index, vcm_reference_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_reference_price.dissect(buffer, index, packet, parent)

  -- Vcm Lower Price: Int64
  index, vcm_lower_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_lower_price.dissect(buffer, index, packet, parent)

  -- Vcm Upper Price: Int64
  index, vcm_upper_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_upper_price.dissect(buffer, index, packet, parent)

  -- Filler 2: 2 Byte
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size
  end

  return index
end

-- Dissect: Vcm Trigger
hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.vcm_trigger, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Commodity And Class Status: Generated whenever a commodity and / or instrument class status
-- changes.

hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status = {}

-- Size: Commodity And Class Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size

-- Display: Commodity And Class Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Commodity And Class Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Commodity Code: Uint32
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.dissect(buffer, index, packet, parent)

  -- Instrument Class Key: Uint32 (record lookup)
  index, instrument_class_key, instrument_class_key_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.lookup(buffer, index, packet, parent)

  -- Suspended: String
  index, suspended = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspended.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size
  end

  return index
end

-- Dissect: Commodity And Class Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_and_class_status, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Status: Generated whenever there is a change to suspension indicator or instrument
-- status.

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status = {}

-- Size: Instrument Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size

-- Display: Instrument Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Suspension Indicator: Uint8
  index, suspension_indicator = hkex_hkexderivatives_combinedretrans_omd_v2_4.suspension_indicator.dissect(buffer, index, packet, parent)

  -- Instrument Status Code: Uint8
  index, instrument_status_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status_code.dissect(buffer, index, packet, parent)

  -- Filler 2: 2 Byte
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size
  end

  return index
end

-- Dissect: Instrument Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_status, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Status: Indicates the state of the Market, Instrument Type, or Class.

hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status = {}

-- Size: Market Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.market.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.state.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size

-- Display: Market Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- State Level: String
  index, state_level = hkex_hkexderivatives_combinedretrans_omd_v2_4.state_level.dissect(buffer, index, packet, parent)

  -- Instrument Class Key: Uint32 (record lookup)
  index, instrument_class_key, instrument_class_key_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.lookup(buffer, index, packet, parent)

  -- Market: Uint16
  index, market = hkex_hkexderivatives_combinedretrans_omd_v2_4.market.dissect(buffer, index, packet, parent)

  -- Instrument Group: Uint16
  index, instrument_group = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.dissect(buffer, index, packet, parent)

  -- Commodity Code: Uint32
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.dissect(buffer, index, packet, parent)

  -- Filler 8: String
  if show.padding then
    index, filler_8 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_8.size
  end

  -- Actual Start Date: String
  index, actual_start_date = hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_date.dissect(buffer, index, packet, parent)

  -- Actual Start Time: String
  index, actual_start_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.actual_start_time.dissect(buffer, index, packet, parent)

  -- Planned Start Date: String
  index, planned_start_date = hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_date.dissect(buffer, index, packet, parent)

  -- Planned Start Time: String
  index, planned_start_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.planned_start_time.dissect(buffer, index, packet, parent)

  -- Trading Session: Uint8
  index, trading_session = hkex_hkexderivatives_combinedretrans_omd_v2_4.trading_session.dissect(buffer, index, packet, parent)

  -- State: Uint16
  index, state = hkex_hkexderivatives_combinedretrans_omd_v2_4.state.dissect(buffer, index, packet, parent)

  -- Filler 2: 2 Byte
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size
  end

  return index
end

-- Dissect: Market Status
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.market_status, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Response

hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response = {}

-- Size: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.size

-- Display: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: Uint16
  index, channel_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.dissect(buffer, index, packet, parent)

  -- Retrans Status: Uint8
  index, retrans_status = hkex_hkexderivatives_combinedretrans_omd_v2_4.retrans_status.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size
  end

  -- Begin Seq Num: Uint32
  index, begin_seq_num = hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Uint32
  index, end_seq_num = hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.retransmission_response, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request

hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request = {}

-- Size: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.size

-- Display: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: Uint16
  index, channel_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.channel_id.dissect(buffer, index, packet, parent)

  -- Filler 2: 2 Byte
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size
  end

  -- Begin Seq Num: Uint32
  index, begin_seq_num = hkex_hkexderivatives_combinedretrans_omd_v2_4.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Uint32
  index, end_seq_num = hkex_hkexderivatives_combinedretrans_omd_v2_4.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.retransmission_request, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Response

hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response = {}

-- Size: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size

-- Display: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Status: Uint8
  index, session_status = hkex_hkexderivatives_combinedretrans_omd_v2_4.session_status.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  return index
end

-- Dissect: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.logon_response, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon

hkex_hkexderivatives_combinedretrans_omd_v2_4.logon = {}

-- Size: Logon
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.username.size

-- Display: Logon
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: String
  index, username = hkex_hkexderivatives_combinedretrans_omd_v2_4.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon
hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.logon, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Complete

hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete = {}

-- Size: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.size

-- Display: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Uint32
  index, last_seq_num = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.refresh_complete, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Combination Definition: Describes the composition of a combination instrument.

hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition = {}

-- Size: Combination Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.size

-- Display: Combination Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Combo Orderbook Id: Uint32
  index, combo_orderbook_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.combo_orderbook_id.dissect(buffer, index, packet, parent)

  -- Leg Orderbook Id: Uint32
  index, leg_orderbook_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_orderbook_id.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  -- Leg Side: Uint8
  index, leg_side = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Int32
  index, leg_ratio = hkex_hkexderivatives_combinedretrans_omd_v2_4.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.combination_definition, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Definition: Describes instrument static data.

hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition = {}

-- Size: Instrument Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.market.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.strike_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_contract_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_price_quotation_factor.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.size

-- Display: Instrument Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32
  index, orderbook_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = hkex_hkexderivatives_combinedretrans_omd_v2_4.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Class Key: Uint32 (record lookup)
  index, instrument_class_key, instrument_class_key_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.lookup(buffer, index, packet, parent)

  -- Exchange: Uint16
  index, exchange = hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.dissect(buffer, index, packet, parent)

  -- Market: Uint16
  index, market = hkex_hkexderivatives_combinedretrans_omd_v2_4.market.dissect(buffer, index, packet, parent)

  -- Instrument Group: Uint16
  index, instrument_group = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.dissect(buffer, index, packet, parent)

  -- Modifier: Uint8
  index, modifier = hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.dissect(buffer, index, packet, parent)

  -- Commodity Code: Uint32
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.dissect(buffer, index, packet, parent)

  -- Last Trading Date: Uint32
  index, last_trading_date = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_trading_date.dissect(buffer, index, packet, parent)

  -- Strike Price: Int64
  index, strike_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  -- Date Time Last Trading: Uint64
  index, date_time_last_trading = hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_last_trading.dissect(buffer, index, packet, parent)

  -- Effective Last Trading Date: Uint32
  index, effective_last_trading_date = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_last_trading_date.dissect(buffer, index, packet, parent)

  -- Date Time First Trading: Uint64
  index, date_time_first_trading = hkex_hkexderivatives_combinedretrans_omd_v2_4.date_time_first_trading.dissect(buffer, index, packet, parent)

  -- Instrument Definition Status Code: Uint8
  index, instrument_definition_status_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition_status_code.dissect(buffer, index, packet, parent)

  -- Decimal In Strike Price: Uint8
  index, decimal_in_strike_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.dissect(buffer, index, packet, parent)

  -- Decimal In Price: Uint8
  index, decimal_in_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.dissect(buffer, index, packet, parent)

  -- Financial Product: String
  index, financial_product = hkex_hkexderivatives_combinedretrans_omd_v2_4.financial_product.dissect(buffer, index, packet, parent)

  -- Put Or Call: Uint8
  index, put_or_call = hkex_hkexderivatives_combinedretrans_omd_v2_4.put_or_call.dissect(buffer, index, packet, parent)

  -- Instrument Contract Size: Uint32
  index, instrument_contract_size = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_contract_size.dissect(buffer, index, packet, parent)

  -- Instrument Price Quotation Factor: Uint32
  index, instrument_price_quotation_factor = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_instrument_price_quotation_factor.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Uint8
  index, number_of_legs = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_legs.dissect(buffer, index, packet, parent)

  -- Vcm Flag: Uint8
  index, vcm_flag = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_flag.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.isin_code.dissect(buffer, index, packet, parent)

  -- Effective Tomorrow: Uint8
  index, effective_tomorrow = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.dissect(buffer, index, packet, parent)

  -- Filler 4: 4 Byte
  if show.padding then
    index, filler_4 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.size
  end

  -- Cache Instrument Definition record by orderbook_id
  if show.records and not packet.visited then
    hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.instrument_definition[orderbook_id] = {
      record_frame = packet.number,
      record_previous = hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.instrument_definition[orderbook_id],
      orderbook_id = orderbook_id,
      symbol = symbol,
      instrument_class_key = instrument_class_key,
    }
  end

  return index
end

-- Dissect: Instrument Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.instrument_definition, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Class Definition: Describes individual instrument classes available from the OMD-D system.

hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition = {}

-- Size: Class Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.market.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.size

-- Display: Class Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Class Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Class Id: String
  index, instrument_class_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_id.dissect(buffer, index, packet, parent)

  -- Instrument Class Key: Uint32
  index, instrument_class_key = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_key.dissect(buffer, index, packet, parent)

  -- Instrument Class Name: String
  index, instrument_class_name = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_class_name.dissect(buffer, index, packet, parent)

  -- Exchange: Uint16
  index, exchange = hkex_hkexderivatives_combinedretrans_omd_v2_4.exchange.dissect(buffer, index, packet, parent)

  -- Market: Uint16
  index, market = hkex_hkexderivatives_combinedretrans_omd_v2_4.market.dissect(buffer, index, packet, parent)

  -- Instrument Group: Uint16
  index, instrument_group = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_group.dissect(buffer, index, packet, parent)

  -- Modifier: Uint8
  index, modifier = hkex_hkexderivatives_combinedretrans_omd_v2_4.modifier.dissect(buffer, index, packet, parent)

  -- Commodity Code: Uint32
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  -- Price Quotation Factor: Uint32
  index, price_quotation_factor = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_quotation_factor.dissect(buffer, index, packet, parent)

  -- Contract Size: Uint32
  index, contract_size = hkex_hkexderivatives_combinedretrans_omd_v2_4.contract_size.dissect(buffer, index, packet, parent)

  -- Decimal In Contract Size: Uint8
  index, decimal_in_contract_size = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_contract_size.dissect(buffer, index, packet, parent)

  -- Decimal In Strike Price: Uint8
  index, decimal_in_strike_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_strike_price.dissect(buffer, index, packet, parent)

  -- Decimal In Price: Uint8
  index, decimal_in_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_price.dissect(buffer, index, packet, parent)

  -- Tick Size: Int64
  index, tick_size = hkex_hkexderivatives_combinedretrans_omd_v2_4.tick_size.dissect(buffer, index, packet, parent)

  -- Tradable: Uint8
  index, tradable = hkex_hkexderivatives_combinedretrans_omd_v2_4.tradable.dissect(buffer, index, packet, parent)

  -- Base Currency: String
  index, base_currency = hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.dissect(buffer, index, packet, parent)

  -- Settlement Currency Id: String
  index, settlement_currency_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_currency_id.dissect(buffer, index, packet, parent)

  -- Effective Tomorrow: Uint8
  index, effective_tomorrow = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.dissect(buffer, index, packet, parent)

  -- Filler 7: String
  if show.padding then
    index, filler_7 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_7.size
  end

  -- Cache Class Definition record by instrument_class_key
  if show.records and not packet.visited then
    hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.class_definition[instrument_class_key] = {
      record_frame = packet.number,
      record_previous = hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.class_definition[instrument_class_key],
      instrument_class_key = instrument_class_key,
      decimal_in_strike_price = decimal_in_strike_price,
      decimal_in_price = decimal_in_price,
      decimal_in_contract_size = decimal_in_contract_size,
    }
  end

  return index
end

-- Dissect: Class Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.class_definition, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Commodity Definition: Describes individual commodities available from the OMD-D system

hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition = {}

-- Size: Commodity Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.size

-- Display: Commodity Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Commodity Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Commodity Code: Uint32
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_code.dissect(buffer, index, packet, parent)

  -- Commodity Name: String
  index, commodity_name = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_name.dissect(buffer, index, packet, parent)

  -- Commodity Id: String
  index, commodity_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_id.dissect(buffer, index, packet, parent)

  -- Underlying Code: String
  index, underlying_code = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_code.dissect(buffer, index, packet, parent)

  -- Underlying Type: String
  index, underlying_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_type.dissect(buffer, index, packet, parent)

  -- Decimal In Underlying Price: Uint8
  index, decimal_in_underlying_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.decimal_in_underlying_price.dissect(buffer, index, packet, parent)

  -- Base Currency: String
  index, base_currency = hkex_hkexderivatives_combinedretrans_omd_v2_4.base_currency.dissect(buffer, index, packet, parent)

  -- Underlying Source: String
  index, underlying_source = hkex_hkexderivatives_combinedretrans_omd_v2_4.underlying_source.dissect(buffer, index, packet, parent)

  -- Ca Created: String
  index, ca_created = hkex_hkexderivatives_combinedretrans_omd_v2_4.ca_created.dissect(buffer, index, packet, parent)

  -- Effective Tomorrow: Uint8
  index, effective_tomorrow = hkex_hkexderivatives_combinedretrans_omd_v2_4.effective_tomorrow.dissect(buffer, index, packet, parent)

  -- Filler 6: 6 Byte
  if show.padding then
    index, filler_6 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.size
  end

  return index
end

-- Dissect: Commodity Definition
hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.commodity_definition, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Request: The Quote Request message is generated whenever market participants request a new
-- quotation

hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request = {}

-- Size: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size

-- Display: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Quote Quantity: Int32
  index, quote_quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_quantity.dissect(buffer, index, packet, parent)

  -- Bid Ask Flag: Uint8
  index, bid_ask_flag = hkex_hkexderivatives_combinedretrans_omd_v2_4.bid_ask_flag.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  return index
end

-- Dissect: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.quote_request, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Clear Message: The Orderbook Clear message is used to inform clients that all existing
-- orders should be removed from both the bid and ask sides of the specified orderbook

hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message = {}

-- Size: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size

-- Display: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.orderbook_clear_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Open Interest Message: Issued to show the Previous Day settlement price and open interest

hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message = {}

-- Size: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.settlement_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.size

-- Display: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Day Indicator: Uint16
  index, day_indicator = hkex_hkexderivatives_combinedretrans_omd_v2_4.day_indicator.dissect(buffer, index, packet, parent)

  -- Filler 6: 6 Byte
  if show.padding then
    index, filler_6 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_6.size
  end

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Settlement Price: Int64
  index, settlement_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_settlement_price.dissect(buffer, index, packet, parent)

  -- Gross Oi: Int32
  index, gross_oi = hkex_hkexderivatives_combinedretrans_omd_v2_4.gross_oi.dissect(buffer, index, packet, parent)

  -- Net Oi: Int32
  index, net_oi = hkex_hkexderivatives_combinedretrans_omd_v2_4.net_oi.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.open_interest_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order: Generated when an existing normal order identified by the OrderID is modified.

hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order = {}

-- Size: Modify Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.size

-- Display: Modify Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int64
  index, price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.dissect(buffer, index, packet, parent)

  -- Quantity: Uint32
  index, quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v2_4.side.dissect(buffer, index, packet, parent)

  -- Filler 2: 2 Byte
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_2.size
  end

  -- Order Type: Uint8
  index, order_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.dissect(buffer, index, packet, parent)

  -- Order Book Position: Uint32
  index, order_book_position = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.dissect(buffer, index, packet, parent)

  -- Business Time: Uint64
  index, business_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.modify_order, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Alert Message: The Market Alert message is generated periodically to relay market
-- announcements and alerts.

hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message = {}

-- Calculate size of: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.source.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.header.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.size

  -- Calculate field size from count
  local content_count = buffer(offset + index - 1, 1):uint()
  index = index + content_count * 320

  return index
end

-- Display: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Alert Id: Uint64
  index, alert_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.alert_id.dissect(buffer, index, packet, parent)

  -- Source: String
  index, source = hkex_hkexderivatives_combinedretrans_omd_v2_4.source.dissect(buffer, index, packet, parent)

  -- Header: Binary
  index, header = hkex_hkexderivatives_combinedretrans_omd_v2_4.header.dissect(buffer, index, packet, parent)

  -- Last Fragment: String
  index, last_fragment = hkex_hkexderivatives_combinedretrans_omd_v2_4.last_fragment.dissect(buffer, index, packet, parent)

  -- Info Type: Uint8
  index, info_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.info_type.dissect(buffer, index, packet, parent)

  -- Priority: String
  index, priority = hkex_hkexderivatives_combinedretrans_omd_v2_4.priority.dissect(buffer, index, packet, parent)

  -- Noof Lines: Uint8
  index, noof_lines = hkex_hkexderivatives_combinedretrans_omd_v2_4.noof_lines.dissect(buffer, index, packet, parent)

  -- Repeating: Content
  for content_index = 1, noof_lines do
    index, content = hkex_hkexderivatives_combinedretrans_omd_v2_4.content.dissect(buffer, index, packet, parent, content_index)
  end

  return index
end

-- Dissect: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.market_alert_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Implied Volatility Message: Contains implied volitility

hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message = {}

-- Size: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.size

-- Display: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Implied Volatility: Uint32
  index, implied_volatility = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.implied_volatility_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delete Order: Generated when an existing normal order identified by OrderBookID, OrderID and Side
-- is deleted.

hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order = {}

-- Size: Delete Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size

-- Display: Delete Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v2_4.side.dissect(buffer, index, packet, parent)

  -- Business Time: Uint64
  index, business_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size
  end

  return index
end

-- Dissect: Delete Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.delete_order, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Disaster Recovery Signal Message: The Disaster Recovery Signal message is sent on a dedicated
-- multicast channel whenever a site failover scenario is triggered

hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message = {}

-- Size: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.size

-- Display: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dr Status: Uint32
  index, dr_status = hkex_hkexderivatives_combinedretrans_omd_v2_4.dr_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.disaster_recovery_signal_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Reset: The Sequence Reset message is sent on each multicast channel at start of day

hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset = {}

-- Size: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.size

-- Display: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Seq No: Uint32
  index, new_seq_no = hkex_hkexderivatives_combinedretrans_omd_v2_4.new_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.sequence_reset, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Calculated Opening Price Message: The Calculated Opening Price (COP) message indicates an
-- instrument's theoretical opening price during the pre-opening phases of the market prior to an
-- auction

hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message = {}

-- Size: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.size

-- Display: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Calculated Opening Price: Int64
  index, calculated_opening_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_calculated_opening_price.dissect(buffer, index, packet, parent)

  -- Filler 4: 4 Byte
  if show.padding then
    index, filler_4 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_4.size
  end

  -- Calculated Opening Quantity: Uint64
  index, calculated_opening_quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.calculated_opening_price_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Book Entry: The aggregate order book is sent whenever there is a orderbook change

hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry = {}

-- Size: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.size

-- Display: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.fields = function(buffer, offset, packet, parent, book_entry_index)
  local index = offset

  -- Implicit Book Entry Index
  if book_entry_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.book_entry_index, book_entry_index)
    tree.set_generated(iteration)
  end

  -- Aggregate Quantity: Uint32
  index, aggregate_quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_quantity.dissect(buffer, index, packet, parent)

  -- Aggregate Imp Quantity: Uint32
  index, aggregate_imp_quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_imp_quantity.dissect(buffer, index, packet, parent)

  -- Price: Int64
  index, price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Uint16
  index, number_of_orders = hkex_hkexderivatives_combinedretrans_omd_v2_4.number_of_orders.dissect(buffer, index, packet, parent)

  -- Book Entry Side: Uint8
  index, book_entry_side = hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry_side.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size
  end

  -- Price Level: Uint8
  index, price_level = hkex_hkexderivatives_combinedretrans_omd_v2_4.price_level.dissect(buffer, index, packet, parent)

  -- Update Action: Uint8
  index, update_action = hkex_hkexderivatives_combinedretrans_omd_v2_4.update_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.dissect = function(buffer, offset, packet, parent, book_entry_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.book_entry, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.fields(buffer, offset, packet, parent, book_entry_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.fields(buffer, offset, packet, parent, book_entry_index)
  end
end

-----------------------------------------------------------------------
-- Aggregate Order Book Update Message: The aggregate order book is sent whenever there is a
-- orderbook change

hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message = {}

-- Calculate size of: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.size

  -- Calculate field size from count
  local book_entry_count = buffer(offset + index - 1, 1):uint()
  index = index + book_entry_count * 22

  return index
end

-- Display: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_3.size
  end

  -- No Entries: Uint8
  index, no_entries = hkex_hkexderivatives_combinedretrans_omd_v2_4.no_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Book Entry
  for book_entry_index = 1, no_entries do
    index, book_entry = hkex_hkexderivatives_combinedretrans_omd_v2_4.book_entry.dissect(buffer, index, packet, parent, book_entry_index)
  end

  return index
end

-- Dissect: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_order_book_update_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Aggregate Implied Quantity: Generated whenever there is an update on implied order at the given
-- implied price.

hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity = {}

-- Size: Aggregate Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size

-- Display: Aggregate Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Aggregate Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Implied Price: Int64
  index, implied_price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_implied_price.dissect(buffer, index, packet, parent)

  -- Implied Quantity: Uint64
  index, implied_quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_quantity.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v2_4.side.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size
  end

  return index
end

-- Dissect: Aggregate Implied Quantity
hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.aggregate_implied_quantity, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order: Generated when a new normal order is inserted into the order book.

hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order = {}

-- Size: Add Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size

-- Display: Add Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int64
  index, price = hkex_hkexderivatives_combinedretrans_omd_v2_4.scaled_price.dissect(buffer, index, packet, parent)

  -- Quantity: Uint32
  index, quantity = hkex_hkexderivatives_combinedretrans_omd_v2_4.quantity.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v2_4.side.dissect(buffer, index, packet, parent)

  -- Lot Type: Uint8
  index, lot_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.lot_type.dissect(buffer, index, packet, parent)

  -- Order Type: Uint8
  index, order_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_type.dissect(buffer, index, packet, parent)

  -- Order Book Position: Uint32
  index, order_book_position = hkex_hkexderivatives_combinedretrans_omd_v2_4.order_book_position.dissect(buffer, index, packet, parent)

  -- Business Time: Uint64
  index, business_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.business_time.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v2_4.filler_1.size
  end

  return index
end

-- Dissect: Add Order
hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.add_order, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

hkex_hkexderivatives_combinedretrans_omd_v2_4.payload = {}

-- Dispatch: Payload
hkex_hkexderivatives_combinedretrans_omd_v2_4.payload.dispatch = {
  [330] = hkex_hkexderivatives_combinedretrans_omd_v2_4.add_order.dissect,
  [337] = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_implied_quantity.dissect,
  [353] = hkex_hkexderivatives_combinedretrans_omd_v2_4.aggregate_order_book_update_message.dissect,
  [364] = hkex_hkexderivatives_combinedretrans_omd_v2_4.calculated_opening_price_message.dissect,
  [100] = hkex_hkexderivatives_combinedretrans_omd_v2_4.sequence_reset.dissect,
  [105] = hkex_hkexderivatives_combinedretrans_omd_v2_4.disaster_recovery_signal_message.dissect,
  [332] = hkex_hkexderivatives_combinedretrans_omd_v2_4.delete_order.dissect,
  [367] = hkex_hkexderivatives_combinedretrans_omd_v2_4.implied_volatility_message.dissect,
  [323] = hkex_hkexderivatives_combinedretrans_omd_v2_4.market_alert_message.dissect,
  [331] = hkex_hkexderivatives_combinedretrans_omd_v2_4.modify_order.dissect,
  [366] = hkex_hkexderivatives_combinedretrans_omd_v2_4.open_interest_message.dissect,
  [335] = hkex_hkexderivatives_combinedretrans_omd_v2_4.orderbook_clear_message.dissect,
  [336] = hkex_hkexderivatives_combinedretrans_omd_v2_4.quote_request.dissect,
  [301] = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_definition.dissect,
  [302] = hkex_hkexderivatives_combinedretrans_omd_v2_4.class_definition.dissect,
  [303] = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_definition.dissect,
  [305] = hkex_hkexderivatives_combinedretrans_omd_v2_4.combination_definition.dissect,
  [203] = hkex_hkexderivatives_combinedretrans_omd_v2_4.refresh_complete.dissect,
  [101] = hkex_hkexderivatives_combinedretrans_omd_v2_4.logon.dissect,
  [102] = hkex_hkexderivatives_combinedretrans_omd_v2_4.logon_response.dissect,
  [201] = hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_request.dissect,
  [202] = hkex_hkexderivatives_combinedretrans_omd_v2_4.retransmission_response.dissect,
  [320] = hkex_hkexderivatives_combinedretrans_omd_v2_4.market_status.dissect,
  [321] = hkex_hkexderivatives_combinedretrans_omd_v2_4.instrument_status.dissect,
  [322] = hkex_hkexderivatives_combinedretrans_omd_v2_4.commodity_and_class_status.dissect,
  [324] = hkex_hkexderivatives_combinedretrans_omd_v2_4.vcm_trigger.dissect,
  [325] = hkex_hkexderivatives_combinedretrans_omd_v2_4.thm_trigger.dissect,
  [350] = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade.dissect,
  [356] = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_amendment_message.dissect,
  [360] = hkex_hkexderivatives_combinedretrans_omd_v2_4.trade_statistics_message.dissect,
}

-- Dissect: Payload
hkex_hkexderivatives_combinedretrans_omd_v2_4.payload.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = hkex_hkexderivatives_combinedretrans_omd_v2_4.payload.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Msg Header: Omd message header

hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header = {}

-- Size: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.size

-- Display: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Size: 2 Byte Unsigned Fixed Width Integer
  index, msg_size = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_size.dissect(buffer, index, packet, parent)

  -- Msg Type: 2 Byte Unsigned Fixed Width Integer Enum with 30 values
  index, msg_type = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.msg_header, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

hkex_hkexderivatives_combinedretrans_omd_v2_4.message = {}

-- Display: Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Msg Header: Struct of 2 fields
  index, msg_header = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 30 branches
  index = hkex_hkexderivatives_combinedretrans_omd_v2_4.payload.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Message
hkex_hkexderivatives_combinedretrans_omd_v2_4.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(hkex_hkexderivatives_combinedretrans_omd_v2_4.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(hkex_hkexderivatives_combinedretrans_omd_v2_4.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Message Buffer: The packet's message area: the messages it counts, or one ZliB block holding them

hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer = {}

-- Size of Message Buffer: not written, it needs Msg Count passed down from Packet

-- Display: Message Buffer
hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Buffer
hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer.fields = function(buffer, offset, packet, parent, msg_count)
  local index = offset

  -- Repeating: Message
  for message_index = 1, msg_count do

    -- Dependency element: Msg Size
    local msg_size = buffer(index, 2):le_uint()

    -- Runtime Size Of: Message
    index, message = hkex_hkexderivatives_combinedretrans_omd_v2_4.message.dissect(buffer, index, packet, parent, msg_size, message_index)
  end

  return index
end

-- Dissect: Message Buffer
hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer.dissect = function(buffer, offset, packet, parent, msg_count)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.message_buffer, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer.fields(buffer, offset, packet, parent, msg_count)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer.fields(buffer, offset, packet, parent, msg_count)
  end
end

-----------------------------------------------------------------------
-- Packet Header: Omd packet header (byte-identical to the Udp form; SeqNum and SendTime set to 0 on
-- Tcp per §3.5)

hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header = {}

-- Size: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.size =
  hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.size + 
  hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time.size

-- Display: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = hkex_hkexderivatives_combinedretrans_omd_v2_4.pkt_size.dissect(buffer, index, packet, parent)

  -- Msg Count: 1 Byte Unsigned Fixed Width Integer
  index, msg_count = hkex_hkexderivatives_combinedretrans_omd_v2_4.msg_count.dissect(buffer, index, packet, parent)

  -- Compression Mode: 1 Byte Unsigned Fixed Width Integer Enum with 2 values
  index, compression_mode = hkex_hkexderivatives_combinedretrans_omd_v2_4.compression_mode.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = hkex_hkexderivatives_combinedretrans_omd_v2_4.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Unsigned Fixed Width Integer
  index, send_time = hkex_hkexderivatives_combinedretrans_omd_v2_4.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.fields.packet_header, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Omd Tcp Packet

hkex_hkexderivatives_combinedretrans_omd_v2_4.packet = {}

-- Verify required size of Tcp packet
hkex_hkexderivatives_combinedretrans_omd_v2_4.packet.requiredsize = function(buffer)
  return buffer:len() >= hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.size
end

-- Dissect Packet
hkex_hkexderivatives_combinedretrans_omd_v2_4.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Count
  local msg_count = buffer(2, 1):uint()

  -- Dependency element: Compression Mode
  local compression_mode = buffer(index - 13, 1):uint()

  local message_buffer_conversion = compression_mode == 1

  local message_buffer_source_buffer = buffer
  local message_buffer_source_index = index
  if message_buffer_conversion then
    buffer = zlib_decompress(buffer(index, buffer:len() - index))
    index = 0
  end

  -- Message Buffer: Struct of 1 fields
  index, message_buffer = hkex_hkexderivatives_combinedretrans_omd_v2_4.message_buffer.dissect(buffer, index, packet, parent, msg_count)

  -- Resume the original buffer after the converted Message Buffer
  if message_buffer_conversion then
    buffer = message_buffer_source_buffer
    index = message_buffer_source_buffer:len()
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.init()
  hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.class_definition = {}
  hkex_hkexderivatives_combinedretrans_omd_v2_4.captured.instrument_definition = {}
end

-- Dissector for Hkex HkexDerivatives CombinedRetrans Omd 2.4
function omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < hkex_hkexderivatives_combinedretrans_omd_v2_4.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 16 then
      parent:add_proto_expert_info(omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.experts.pkt_size_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v2_4, buffer(index, size), omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.description, "("..size.." Bytes)")
    hkex_hkexderivatives_combinedretrans_omd_v2_4.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
hkex_hkexderivatives_combinedretrans_omd_v2_4.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local msg_type = buffer(18, 2):le_uint()

  -- Add Order
  if msg_type == 330 then
    return true
  end

  -- Aggregate Implied Quantity
  if msg_type == 337 then
    return true
  end

  -- Aggregate Order Book Update Message
  if msg_type == 353 then
    return true
  end

  -- Calculated Opening Price Message
  if msg_type == 364 then
    return true
  end

  -- Sequence Reset
  if msg_type == 100 then
    return true
  end

  -- Disaster Recovery Signal Message
  if msg_type == 105 then
    return true
  end

  -- Delete Order
  if msg_type == 332 then
    return true
  end

  -- Implied Volatility Message
  if msg_type == 367 then
    return true
  end

  -- Market Alert Message
  if msg_type == 323 then
    return true
  end

  -- Modify Order
  if msg_type == 331 then
    return true
  end

  -- Open Interest Message
  if msg_type == 366 then
    return true
  end

  -- Orderbook Clear Message
  if msg_type == 335 then
    return true
  end

  -- Quote Request
  if msg_type == 336 then
    return true
  end

  -- Commodity Definition
  if msg_type == 301 then
    return true
  end

  -- Class Definition
  if msg_type == 302 then
    return true
  end

  -- Instrument Definition
  if msg_type == 303 then
    return true
  end

  -- Combination Definition
  if msg_type == 305 then
    return true
  end

  -- Refresh Complete
  if msg_type == 203 then
    return true
  end

  -- Logon
  if msg_type == 101 then
    return true
  end

  -- Logon Response
  if msg_type == 102 then
    return true
  end

  -- Retransmission Request
  if msg_type == 201 then
    return true
  end

  -- Retransmission Response
  if msg_type == 202 then
    return true
  end

  -- Market Status
  if msg_type == 320 then
    return true
  end

  -- Instrument Status
  if msg_type == 321 then
    return true
  end

  -- Commodity And Class Status
  if msg_type == 322 then
    return true
  end

  -- Vcm Trigger
  if msg_type == 324 then
    return true
  end

  -- Thm Trigger
  if msg_type == 325 then
    return true
  end

  -- Trade
  if msg_type == 350 then
    return true
  end

  -- Trade Amendment Message
  if msg_type == 356 then
    return true
  end

  -- Trade Statistics Message
  if msg_type == 360 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Hkex HkexDerivatives CombinedRetrans Omd 2.4 (Tcp)
local function omi_hkex_hkexderivatives_combinedretrans_omd_v2_4_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not hkex_hkexderivatives_combinedretrans_omd_v2_4.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not hkex_hkexderivatives_combinedretrans_omd_v2_4.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_hkex_hkexderivatives_combinedretrans_omd_v2_4
  omi_hkex_hkexderivatives_combinedretrans_omd_v2_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Hkex HkexDerivatives CombinedRetrans Omd 2.4
omi_hkex_hkexderivatives_combinedretrans_omd_v2_4:register_heuristic("tcp", omi_hkex_hkexderivatives_combinedretrans_omd_v2_4_tcp_heuristic)

-- Register Hkex HkexDerivatives CombinedRetrans Omd 2.4 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_hkex_hkexderivatives_combinedretrans_omd_v2_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Hong Kong Exchanges and Clearing
--   Version: 2.4
--   Date: Friday, December 4, 2026
--   Specification: HKEX_OMD_Derivatives_Binary_Interface_Specifications_v2_4.pdf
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
