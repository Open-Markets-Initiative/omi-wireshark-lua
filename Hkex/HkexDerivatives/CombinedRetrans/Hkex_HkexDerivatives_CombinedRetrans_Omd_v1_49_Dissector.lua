-----------------------------------------------------------------------
-- Hkex HkexDerivatives CombinedRetrans Omd v1.49 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Hong Kong Exchanges and Clearing
--   Version: 1.49
--   Publication: Thursday, June 18, 2026
--   Model: Hkex.HkexDerivatives.CombinedRetrans.Omd.v1.49
--   Specification: HKEX_OMD_Derivatives_Binary_Interface_Specifications_v1-49.pdf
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

-- Hkex HkexDerivatives CombinedRetrans Omd 1.49 Protocol
local omi_hkex_hkexderivatives_combinedretrans_omd_v1_49 = Proto("Omi.Hkex.HkexDerivatives.CombinedRetrans.Omd.v1.49", "Hkex HkexDerivatives CombinedRetrans Omd 1.49")

-- Protocol table
local hkex_hkexderivatives_combinedretrans_omd_v1_49 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Hkex HkexDerivatives CombinedRetrans Omd 1.49 Fields
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.actual_start_date = ProtoField.new("Actual Start Date", "hkex.hkexderivatives.combinedretrans.omd.v1.49.actualstartdate", ftypes.STRING, nil, nil, nil, "UTC Start Date")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.actual_start_time = ProtoField.new("Actual Start Time", "hkex.hkexderivatives.combinedretrans.omd.v1.49.actualstarttime", ftypes.STRING, nil, nil, nil, "UTC Start Time If specified it is a")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.aggregate_quantity = ProtoField.new("Aggregate Quantity", "hkex.hkexderivatives.combinedretrans.omd.v1.49.aggregatequantity", ftypes.UINT64, nil, nil, nil, "Aggregated number of shares")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.alert_id = ProtoField.new("Alert Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.alertid", ftypes.UINT16, nil, nil, nil, "The reference ID for this alert,")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.bait_or_implied_order = ProtoField.new("Bait Or Implied Order", "hkex.hkexderivatives.combinedretrans.omd.v1.49.baitorimpliedorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.base_currency = ProtoField.new("Base Currency", "hkex.hkexderivatives.combinedretrans.omd.v1.49.basecurrency", ftypes.STRING, nil, nil, nil, "underlying The representation of the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v1.49.beginseqnum", ftypes.UINT32, nil, nil, nil, "Beginning of sequence")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.bid_ask_flag = ProtoField.new("Bid Ask Flag", "hkex.hkexderivatives.combinedretrans.omd.v1.49.bidaskflag", ftypes.UINT8, nil, nil, nil, "Indicates if the quote request is for a Bid or Ask or both")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.book_entry = ProtoField.new("Book Entry", "hkex.hkexderivatives.combinedretrans.omd.v1.49.bookentry", ftypes.STRING, nil, nil, nil, "The aggregate order book is sent whenever there is a orderbook change")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.buy_write = ProtoField.new("Buy Write", "hkex.hkexderivatives.combinedretrans.omd.v1.49.buywrite", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.calculated_opening_price = ProtoField.new("Calculated Opening Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.calculatedopeningprice", ftypes.INT32)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.channel_id = ProtoField.new("Channel Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.channelid", ftypes.UINT16, nil, nil, nil, "Multicast Channel ID to which")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.combo_group_id = ProtoField.new("Combo Group Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.combogroupid", ftypes.UINT32, nil, nil, nil, "Used to group combo and")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.combo_orderbook_id = ProtoField.new("Combo Orderbook Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.comboorderbookid", ftypes.UINT32, nil, nil, nil, "Numerical identifier of the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_code = ProtoField.new("Commodity Code", "hkex.hkexderivatives.combinedretrans.omd.v1.49.commoditycode", ftypes.UINT16, nil, nil, nil, "Numerical identifier of the Underlying This")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_id = ProtoField.new("Commodity Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.commodityid", ftypes.STRING, nil, nil, nil, "Commodity ID of the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_name = ProtoField.new("Commodity Name", "hkex.hkexderivatives.combinedretrans.omd.v1.49.commodityname", ftypes.STRING, nil, nil, nil, "Descriptive Name of the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.compression_mode = ProtoField.new("Compression Mode", "hkex.hkexderivatives.combinedretrans.omd.v1.49.compressionmode", ftypes.UINT8, nil, nil, nil, "Indicates if compression is applied on messages in the packet")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.content = ProtoField.new("Content", "hkex.hkexderivatives.combinedretrans.omd.v1.49.content", ftypes.BYTES, nil, nil, nil, "Market Alert Content")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.contract_size = ProtoField.new("Contract Size", "hkex.hkexderivatives.combinedretrans.omd.v1.49.contractsize", ftypes.UINT32, nil, nil, nil, "Number of Underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.contract_size_extended = ProtoField.new("Contract Size Extended", "hkex.hkexderivatives.combinedretrans.omd.v1.49.contractsizeextended", ftypes.INT64, nil, nil, nil, "Number of Underlying entities per contract")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.convert_to_aggressive = ProtoField.new("Convert To Aggressive", "hkex.hkexderivatives.combinedretrans.omd.v1.49.converttoaggressive", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.country = ProtoField.new("Country", "hkex.hkexderivatives.combinedretrans.omd.v1.49.country", ftypes.UINT8, nil, nil, nil, "Country Identifier")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_first_trading_utc = ProtoField.new("Date Time First Trading", "hkex.hkexderivatives.combinedretrans.omd.v1.49.datetimefirsttrading.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The first trading date/time of the Series in UTC timestamp (nanoseconds since 1970), precision to the nearest second. 0 = Not Applicable.")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_first_trading = ProtoField.new("Date Time First Trading", "hkex.hkexderivatives.combinedretrans.omd.v1.49.datetimefirsttrading", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The first trading date/time of the Series in UTC timestamp (nanoseconds since 1970), precision to the nearest second. 0 = Not Applicable.")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_last_trading_utc = ProtoField.new("Date Time Last Trading", "hkex.hkexderivatives.combinedretrans.omd.v1.49.datetimelasttrading.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The last trading date/time of the Series in UTC timestamp (nanoseconds since 1970), precision to the nearest second. 0 = Not Applicable.")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_last_trading = ProtoField.new("Date Time Last Trading", "hkex.hkexderivatives.combinedretrans.omd.v1.49.datetimelasttrading", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The last trading date/time of the Series in UTC timestamp (nanoseconds since 1970), precision to the nearest second. 0 = Not Applicable.")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.day_indicator = ProtoField.new("Day Indicator", "hkex.hkexderivatives.combinedretrans.omd.v1.49.dayindicator", ftypes.UINT16, nil, nil, nil, "Session indicator used to")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_count = ProtoField.new("Deal Count", "hkex.hkexderivatives.combinedretrans.omd.v1.49.dealcount", ftypes.UINT32, nil, nil, nil, "Deal Count of the current business")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_info = ProtoField.new("Deal Info", "hkex.hkexderivatives.combinedretrans.omd.v1.49.dealinfo", ftypes.STRING, nil, nil, nil, "Trade condition bitmap")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_source = ProtoField.new("Deal Source", "hkex.hkexderivatives.combinedretrans.omd.v1.49.dealsource", ftypes.UINT8, nil, nil, nil, "Deal Source of the last trade")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_type = ProtoField.new("Deal Type", "hkex.hkexderivatives.combinedretrans.omd.v1.49.dealtype", ftypes.STRING, nil, nil, nil, "Deal type bitmap")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_contract_size = ProtoField.new("Decimal In Contract Size", "hkex.hkexderivatives.combinedretrans.omd.v1.49.decimalincontractsize", ftypes.UINT16, nil, nil, nil, "in the Contract Size and the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_premium = ProtoField.new("Decimal In Premium", "hkex.hkexderivatives.combinedretrans.omd.v1.49.decimalinpremium", ftypes.UINT16, nil, nil, nil, "The number of decimals")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_strike_price = ProtoField.new("Decimal In Strike Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.decimalinstrikeprice", ftypes.UINT16, nil, nil, nil, "Number of implicit decimals")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_underlying_price = ProtoField.new("Decimal In Underlying Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.decimalinunderlyingprice", ftypes.UINT16, nil, nil, nil, "Number of implicit decimals in the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.dr_status = ProtoField.new("Dr Status", "hkex.hkexderivatives.combinedretrans.omd.v1.49.drstatus", ftypes.UINT32, nil, nil, nil, "Status during site failover")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.effective_exp_date = ProtoField.new("Effective Exp Date", "hkex.hkexderivatives.combinedretrans.omd.v1.49.effectiveexpdate", ftypes.STRING, nil, nil, nil, "The effective expiration date is the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.effective_tomorrow = ProtoField.new("Effective Tomorrow", "hkex.hkexderivatives.combinedretrans.omd.v1.49.effectivetomorrow", ftypes.UINT8, nil, nil, nil, "This declaration is for series to be traded the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.end_seq_num = ProtoField.new("End Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v1.49.endseqnum", ftypes.UINT32, nil, nil, nil, "Message sequence number of")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.expiration_date = ProtoField.new("Expiration Date", "hkex.hkexderivatives.combinedretrans.omd.v1.49.expirationdate", ftypes.STRING, nil, nil, nil, "Expiry date of the series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.expiry_date = ProtoField.new("Expiry Date", "hkex.hkexderivatives.combinedretrans.omd.v1.49.expirydate", ftypes.UINT16, nil, nil, nil, "Expiry date of the series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.fill_and_kill_immediately = ProtoField.new("Fill And Kill Immediately", "hkex.hkexderivatives.combinedretrans.omd.v1.49.fillandkillimmediately", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Fill-and-kill immediately")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_1 = ProtoField.new("Filler 1", "hkex.hkexderivatives.combinedretrans.omd.v1.49.filler1", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_2 = ProtoField.new("Filler 2", "hkex.hkexderivatives.combinedretrans.omd.v1.49.filler2", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_3 = ProtoField.new("Filler 3", "hkex.hkexderivatives.combinedretrans.omd.v1.49.filler3", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_4 = ProtoField.new("Filler 4", "hkex.hkexderivatives.combinedretrans.omd.v1.49.filler4", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_6 = ProtoField.new("Filler 6", "hkex.hkexderivatives.combinedretrans.omd.v1.49.filler6", ftypes.BYTES, nil, nil, nil, "Padding")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.financial_product = ProtoField.new("Financial Product", "hkex.hkexderivatives.combinedretrans.omd.v1.49.financialproduct", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.firm_color_disabled = ProtoField.new("Firm Color Disabled", "hkex.hkexderivatives.combinedretrans.omd.v1.49.firmcolordisabled", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.force = ProtoField.new("Force", "hkex.hkexderivatives.combinedretrans.omd.v1.49.force", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.gross_oi = ProtoField.new("Gross Oi", "hkex.hkexderivatives.combinedretrans.omd.v1.49.grossoi", ftypes.INT32, nil, nil, nil, "If DayIndicator = 1,")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.header = ProtoField.new("Header", "hkex.hkexderivatives.combinedretrans.omd.v1.49.header", ftypes.BYTES)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.high = ProtoField.new("High", "hkex.hkexderivatives.combinedretrans.omd.v1.49.high", ftypes.INT32, nil, nil, nil, "Highest price paid for the series calculated after all trades")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.implied_volatility = ProtoField.new("Implied Volatility", "hkex.hkexderivatives.combinedretrans.omd.v1.49.impliedvolatility", ftypes.DOUBLE, nil, nil, nil, "Implied Volatility. 4 implied decimal places")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.info_type = ProtoField.new("Info Type", "hkex.hkexderivatives.combinedretrans.omd.v1.49.infotype", ftypes.UINT8, nil, nil, nil, "Information Type")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument = ProtoField.new("Instrument", "hkex.hkexderivatives.combinedretrans.omd.v1.49.instrument", ftypes.UINT8, nil, nil, nil, "Instrument Group")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument_class_id = ProtoField.new("Instrument Class Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.instrumentclassid", ftypes.STRING, nil, nil, nil, "The ASCII representation of")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument_class_name = ProtoField.new("Instrument Class Name", "hkex.hkexderivatives.combinedretrans.omd.v1.49.instrumentclassname", ftypes.STRING, nil, nil, nil, "The full ASCII representation")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument_group = ProtoField.new("Instrument Group", "hkex.hkexderivatives.combinedretrans.omd.v1.49.instrumentgroup", ftypes.UINT8, nil, nil, nil, "Instrument Group This field")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.internal_trade_or_cross = ProtoField.new("Internal Trade Or Cross", "hkex.hkexderivatives.combinedretrans.omd.v1.49.internaltradeorcross", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Internal Trade / Crossing")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.is_fractions = ProtoField.new("Is Fractions", "hkex.hkexderivatives.combinedretrans.omd.v1.49.isfractions", ftypes.STRING, nil, nil, nil, "Is the premium internally")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.isin_code = ProtoField.new("Isin Code", "hkex.hkexderivatives.combinedretrans.omd.v1.49.isincode", ftypes.STRING, nil, nil, nil, "A code which uniquely identifies a specific")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.last_fragment = ProtoField.new("Last Fragment", "hkex.hkexderivatives.combinedretrans.omd.v1.49.lastfragment", ftypes.STRING, nil, nil, nil, "Indicates whether this message is")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.last_seq_num = ProtoField.new("Last Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v1.49.lastseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number with which the refresh is synchronized")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.late_trade = ProtoField.new("Late Trade", "hkex.hkexderivatives.combinedretrans.omd.v1.49.latetrade", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.leg_orderbook_id = ProtoField.new("Leg Orderbook Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.legorderbookid", ftypes.UINT32, nil, nil, nil, "This is the orderbook identification")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.leg_ratio = ProtoField.new("Leg Ratio", "hkex.hkexderivatives.combinedretrans.omd.v1.49.legratio", ftypes.INT32, nil, nil, nil, "Relative numbers of bid and ask")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.leg_side = ProtoField.new("Leg Side", "hkex.hkexderivatives.combinedretrans.omd.v1.49.legside", ftypes.STRING, nil, nil, nil, "Identifies whether the leg within")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.locked = ProtoField.new("Locked", "hkex.hkexderivatives.combinedretrans.omd.v1.49.locked", ftypes.UINT8, nil, nil, nil, "Specifics if the underlying is locked")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.lot_type = ProtoField.new("Lot Type", "hkex.hkexderivatives.combinedretrans.omd.v1.49.lottype", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.low = ProtoField.new("Low", "hkex.hkexderivatives.combinedretrans.omd.v1.49.low", ftypes.INT32, nil, nil, nil, "Lowest price paid for the series trades, trades cancellations")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market = ProtoField.new("Market", "hkex.hkexderivatives.combinedretrans.omd.v1.49.market", ftypes.UINT8, nil, nil, nil, "Market Code")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market_bid = ProtoField.new("Market Bid", "hkex.hkexderivatives.combinedretrans.omd.v1.49.marketbid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.message_buffer = ProtoField.new("Message Buffer", "hkex.hkexderivatives.combinedretrans.omd.v1.49.messagebuffer", ftypes.STRING, nil, nil, nil, "The packet's message area: the messages it counts, or one ZliB block holding them")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.modifier = ProtoField.new("Modifier", "hkex.hkexderivatives.combinedretrans.omd.v1.49.modifier", ftypes.UINT8, nil, nil, nil, "Expiration date modified")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_count = ProtoField.new("Msg Count", "hkex.hkexderivatives.combinedretrans.omd.v1.49.msgcount", ftypes.UINT8, nil, nil, nil, "Number of messages included in the packet")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_size = ProtoField.new("Msg Size", "hkex.hkexderivatives.combinedretrans.omd.v1.49.msgsize", ftypes.UINT16, nil, nil, nil, "Length of the message")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_type = ProtoField.new("Msg Type", "hkex.hkexderivatives.combinedretrans.omd.v1.49.msgtype", ftypes.UINT16, nil, nil, nil, "Code identifying this message type")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.net_oi = ProtoField.new("Net Oi", "hkex.hkexderivatives.combinedretrans.omd.v1.49.netoi", ftypes.INT32, nil, nil, nil, "If DayIndicator =1,")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.new_seq_no = ProtoField.new("New Seq No", "hkex.hkexderivatives.combinedretrans.omd.v1.49.newseqno", ftypes.UINT32, nil, nil, nil, "New sequence number")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.no_entries = ProtoField.new("No Entries", "hkex.hkexderivatives.combinedretrans.omd.v1.49.noentries", ftypes.UINT8, nil, nil, nil, "Number of book entries within")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.no_lines = ProtoField.new("No Lines", "hkex.hkexderivatives.combinedretrans.omd.v1.49.nolines", ftypes.UINT8, nil, nil, nil, "Maximum 3 lines")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.nominal_value = ProtoField.new("Nominal Value", "hkex.hkexderivatives.combinedretrans.omd.v1.49.nominalvalue", ftypes.INT64, nil, nil, nil, "Nominal Value of the Commodity")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_decimals_price = ProtoField.new("Number Of Decimals Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.numberofdecimalsprice", ftypes.UINT16, nil, nil, nil, "The number of decimals used in")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_legs = ProtoField.new("Number Of Legs", "hkex.hkexderivatives.combinedretrans.omd.v1.49.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_lots = ProtoField.new("Number Of Lots", "hkex.hkexderivatives.combinedretrans.omd.v1.49.numberoflots", ftypes.INT32)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_orders = ProtoField.new("Number Of Orders", "hkex.hkexderivatives.combinedretrans.omd.v1.49.numberoforders", ftypes.UINT32)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.occurred_at_cross = ProtoField.new("Occurred At Cross", "hkex.hkexderivatives.combinedretrans.omd.v1.49.occurredatcross", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.off_market = ProtoField.new("Off Market", "hkex.hkexderivatives.combinedretrans.omd.v1.49.offmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.open = ProtoField.new("Open", "hkex.hkexderivatives.combinedretrans.omd.v1.49.open", ftypes.INT32, nil, nil, nil, "Price of the first committed")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_book_position = ProtoField.new("Order Book Position", "hkex.hkexderivatives.combinedretrans.omd.v1.49.orderbookposition", ftypes.UINT32, nil, nil, nil, "Order rank information for the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_id = ProtoField.new("Order Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier per series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_quantity = ProtoField.new("Order Quantity", "hkex.hkexderivatives.combinedretrans.omd.v1.49.orderquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_type = ProtoField.new("Order Type", "hkex.hkexderivatives.combinedretrans.omd.v1.49.ordertype", ftypes.STRING, nil, nil, nil, "Order type bitmap")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.orderbook_id = ProtoField.new("Orderbook Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.orderbookid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies a series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.override_crossing = ProtoField.new("Override Crossing", "hkex.hkexderivatives.combinedretrans.omd.v1.49.overridecrossing", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.pkt_size = ProtoField.new("Pkt Size", "hkex.hkexderivatives.combinedretrans.omd.v1.49.pktsize", ftypes.UINT16, nil, nil, nil, "Size of the packet including this field")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.planned_start_date = ProtoField.new("Planned Start Date", "hkex.hkexderivatives.combinedretrans.omd.v1.49.plannedstartdate", ftypes.STRING, nil, nil, nil, "UTC next planned Date")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.planned_start_time = ProtoField.new("Planned Start Time", "hkex.hkexderivatives.combinedretrans.omd.v1.49.plannedstarttime", ftypes.STRING, nil, nil, nil, "UTC next planned time")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.premium_unit_4_price = ProtoField.new("Premium Unit 4 Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.premiumunit4price", ftypes.UINT8, nil, nil, nil, "The premium unit that describes the price unit in the order")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price = ProtoField.new("Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.price", ftypes.INT32)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_level = ProtoField.new("Price Level", "hkex.hkexderivatives.combinedretrans.omd.v1.49.pricelevel", ftypes.UINT8, nil, nil, nil, "Indicates the price level (within")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_method = ProtoField.new("Price Method", "hkex.hkexderivatives.combinedretrans.omd.v1.49.pricemethod", ftypes.UINT8, nil, nil, nil, "Specifics the pricing method used for the combo series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_quotation_factor = ProtoField.new("Price Quotation Factor", "hkex.hkexderivatives.combinedretrans.omd.v1.49.pricequotationfactor", ftypes.INT32, nil, nil, nil, "Implies the contracted value")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_stabilization = ProtoField.new("Price Stabilization", "hkex.hkexderivatives.combinedretrans.omd.v1.49.pricestabilization", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.printable = ProtoField.new("Printable", "hkex.hkexderivatives.combinedretrans.omd.v1.49.printable", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.priority = ProtoField.new("Priority", "hkex.hkexderivatives.combinedretrans.omd.v1.49.priority", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.put_or_call = ProtoField.new("Put Or Call", "hkex.hkexderivatives.combinedretrans.omd.v1.49.putorcall", ftypes.UINT8, nil, nil, nil, "Identifies whether the series is a put or call type")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.quantity = ProtoField.new("Quantity", "hkex.hkexderivatives.combinedretrans.omd.v1.49.quantity", ftypes.UINT64, nil, nil, nil, "Shows the quantity available at Calculated Opening Price")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.ranking_type = ProtoField.new("Ranking Type", "hkex.hkexderivatives.combinedretrans.omd.v1.49.rankingtype", ftypes.UINT16, nil, nil, nil, "This identifies how the instrument is ranked")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.reported_trade = ProtoField.new("Reported Trade", "hkex.hkexderivatives.combinedretrans.omd.v1.49.reportedtrade", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.retrans_status = ProtoField.new("Retrans Status", "hkex.hkexderivatives.combinedretrans.omd.v1.49.retransstatus", ftypes.UINT8, nil, nil, nil, "Status of the Retransmission response")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.seconds_to_state_change = ProtoField.new("Seconds To State Change", "hkex.hkexderivatives.combinedretrans.omd.v1.49.secondstostatechange", ftypes.UINT16, nil, nil, nil, "Number of seconds to the next")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.send_time_utc = ProtoField.new("Send Time", "hkex.hkexderivatives.combinedretrans.omd.v1.49.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.send_time = ProtoField.new("Send Time", "hkex.hkexderivatives.combinedretrans.omd.v1.49.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.seq_num = ProtoField.new("Seq Num", "hkex.hkexderivatives.combinedretrans.omd.v1.49.seqnum", ftypes.UINT32, nil, nil, nil, "Sequence number field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_status = ProtoField.new("Series Status", "hkex.hkexderivatives.combinedretrans.omd.v1.49.seriesstatus", ftypes.UINT8, nil, nil, nil, "The actual status of the series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.session = ProtoField.new("Session", "hkex.hkexderivatives.combinedretrans.omd.v1.49.session", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.session_status = ProtoField.new("Session Status", "hkex.hkexderivatives.combinedretrans.omd.v1.49.sessionstatus", ftypes.UINT8, nil, nil, nil, "Status of the session")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.settlement = ProtoField.new("Settlement", "hkex.hkexderivatives.combinedretrans.omd.v1.49.settlement", ftypes.INT32, nil, nil, nil, "‘DecimalInPremium’")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.settlement_currency_id = ProtoField.new("Settlement Currency Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.settlementcurrencyid", ftypes.STRING, nil, nil, nil, "Full descriptive name of the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.short_sell = ProtoField.new("Short Sell", "hkex.hkexderivatives.combinedretrans.omd.v1.49.shortsell", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.side = ProtoField.new("Side", "hkex.hkexderivatives.combinedretrans.omd.v1.49.side", ftypes.UINT8, nil, nil, nil, "Side of the order")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.source = ProtoField.new("Source", "hkex.hkexderivatives.combinedretrans.omd.v1.49.source", ftypes.STRING, nil, nil, nil, "Source ID for this alert message")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.state = ProtoField.new("State", "hkex.hkexderivatives.combinedretrans.omd.v1.49.state", ftypes.UINT16, nil, nil, nil, "Numeric identification of the State Type")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.state_level = ProtoField.new("State Level", "hkex.hkexderivatives.combinedretrans.omd.v1.49.statelevel", ftypes.UINT16, nil, nil, nil, "Indicates the level which a state applies")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.statistics_aggregate_quantity = ProtoField.new("Statistics Aggregate Quantity", "hkex.hkexderivatives.combinedretrans.omd.v1.49.statisticsaggregatequantity", ftypes.INT64, nil, nil, nil, "Volume – total within the latest")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.strike_price = ProtoField.new("Strike Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.strikeprice", ftypes.INT32, nil, nil, nil, "In general, it is the price at which a")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.suspended = ProtoField.new("Suspended", "hkex.hkexderivatives.combinedretrans.omd.v1.49.suspended", ftypes.STRING, nil, nil, nil, "Defines if the commodity is")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.suspension_indicator = ProtoField.new("Suspension Indicator", "hkex.hkexderivatives.combinedretrans.omd.v1.49.suspensionindicator", ftypes.UINT8, nil, nil, nil, "Indicates if the series is suspended")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.symbol = ProtoField.new("Symbol", "hkex.hkexderivatives.combinedretrans.omd.v1.49.symbol", ftypes.STRING, nil, nil, nil, "Short Name")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.tick_step_size = ProtoField.new("Tick Step Size", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tickstepsize", ftypes.INT32, nil, nil, nil, "Minimum Fluctuation of the")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.tradable = ProtoField.new("Tradable", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradable", ftypes.UINT8, nil, nil, nil, "Defines if the instrument is a")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_condition = ProtoField.new("Trade Condition", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradecondition", ftypes.STRING, nil, nil, nil, "Trade condition bitmap")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_id = ProtoField.new("Trade Id", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradeid", ftypes.UINT64, nil, nil, nil, "Unique trade identification")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_report_volume = ProtoField.new("Trade Report Volume", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradereportvolume", ftypes.UINT64, nil, nil, nil, "Total volume of reported trades")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_side = ProtoField.new("Trade Side", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradeside", ftypes.UINT8, nil, nil, nil, "Side of Orderbook ID")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_state = ProtoField.new("Trade State", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradestate", ftypes.UINT8)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_time_utc = ProtoField.new("Trade Time", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time of the last")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_time = ProtoField.new("Trade Time", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time of the last")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.turnover = ProtoField.new("Turnover", "hkex.hkexderivatives.combinedretrans.omd.v1.49.turnover", ftypes.UINT64, nil, nil, nil, "Turnover of the current business day up to the close of the session")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.underlying_code = ProtoField.new("Underlying Code", "hkex.hkexderivatives.combinedretrans.omd.v1.49.underlyingcode", ftypes.STRING, nil, nil, nil, "Underlying Code of the Commodity")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.underlying_price_unit = ProtoField.new("Underlying Price Unit", "hkex.hkexderivatives.combinedretrans.omd.v1.49.underlyingpriceunit", ftypes.UINT8, nil, nil, nil, "The price unit for the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.underlying_type = ProtoField.new("Underlying Type", "hkex.hkexderivatives.combinedretrans.omd.v1.49.underlyingtype", ftypes.UINT8, nil, nil, nil, "Type of the underlying")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.undisclosed = ProtoField.new("Undisclosed", "hkex.hkexderivatives.combinedretrans.omd.v1.49.undisclosed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_1 = ProtoField.new("Unused 1", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unused1", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_11 = ProtoField.new("Unused 11", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unused11", ftypes.UINT16, nil, base.DEC, 0xFFE0, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_15 = ProtoField.new("Unused 15", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unused15", ftypes.UINT16, nil, base.DEC, 0xFFFE, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_5 = ProtoField.new("Unused 5", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_10 = ProtoField.new("Unused Order Type Bit 10", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unusedordertypebit10", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_15 = ProtoField.new("Unused Order Type Bit 15", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unusedordertypebit15", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_16 = ProtoField.new("Unused Order Type Bit 16", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unusedordertypebit16", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_7 = ProtoField.new("Unused Order Type Bit 7", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unusedordertypebit7", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_8 = ProtoField.new("Unused Order Type Bit 8", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unusedordertypebit8", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_9 = ProtoField.new("Unused Order Type Bit 9", "hkex.hkexderivatives.combinedretrans.omd.v1.49.unusedordertypebit9", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Reserved")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.update_action = ProtoField.new("Update Action", "hkex.hkexderivatives.combinedretrans.omd.v1.49.updateaction", ftypes.UINT8, nil, nil, nil, "Type of market data update action")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.username = ProtoField.new("Username", "hkex.hkexderivatives.combinedretrans.omd.v1.49.username", ftypes.STRING, nil, nil, nil, "Username to log on, padded")

-- Hkex HkexDerivatives CombinedRetrans Omd 1.49 Framing
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.message = ProtoField.new("Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.message", ftypes.STRING)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_header = ProtoField.new("Msg Header", "hkex.hkexderivatives.combinedretrans.omd.v1.49.msgheader", ftypes.STRING, nil, nil, nil, "Omd message header")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.packet = ProtoField.new("Packet", "hkex.hkexderivatives.combinedretrans.omd.v1.49.packet", ftypes.STRING, nil, nil, nil, "Omd Tcp Packet")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.packet_header = ProtoField.new("Packet Header", "hkex.hkexderivatives.combinedretrans.omd.v1.49.packetheader", ftypes.STRING, nil, nil, nil, "Omd packet header (byte-identical to the Udp form; SeqNum and SendTime set to 0 on Tcp per §3.5)")

-- Hkex HkexDerivatives CombinedRetrans 1.49 Application Messages
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.add_order_message = ProtoField.new("Add Order Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.addordermessage", ftypes.STRING, nil, nil, nil, "The Add Order message is generated when a new order is inserted into the order book")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.aggregate_order_book_update_message = ProtoField.new("Aggregate Order Book Update Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.aggregateorderbookupdatemessage", ftypes.STRING, nil, nil, nil, "The aggregate order book is sent whenever there is a orderbook change")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.calculated_opening_price_message = ProtoField.new("Calculated Opening Price Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.calculatedopeningpricemessage", ftypes.STRING, nil, nil, nil, "The Calculated Opening Price (COP) message indicates an instrument's theoretical opening price during the pre-opening phases of the market prior to an auction")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.class_definition_message = ProtoField.new("Class Definition Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.classdefinitionmessage", ftypes.STRING, nil, nil, nil, "Describes individual instrument classes available from the OMD-D system")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.combination_definition_message = ProtoField.new("Combination Definition Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.combinationdefinitionmessage", ftypes.STRING, nil, nil, nil, "Describes a combination orderbook")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_definition_message = ProtoField.new("Commodity Definition Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.commoditydefinitionmessage", ftypes.STRING, nil, nil, nil, "Describes individual commodities available from the OMD-D system")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_status_message = ProtoField.new("Commodity Status Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.commoditystatusmessage", ftypes.STRING, nil, nil, nil, "The Commodity Status message is generated whenever a commodity status changes")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.delete_order_message = ProtoField.new("Delete Order Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is generated when an existing order identified by the OrderBookID, OrderID and Side is deleted")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.disaster_recovery_signal_message = ProtoField.new("Disaster Recovery Signal Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.disasterrecoverysignalmessage", ftypes.STRING, nil, nil, nil, "The Disaster Recovery Signal message is sent on a dedicated multicast channel whenever a site failover scenario is triggered")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.implied_volatility_message = ProtoField.new("Implied Volatility Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.impliedvolatilitymessage", ftypes.STRING, nil, nil, nil, "Contains implied volitility")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.logon = ProtoField.new("Logon", "hkex.hkexderivatives.combinedretrans.omd.v1.49.logon", ftypes.STRING)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.logon_response = ProtoField.new("Logon Response", "hkex.hkexderivatives.combinedretrans.omd.v1.49.logonresponse", ftypes.STRING, nil, nil, nil, "LogonResponse")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market_alert_message = ProtoField.new("Market Alert Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.marketalertmessage", ftypes.STRING, nil, nil, nil, "The Market Alert message is generated periodically to relay market announcements and alerts")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market_status_message = ProtoField.new("Market Status Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.marketstatusmessage", ftypes.STRING, nil, nil, nil, "The Market Status message can be used to derive the active state of a series")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.modify_order_message = ProtoField.new("Modify Order Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.modifyordermessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is generated when an existing order identified by the OrderID is modified")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.open_interest_message = ProtoField.new("Open Interest Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.openinterestmessage", ftypes.STRING, nil, nil, nil, "Issued to show the Previous Day settlement price and open interest")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.orderbook_clear_message = ProtoField.new("Orderbook Clear Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "The Orderbook Clear message is used to inform clients that all existing orders should be removed from both the bid and ask sides of the specified orderbook")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.quote_request = ProtoField.new("Quote Request", "hkex.hkexderivatives.combinedretrans.omd.v1.49.quoterequest", ftypes.STRING, nil, nil, nil, "The Quote Request message is generated whenever market participants request a new quotation")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.refresh_complete = ProtoField.new("Refresh Complete", "hkex.hkexderivatives.combinedretrans.omd.v1.49.refreshcomplete", ftypes.STRING, nil, nil, nil, "This message is published to mark the end of a refresh cycle")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.retransmission_request = ProtoField.new("Retransmission Request", "hkex.hkexderivatives.combinedretrans.omd.v1.49.retransmissionrequest", ftypes.STRING, nil, nil, nil, "RetransmissionRequest")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.retransmission_response = ProtoField.new("Retransmission Response", "hkex.hkexderivatives.combinedretrans.omd.v1.49.retransmissionresponse", ftypes.STRING, nil, nil, nil, "RetransmissionResponse")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.sequence_reset = ProtoField.new("Sequence Reset", "hkex.hkexderivatives.combinedretrans.omd.v1.49.sequencereset", ftypes.STRING, nil, nil, nil, "The Sequence Reset message is sent on each multicast channel at start of day")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_definition_base_message = ProtoField.new("Series Definition Base Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.seriesdefinitionbasemessage", ftypes.STRING, nil, nil, nil, "Describes basic series information")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_definition_extended_message = ProtoField.new("Series Definition Extended Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.seriesdefinitionextendedmessage", ftypes.STRING, nil, nil, nil, "Describes series static data")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_statistics_message = ProtoField.new("Series Statistics Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.seriesstatisticsmessage", ftypes.STRING, nil, nil, nil, "Provides series information including high, low and open prices")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_status_message = ProtoField.new("Series Status Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.seriesstatusmessage", ftypes.STRING, nil, nil, nil, "The Series Status message is generated whenever there is a change to suspension indicator or series status, or when the date/time of last trading is changed")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_amendment_message = ProtoField.new("Trade Amendment Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradeamendmentmessage", ftypes.STRING, nil, nil, nil, "Represents a trade amendment or cancellation")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_message = ProtoField.new("Trade Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.trademessage", ftypes.STRING, nil, nil, nil, "The trade message is generated each time a trade has been performed")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_statistics_message = ProtoField.new("Trade Statistics Message", "hkex.hkexderivatives.combinedretrans.omd.v1.49.tradestatisticsmessage", ftypes.STRING, nil, nil, nil, "Trade information for completed deals")

-- Hkex HkexDerivatives CombinedRetrans Omd 1.49 Generated Fields
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.book_entry_index = ProtoField.new("Book Entry Index", "hkex.hkexderivatives.combinedretrans.omd.v1.49.bookentryindex", ftypes.UINT16)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.content_index = ProtoField.new("Content Index", "hkex.hkexderivatives.combinedretrans.omd.v1.49.contentindex", ftypes.UINT16)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.message_index = ProtoField.new("Message Index", "hkex.hkexderivatives.combinedretrans.omd.v1.49.messageindex", ftypes.UINT16)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.scaled_calculated_opening_price = ProtoField.new("Scaled Calculated Opening Price", "hkex.hkexderivatives.combinedretrans.omd.v1.49.scaledcalculatedopeningprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.undecoded = ProtoExpert.new("hkex.hkexderivatives.combinedretrans.omd.v1.49.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.trailing_bytes = ProtoExpert.new("hkex.hkexderivatives.combinedretrans.omd.v1.49.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.pkt_size_too_small = ProtoExpert.new("hkex.hkexderivatives.combinedretrans.omd.v1.49.pktsizetoosmall", "Pkt Size too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Hkex HkexDerivatives CombinedRetrans Omd 1.49 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
hkex_hkexderivatives_combinedretrans_omd_v1_49.timestamp_format = 3

-- Scaled Calculated Opening Price format (true = decimal-scaled, false = raw mantissa)
hkex_hkexderivatives_combinedretrans_omd_v1_49.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Hkex HkexDerivatives CombinedRetrans Omd 1.49 Element Dissection Options
show.records = true
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Hkex HkexDerivatives CombinedRetrans Omd 1.49 Show Options
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.resolve_records = Pref.bool("Series Definition Base Message", show.records, "Cache records and resolve cross-packet lookups")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.resolve_records then
    show.records = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.resolve_records
  end
  if show.application_messages ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_application_messages then
    show.application_messages = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_application_messages
  end
  if show.headers ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_headers then
    show.headers = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_headers
  end
  if show.padding ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_padding then
    show.padding = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_padding
  end
  if show.repeating_groups ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_repeating_groups then
    show.repeating_groups = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_repeating_groups
  end
  if show.structs ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_structs then
    show.structs = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_structs
  end
  if show.indexes ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_indexes then
    show.indexes = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.show_indexes
  end
  if hkex_hkexderivatives_combinedretrans_omd_v1_49.format_decimals ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.format_decimals then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.format_decimals = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.format_decimals
  end
  if hkex_hkexderivatives_combinedretrans_omd_v1_49.timestamp_format ~= omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.timestamp_format then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.timestamp_format = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.prefs.timestamp_format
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
hkex_hkexderivatives_combinedretrans_omd_v1_49.captured = {}
hkex_hkexderivatives_combinedretrans_omd_v1_49.captured.series_definition_base_message = {}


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
-- Hkex HkexDerivatives CombinedRetrans Omd 1.49 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Actual Start Date: UTC Start Date

hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date = {}

-- Size: Actual Start Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date.size = 8

-- Display: Actual Start Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date.display = function(value)
  if #value < 8 then
    return "Actual Start Date: "..value
  end

  return "Actual Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Actual Start Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.actual_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Actual Start Time: UTC Start Time If specified it is a

hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time = {}

-- Size: Actual Start Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time.size = 6

-- Display: Actual Start Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time.display = function(value)
  if #value < 6 then
    return "Actual Start Time: "..value
  end

  return "Actual Start Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Actual Start Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.actual_start_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Aggregate Quantity: Aggregated number of shares

hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity = {}

-- Size: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.size = 8

-- Parse: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.parse = TvbRange.le_uint64

-- Display: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.display = function(value)
  return "Aggregate Quantity: "..value
end

-- Dissect: Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.aggregate_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alert Id: The reference ID for this alert,

hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id = {}

-- Size: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.size = 2

-- Parse: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.parse = TvbRange.le_uint

-- Display: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.display = function(value)
  return "Alert Id: "..value
end

-- Dissect: Alert Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.alert_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Currency: underlying The representation of the

hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency = {}

-- Size: Base Currency
hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.size = 3

-- Display: Base Currency
hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.display = function(value)
  return "Base Currency: "..value
end

-- Dissect: Base Currency
hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.base_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: Beginning of sequence

hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num = {}

-- Size: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.size = 4

-- Parse: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Ask Flag: Indicates if the quote request is for a Bid or Ask or both

hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag = {}

-- Size: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.size = 1

-- Parse: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.parse = TvbRange.uint

-- Display: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.labels = {
  [0] = "Bid Ask Flag: Bid (0)",
  [1] = "Bid Ask Flag: Ask (1)",
  [2] = "Bid Ask Flag: Both (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.labels[value] or "Bid Ask Flag: Unknown("..value..")"
end

-- Dissect: Bid Ask Flag
hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.bid_ask_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculated Opening Price

hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price = {}

-- Size: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.size = 4

-- Parse: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.parse = TvbRange.le_int

-- Display: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Calculated Opening Price: No Value"
  end

  return "Calculated Opening Price: "..value
end

-- Dissect: Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.calculated_opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: Multicast Channel ID to which

hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id = {}

-- Size: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.size = 2

-- Parse: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Combo Group Id: Used to group combo and

hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id = {}

-- Size: Combo Group Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.size = 4

-- Parse: Combo Group Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.parse = TvbRange.le_uint

-- Display: Combo Group Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.display = function(value)
  return "Combo Group Id: "..value
end

-- Dissect: Combo Group Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.combo_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Combo Orderbook Id: Numerical identifier of the

hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id = {}

-- Size: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.size = 4

-- Parse: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.parse = TvbRange.le_uint

-- Display: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.display = function(value)
  return "Combo Orderbook Id: "..value
end

-- Dissect: Combo Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.combo_orderbook_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Commodity Code: Numerical identifier of the Underlying This

hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code = {}

-- Size: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.size = 2

-- Parse: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.parse = TvbRange.le_uint

-- Display: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.display = function(value)
  return "Commodity Code: "..value
end

-- Dissect: Commodity Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Commodity Id: Commodity ID of the underlying

hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id = {}

-- Size: Commodity Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id.size = 6

-- Display: Commodity Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id.display = function(value)
  return "Commodity Id: "..value
end

-- Dissect: Commodity Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Commodity Name: Descriptive Name of the underlying

hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name = {}

-- Size: Commodity Name
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name.size = 32

-- Display: Commodity Name
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name.display = function(value)
  return "Commodity Name: "..value
end

-- Dissect: Commodity Name
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compression Mode: Indicates if compression is applied on messages in the packet

hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode = {}

-- Size: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.size = 1

-- Parse: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.parse = TvbRange.uint

-- Display: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.labels = {
  [0] = "Compression Mode: No Compression Applied (0)",
  [1] = "Compression Mode: Compression Applied (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.labels[value] or "Compression Mode: Unknown("..value..")"
end

-- Dissect: Compression Mode
hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.compression_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Content: Market Alert Content

hkex_hkexderivatives_combinedretrans_omd_v1_49.content = {}

-- Size: Content
hkex_hkexderivatives_combinedretrans_omd_v1_49.content.size = 320

-- Parse: Content
hkex_hkexderivatives_combinedretrans_omd_v1_49.content.parse = TvbRange.string

-- Display: Content
hkex_hkexderivatives_combinedretrans_omd_v1_49.content.display = function(value)
  return "Content: "..value
end

-- Dissect: Content
hkex_hkexderivatives_combinedretrans_omd_v1_49.content.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.content.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.content.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.content.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.content, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Size: Number of Underlying

hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size = {}

-- Size: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.size = 4

-- Parse: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.parse = TvbRange.le_uint

-- Display: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.contract_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Size Extended: Number of Underlying entities per contract

hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended = {}

-- Size: Contract Size Extended
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.size = 8

-- Parse: Contract Size Extended
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.parse = TvbRange.le_int64

-- Display: Contract Size Extended
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.display = function(value)
  return "Contract Size Extended: "..value
end

-- Dissect: Contract Size Extended
hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.contract_size_extended, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Country: Country Identifier

hkex_hkexderivatives_combinedretrans_omd_v1_49.country = {}

-- Size: Country
hkex_hkexderivatives_combinedretrans_omd_v1_49.country.size = 1

-- Parse: Country
hkex_hkexderivatives_combinedretrans_omd_v1_49.country.parse = TvbRange.uint

-- Display: Country
hkex_hkexderivatives_combinedretrans_omd_v1_49.country.display = function(value)
  return "Country: "..value
end

-- Dissect: Country
hkex_hkexderivatives_combinedretrans_omd_v1_49.country.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.country.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.country.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.country.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.country, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date Time First Trading: The first trading date/time of the Series in UTC timestamp (nanoseconds
-- since 1970), precision to the nearest second. 0 = Not Applicable.

hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading = {}

-- Size: Date Time First Trading
hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading.size = 8

-- Parse: Date Time First Trading
hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading.parse = TvbRange.le_int64

-- Dissect: Date Time First Trading
hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_first_trading
  if hkex_hkexderivatives_combinedretrans_omd_v1_49.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_first_trading_utc end

  if value == Int64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Date Time First Trading: Not Applicable")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date Time Last Trading: The last trading date/time of the Series in UTC timestamp (nanoseconds
-- since 1970), precision to the nearest second. 0 = Not Applicable.

hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading = {}

-- Size: Date Time Last Trading
hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading.size = 8

-- Parse: Date Time Last Trading
hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading.parse = TvbRange.le_int64

-- Dissect: Date Time Last Trading
hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_last_trading
  if hkex_hkexderivatives_combinedretrans_omd_v1_49.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.date_time_last_trading_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Indicator: Session indicator used to

hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator = {}

-- Size: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.size = 2

-- Parse: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.parse = TvbRange.le_uint

-- Display: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.labels = {
  [0] = "Day Indicator: Current Business Day (0)",
  [1] = "Day Indicator: Previous Business Day (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.labels[value] or "Day Indicator: Unknown("..value..")"
end

-- Dissect: Day Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.day_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Deal Count: Deal Count of the current business

hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count = {}

-- Size: Deal Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.size = 4

-- Parse: Deal Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.parse = TvbRange.le_uint

-- Display: Deal Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.display = function(value)
  return "Deal Count: "..value
end

-- Dissect: Deal Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Deal Source: Deal Source of the last trade

hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source = {}

-- Size: Deal Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.size = 1

-- Parse: Deal Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.parse = TvbRange.uint

-- Display: Deal Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.display = function(value)
  return "Deal Source: "..value
end

-- Dissect: Deal Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Contract Size: in the Contract Size and the

hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size = {}

-- Size: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.size = 2

-- Parse: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.parse = TvbRange.le_uint

-- Display: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.display = function(value)
  return "Decimal In Contract Size: "..value
end

-- Dissect: Decimal In Contract Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_contract_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Premium: The number of decimals

hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium = {}

-- Size: Decimal In Premium
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.size = 2

-- Parse: Decimal In Premium
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.parse = TvbRange.le_uint

-- Display: Decimal In Premium
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.display = function(value)
  return "Decimal In Premium: "..value
end

-- Dissect: Decimal In Premium
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_premium, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Strike Price: Number of implicit decimals

hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price = {}

-- Size: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.size = 2

-- Parse: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.parse = TvbRange.le_uint

-- Display: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.display = function(value)
  return "Decimal In Strike Price: "..value
end

-- Dissect: Decimal In Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal In Underlying Price: Number of implicit decimals in the underlying

hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price = {}

-- Size: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.size = 2

-- Parse: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.parse = TvbRange.le_uint

-- Display: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.display = function(value)
  return "Decimal In Underlying Price: "..value
end

-- Dissect: Decimal In Underlying Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.decimal_in_underlying_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dr Status: Status during site failover

hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status = {}

-- Size: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.size = 4

-- Parse: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.parse = TvbRange.le_uint

-- Display: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.labels = {
  [1] = "Dr Status: In Progress (1)",
  [2] = "Dr Status: Completed (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.labels[value] or "Dr Status: Unknown("..value..")"
end

-- Dissect: Dr Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.dr_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Exp Date: The effective expiration date is the

hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date = {}

-- Size: Effective Exp Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date.size = 8

-- Display: Effective Exp Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Effective Exp Date: No Value"
  end

  if #value < 8 then
    return "Effective Exp Date: "..value
  end

  return "Effective Exp Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Effective Exp Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Effective Exp Date: No Value"
  end

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.effective_exp_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Tomorrow: This declaration is for series to be traded the

hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow = {}

-- Size: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.size = 1

-- Parse: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.parse = TvbRange.uint

-- Display: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.labels = {
  [0] = "Effective Tomorrow: False (0)",
  [1] = "Effective Tomorrow: True (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.labels[value] or "Effective Tomorrow: Unknown("..value..")"
end

-- Dissect: Effective Tomorrow
hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.effective_tomorrow, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: Message sequence number of

hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num = {}

-- Size: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.size = 4

-- Parse: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date: Expiry date of the series

hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date = {}

-- Size: Expiration Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date.size = 8

-- Display: Expiration Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date.display = function(value)
  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date: Expiry date of the series

hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date = {}

-- Size: Expiry Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.size = 2

-- Parse: Expiry Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.parse = TvbRange.le_uint

-- Display: Expiry Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.display = function(value)
  return "Expiry Date: "..value
end

-- Dissect: Expiry Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.expiry_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 1: Padding

hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1 = {}

-- Size: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size = 1

-- Parse: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Padding

hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2 = {}

-- Size: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size = 2

-- Parse: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 3: Padding

hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3 = {}

-- Size: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size = 3

-- Parse: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.parse = TvbRange.bytes

-- Display: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.display = function(value)
  return "Filler 3: "..value
end

-- Dissect: Filler 3
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 4: Padding

hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4 = {}

-- Size: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size = 4

-- Parse: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.parse = TvbRange.bytes

-- Display: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.display = function(value)
  return "Filler 4: "..value
end

-- Dissect: Filler 4
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 6: Padding

hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6 = {}

-- Size: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.size = 6

-- Parse: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.parse = TvbRange.bytes

-- Display: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.display = function(value)
  return "Filler 6: "..value
end

-- Dissect: Filler 6
hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.parse(range):tohex(false, " ")
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.filler_6, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Financial Product

hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product = {}

-- Size: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.size = 1

-- Parse: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.parse = TvbRange.uint

-- Display: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.labels = {
  [1] = "Financial Product: Option (1)",
  [2] = "Financial Product: Forward (2)",
  [3] = "Financial Product: Future (3)",
  [4] = "Financial Product: Fra (4)",
  [5] = "Financial Product: Cash (5)",
  [6] = "Financial Product: Payment (6)",
  [7] = "Financial Product: Exchange Rate (7)",
  [8] = "Financial Product: Interest Rate Swap (8)",
  [9] = "Financial Product: Repo (9)",
  [10] = "Financial Product: Synthetic Box Leg Reference (10)",
  [11] = "Financial Product: Standard Combination (11)",
  [12] = "Financial Product: Guarantee (12)",
  [13] = "Financial Product: Otc General (13)",
  [14] = "Financial Product: Equity Warrant (14)",
  [15] = "Financial Product: Security Lending (15)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.financial_product, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gross Oi: If DayIndicator = 1,

hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi = {}

-- Size: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.size = 4

-- Parse: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.parse = TvbRange.le_int

-- Display: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Gross Oi: No Value"
  end

  return "Gross Oi: "..value
end

-- Dissect: Gross Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.gross_oi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Header

hkex_hkexderivatives_combinedretrans_omd_v1_49.header = {}

-- Size: Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.header.size = 320

-- Parse: Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.header.parse = TvbRange.string

-- Display: Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.header.display = function(value)
  return "Header: "..value
end

-- Dissect: Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.header.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.header.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.header.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.header.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.header, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High: Highest price paid for the series calculated after all trades

hkex_hkexderivatives_combinedretrans_omd_v1_49.high = {}

-- Size: High
hkex_hkexderivatives_combinedretrans_omd_v1_49.high.size = 4

-- Parse: High
hkex_hkexderivatives_combinedretrans_omd_v1_49.high.parse = TvbRange.le_int

-- Display: High
hkex_hkexderivatives_combinedretrans_omd_v1_49.high.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "High: No Value"
  end

  return "High: "..value
end

-- Dissect: High
hkex_hkexderivatives_combinedretrans_omd_v1_49.high.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.high.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.high.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Implied Volatility: Implied Volatility. 4 implied decimal places

hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility = {}

-- Size: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.size = 4

-- Parse: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.parse = TvbRange.le_uint

-- Display: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.display = function(value)
  return "Implied Volatility: "..value
end

-- Translate: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.translate = function(raw)
  return raw/10000
end

-- Dissect: Implied Volatility
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.size
  local range = buffer(offset, length)
  local raw = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.parse(range)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.translate(raw)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.implied_volatility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Info Type: Information Type

hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type = {}

-- Size: Info Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.size = 1

-- Parse: Info Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.parse = TvbRange.uint

-- Display: Info Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.labels = {
  [0] = "Info Type: Not Specified (0)",
  [1] = "Info Type: Company Announcement (1)",
  [2] = "Info Type: Market Message (2)",
  [3] = "Info Type: Static Line (3)",
  [4] = "Info Type: Notice Received (4)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.labels[value] or "Info Type: Unknown("..value..")"
end

-- Dissect: Info Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.info_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument: Instrument Group

hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument = {}

-- Size: Instrument
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.size = 1

-- Parse: Instrument
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.parse = TvbRange.uint

-- Display: Instrument
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.labels = {
  [0] = "Instrument: If Not Available (0)",
  [4] = "Instrument: Futures (4)",
  [6] = "Instrument: Call American Style (6)",
  [7] = "Instrument: Put American Style (7)",
  [22] = "Instrument: Call European Style (22)",
  [23] = "Instrument: Put European Style (23)",
  [170] = "Instrument: Options Straddle (170)",
  [171] = "Instrument: Options Strangle (171)",
  [172] = "Instrument: Standard Combo Series For Stock Options Market Som Synthetic Futures (172)",
  [201] = "Instrument: Time Spread Level 01 (201)",
  [202] = "Instrument: Time Spread Level 02 (202)",
  [203] = "Instrument: Time Spread Level 03 (203)",
  [204] = "Instrument: Time Spread Level 04 (204)",
  [205] = "Instrument: Time Spread Level 05 (205)",
  [206] = "Instrument: Time Spread Level 06 (206)",
  [207] = "Instrument: Time Spread Level 07 (207)",
  [208] = "Instrument: Time Spread Level 08 (208)",
  [209] = "Instrument: Time Spread Level 09 (209)",
  [210] = "Instrument: Time Spread Level 10 (210)",
  [211] = "Instrument: Time Spread Level 11 (211)",
  [212] = "Instrument: Time Spread Level 12 (212)",
  [213] = "Instrument: Time Spread Level 13 (213)",
  [214] = "Instrument: Time Spread Level 14 (214)",
  [215] = "Instrument: Time Spread Level 15 (215)",
  [216] = "Instrument: Time Spread Level 16 (216)",
  [217] = "Instrument: Time Spread Level 17 (217)",
  [218] = "Instrument: Time Spread Level 18 (218)",
  [219] = "Instrument: Time Spread Level 19 (219)",
  [220] = "Instrument: Time Spread Level 20 (220)",
  [221] = "Instrument: Time Spread Level 21 (221)",
  [222] = "Instrument: Time Spread Level 22 (222)",
  [223] = "Instrument: Time Spread Level 23 (223)",
  [250] = "Instrument: Tailor Made Combination (250)",
  [254] = "Instrument: Exchange Rate (254)",
  [255] = "Instrument: Payment Currency (255)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.labels[value] or "Instrument: Unknown("..value..")"
end

-- Dissect: Instrument
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Class Id: The ASCII representation of

hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id = {}

-- Size: Instrument Class Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id.size = 14

-- Display: Instrument Class Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id.display = function(value)
  return "Instrument Class Id: "..value
end

-- Dissect: Instrument Class Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument_class_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Class Name: The full ASCII representation

hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name = {}

-- Size: Instrument Class Name
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name.size = 32

-- Display: Instrument Class Name
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name.display = function(value)
  return "Instrument Class Name: "..value
end

-- Dissect: Instrument Class Name
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument_class_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Group: Instrument Group This field

hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group = {}

-- Size: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.size = 1

-- Parse: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.parse = TvbRange.uint

-- Display: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.labels = {
  [4] = "Instrument Group: Futures (4)",
  [6] = "Instrument Group: American Style Call (6)",
  [7] = "Instrument Group: American Style Put (7)",
  [22] = "Instrument Group: European Style Call (22)",
  [23] = "Instrument Group: European Style Put (23)",
  [170] = "Instrument Group: Options Straddle (170)",
  [171] = "Instrument Group: Options Strangle (171)",
  [172] = "Instrument Group: Synthetic Futures (172)",
  [201] = "Instrument Group: Time Spread Level 1 (201)",
  [202] = "Instrument Group: Time Spread Level 2 (202)",
  [203] = "Instrument Group: Time Spread Level 3 (203)",
  [204] = "Instrument Group: Time Spread Level 4 (204)",
  [205] = "Instrument Group: Time Spread Level 5 (205)",
  [206] = "Instrument Group: Time Spread Level 6 (206)",
  [207] = "Instrument Group: Time Spread Level 7 (207)",
  [208] = "Instrument Group: Time Spread Level 8 (208)",
  [209] = "Instrument Group: Time Spread Level 9 (209)",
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

hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.labels[value] or "Instrument Group: Unknown("..value..")"
end

-- Dissect: Instrument Group
hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.instrument_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Is Fractions: Is the premium internally

hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions = {}

-- Size: Is Fractions
hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.size = 1

-- Parse: Is Fractions
hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.parse = TvbRange.string

-- Display: Is Fractions
hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.labels = {
  ["1"] = "Is Fractions: Yes (1)",
  ["2"] = "Is Fractions: No (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.labels[value] or "Is Fractions: Unknown("..value..")"
end

-- Dissect: Is Fractions
hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.is_fractions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code: A code which uniquely identifies a specific

hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code = {}

-- Size: Isin Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.size = 12

-- Display: Isin Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.display = function(value)
  return "Isin Code: "..value
end

-- Dissect: Isin Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Fragment: Indicates whether this message is

hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment = {}

-- Size: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.size = 1

-- Parse: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.parse = TvbRange.string

-- Display: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.labels = {
  ["Y"] = "Last Fragment: Complete (Y)",
  ["N"] = "Last Fragment: Not Complete (N)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.labels[value] or "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.last_fragment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: Sequence number with which the refresh is synchronized

hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num = {}

-- Size: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.size = 4

-- Parse: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Orderbook Id: This is the orderbook identification

hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id = {}

-- Size: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.size = 4

-- Parse: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.parse = TvbRange.le_uint

-- Display: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.display = function(value)
  return "Leg Orderbook Id: "..value
end

-- Dissect: Leg Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.leg_orderbook_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio: Relative numbers of bid and ask

hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio = {}

-- Size: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.size = 4

-- Parse: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: Identifies whether the leg within

hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side = {}

-- Size: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.size = 1

-- Parse: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.parse = TvbRange.string

-- Display: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.labels = {
  ["B"] = "Leg Side: As Defined (B)",
  ["C"] = "Leg Side: Opposite (C)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Locked: Specifics if the underlying is locked

hkex_hkexderivatives_combinedretrans_omd_v1_49.locked = {}

-- Size: Locked
hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.size = 1

-- Parse: Locked
hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.parse = TvbRange.uint

-- Display: Locked
hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.labels = {
  [1] = "Locked: Yes (1)",
  [2] = "Locked: No (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.labels[value] or "Locked: Unknown("..value..")"
end

-- Dissect: Locked
hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.locked, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Type

hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type = {}

-- Size: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.size = 1

-- Parse: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.parse = TvbRange.uint

-- Display: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.display = function(value)
  return "Lot Type: "..value
end

-- Dissect: Lot Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.lot_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low: Lowest price paid for the series trades, trades cancellations

hkex_hkexderivatives_combinedretrans_omd_v1_49.low = {}

-- Size: Low
hkex_hkexderivatives_combinedretrans_omd_v1_49.low.size = 4

-- Parse: Low
hkex_hkexderivatives_combinedretrans_omd_v1_49.low.parse = TvbRange.le_int

-- Display: Low
hkex_hkexderivatives_combinedretrans_omd_v1_49.low.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Low: No Value"
  end

  return "Low: "..value
end

-- Dissect: Low
hkex_hkexderivatives_combinedretrans_omd_v1_49.low.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.low.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.low.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market: Market Code

hkex_hkexderivatives_combinedretrans_omd_v1_49.market = {}

-- Size: Market
hkex_hkexderivatives_combinedretrans_omd_v1_49.market.size = 1

-- Parse: Market
hkex_hkexderivatives_combinedretrans_omd_v1_49.market.parse = TvbRange.uint

-- Display: Market
hkex_hkexderivatives_combinedretrans_omd_v1_49.market.labels = {
  [0] = "Market: If Not Available (0)",
  [1] = "Market: Cesc Index Futures Options (1)",
  [2] = "Market: Stock Futures In Omd D Partition 1 (2)",
  [3] = "Market: Three Year Exchange Fund Note Futures (3)",
  [16] = "Market: Mini Hang Seng Index Futures Options (16)",
  [18] = "Market: Weekly Stock Options In Omd D Partition 1 (18)",
  [20] = "Market: Stock Options In Omd D Partition 1 (20)",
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
  [93] = "Market: Ibovespa Index Futures (93)",
  [96] = "Market: Sp Bse Sensex Index Futures (96)",
  [99] = "Market: Ftsejse Top 40 Index Futures (99)",
  [102] = "Market: Micex Index Futures (102)",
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
  [141] = "Market: Stock Futures In Omd D Partition 3 (141)",
  [143] = "Market: Stock Options In Omd D Partition 3 (143)",
  [145] = "Market: Weekly Stock Options In Omd D Partition 3 (145)",
  [153] = "Market: Msci China A 50 Connect Index Futures (153)",
  [160] = "Market: Msci Jpy Index Futures Price Ntr (160)",
  [161] = "Market: Msci Usd Index Futures Ntr (161)",
  [163] = "Market: Msci Usd Index Futures Options Price Market 163 (163)",
  [164] = "Market: Msci Usd Index Futures Options Price Market 164 (164)",
  [166] = "Market: Msci Usd Index Futures Options Price Market 166 (166)",
  [168] = "Market: Msci Usd Index Futures Options Price Market 168 (168)",
  [170] = "Market: Msci Sgd Index Futures Price (170)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.market.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.market.labels[value] or "Market: Unknown("..value..")"
end

-- Dissect: Market
hkex_hkexderivatives_combinedretrans_omd_v1_49.market.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.market.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.market.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modifier: Expiration date modified

hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier = {}

-- Size: Modifier
hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.size = 1

-- Parse: Modifier
hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.parse = TvbRange.uint

-- Display: Modifier
hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.display = function(value)
  return "Modifier: "..value
end

-- Dissect: Modifier
hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Count: Number of messages included in the packet

hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count = {}

-- Size: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.size = 1

-- Parse: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.parse = TvbRange.uint

-- Display: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.display = function(value)
  return "Msg Count: "..value
end

-- Dissect: Msg Count
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Size: Length of the message

hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size = {}

-- Size: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.size = 2

-- Parse: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.parse = TvbRange.le_uint

-- Display: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.display = function(value)
  return "Msg Size: "..value
end

-- Dissect: Msg Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Type: Code identifying this message type

hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type = {}

-- Size: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.size = 2

-- Parse: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.parse = TvbRange.le_uint

-- Display: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.labels = {
  [353] = "Msg Type: Aggregate Order Book Update Message (353)",
  [364] = "Msg Type: Calculated Opening Price Message (364)",
  [100] = "Msg Type: Sequence Reset (100)",
  [105] = "Msg Type: Disaster Recovery Signal Message (105)",
  [367] = "Msg Type: Implied Volatility Message (367)",
  [323] = "Msg Type: Market Alert Message (323)",
  [366] = "Msg Type: Open Interest Message (366)",
  [330] = "Msg Type: Add Order Message (330)",
  [331] = "Msg Type: Modify Order Message (331)",
  [332] = "Msg Type: Delete Order Message (332)",
  [335] = "Msg Type: Orderbook Clear Message (335)",
  [336] = "Msg Type: Quote Request (336)",
  [301] = "Msg Type: Commodity Definition Message (301)",
  [302] = "Msg Type: Class Definition Message (302)",
  [303] = "Msg Type: Series Definition Base Message (303)",
  [304] = "Msg Type: Series Definition Extended Message (304)",
  [305] = "Msg Type: Combination Definition Message (305)",
  [203] = "Msg Type: Refresh Complete (203)",
  [101] = "Msg Type: Logon (101)",
  [102] = "Msg Type: Logon Response (102)",
  [201] = "Msg Type: Retransmission Request (201)",
  [202] = "Msg Type: Retransmission Response (202)",
  [363] = "Msg Type: Series Statistics Message (363)",
  [320] = "Msg Type: Market Status Message (320)",
  [321] = "Msg Type: Series Status Message (321)",
  [322] = "Msg Type: Commodity Status Message (322)",
  [350] = "Msg Type: Trade Message (350)",
  [356] = "Msg Type: Trade Amendment Message (356)",
  [360] = "Msg Type: Trade Statistics Message (360)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Oi: If DayIndicator =1,

hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi = {}

-- Size: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.size = 4

-- Parse: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.parse = TvbRange.le_int

-- Display: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Net Oi: No Value"
  end

  return "Net Oi: "..value
end

-- Dissect: Net Oi
hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.net_oi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Seq No: New sequence number

hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no = {}

-- Size: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.size = 4

-- Parse: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.parse = TvbRange.le_uint

-- Display: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.display = function(value)
  return "New Seq No: "..value
end

-- Dissect: New Seq No
hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.new_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Entries: Number of book entries within

hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries = {}

-- Size: No Entries
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.size = 1

-- Parse: No Entries
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.parse = TvbRange.uint

-- Display: No Entries
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.display = function(value)
  return "No Entries: "..value
end

-- Dissect: No Entries
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.no_entries, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Lines: Maximum 3 lines

hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines = {}

-- Size: No Lines
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.size = 1

-- Parse: No Lines
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.parse = TvbRange.uint

-- Display: No Lines
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.display = function(value)
  return "No Lines: "..value
end

-- Dissect: No Lines
hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.no_lines, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nominal Value: Nominal Value of the Commodity

hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value = {}

-- Size: Nominal Value
hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.size = 8

-- Parse: Nominal Value
hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.parse = TvbRange.le_int64

-- Display: Nominal Value
hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.nominal_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Decimals Price: The number of decimals used in

hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price = {}

-- Size: Number Of Decimals Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.size = 2

-- Parse: Number Of Decimals Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.parse = TvbRange.le_uint

-- Display: Number Of Decimals Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.display = function(value)
  return "Number Of Decimals Price: "..value
end

-- Dissect: Number Of Decimals Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_decimals_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Legs: Number of legs in the series

hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs = {}

-- Size: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.size = 1

-- Parse: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Lots

hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots = {}

-- Size: Number Of Lots
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.size = 4

-- Parse: Number Of Lots
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.parse = TvbRange.le_int

-- Display: Number Of Lots
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.display = function(value)
  return "Number Of Lots: "..value
end

-- Dissect: Number Of Lots
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_lots, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders

hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders = {}

-- Size: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.size = 4

-- Parse: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.parse = TvbRange.le_uint

-- Display: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open: Price of the first committed

hkex_hkexderivatives_combinedretrans_omd_v1_49.open = {}

-- Size: Open
hkex_hkexderivatives_combinedretrans_omd_v1_49.open.size = 4

-- Parse: Open
hkex_hkexderivatives_combinedretrans_omd_v1_49.open.parse = TvbRange.le_int

-- Display: Open
hkex_hkexderivatives_combinedretrans_omd_v1_49.open.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Open: No Value"
  end

  return "Open: "..value
end

-- Dissect: Open
hkex_hkexderivatives_combinedretrans_omd_v1_49.open.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.open.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.open.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.open.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.open, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book Position: Order rank information for the

hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position = {}

-- Size: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.size = 4

-- Parse: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.parse = TvbRange.le_uint

-- Display: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.display = function(value)
  return "Order Book Position: "..value
end

-- Dissect: Order Book Position
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_book_position, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Unique identifier per series

hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id = {}

-- Size: Order Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.size = 8

-- Parse: Order Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Quantity: Number of contracts

hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity = {}

-- Size: Order Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.size = 4

-- Parse: Order Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.parse = TvbRange.le_uint

-- Display: Order Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.display = function(value)
  return "Order Quantity: "..value
end

-- Dissect: Order Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook Id: Uniquely identifies a series

hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id = {}

-- Size: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size = 4

-- Parse: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.parse = TvbRange.le_uint

-- Lookup: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.display(value, buffer, offset, packet, parent)

  if not show.records then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.current = nil
    tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.orderbook_id, range, value, display)

    return offset + length, value
  end

  -- Lookup Series Definition Base Message record
  local record = hkex_hkexderivatives_combinedretrans_omd_v1_49.captured.series_definition_base_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.current = record
  if record ~= nil and record.symbol ~= nil then
    display = "Orderbook Id: " .. tostring(record.symbol) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.orderbook_id, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.number_of_decimals_price ~= nil then
      local entry_number_of_decimals_price = tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.number_of_decimals_price, record.number_of_decimals_price)
      tree.set_generated(entry_number_of_decimals_price)
    end
  end

  return offset + length, value, record
end

-- Display: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.display = function(value)
  return "Orderbook Id: "..value
end

-- Dissect: Orderbook Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.orderbook_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pkt Size: Size of the packet including this field

hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size = {}

-- Size: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.size = 2

-- Parse: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.pkt_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Planned Start Date: UTC next planned Date

hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date = {}

-- Size: Planned Start Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date.size = 8

-- Display: Planned Start Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date.display = function(value)
  if #value < 8 then
    return "Planned Start Date: "..value
  end

  return "Planned Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Planned Start Date
hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.planned_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Planned Start Time: UTC next planned time

hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time = {}

-- Size: Planned Start Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time.size = 6

-- Display: Planned Start Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time.display = function(value)
  if #value < 6 then
    return "Planned Start Time: "..value
  end

  return "Planned Start Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Planned Start Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.planned_start_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Premium Unit 4 Price: The premium unit that describes the price unit in the order

hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price = {}

-- Size: Premium Unit 4 Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.size = 1

-- Parse: Premium Unit 4 Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.parse = TvbRange.uint

-- Display: Premium Unit 4 Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.labels = {
  [1] = "Premium Unit 4 Price: Price (1)",
  [2] = "Premium Unit 4 Price: Yield (2)",
  [3] = "Premium Unit 4 Price: Points (3)",
  [4] = "Premium Unit 4 Price: Yield Diff (4)",
  [5] = "Premium Unit 4 Price: Imm Index (5)",
  [6] = "Premium Unit 4 Price: Basis Points (6)",
  [7] = "Premium Unit 4 Price: Inverted Yield (7)",
  [8] = "Premium Unit 4 Price: Percentage Of Nominal (8)",
  [9] = "Premium Unit 4 Price: Dirty Price (9)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.labels[value] or "Premium Unit 4 Price: Unknown("..value..")"
end

-- Dissect: Premium Unit 4 Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.premium_unit_4_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price

hkex_hkexderivatives_combinedretrans_omd_v1_49.price = {}

-- Size: Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size = 4

-- Parse: Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.price.parse = TvbRange.le_int

-- Display: Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Dissect: Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Level: Indicates the price level (within

hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level = {}

-- Size: Price Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.size = 1

-- Parse: Price Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.parse = TvbRange.uint

-- Display: Price Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.display = function(value)
  return "Price Level: "..value
end

-- Dissect: Price Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Method: Specifics the pricing method used for the combo series

hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method = {}

-- Size: Price Method
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.size = 1

-- Parse: Price Method
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.parse = TvbRange.uint

-- Display: Price Method
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.labels = {
  [0] = "Price Method: Not Available (0)",
  [1] = "Price Method: Net Price (1)",
  [2] = "Price Method: Net Value (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.labels[value] or "Price Method: Unknown("..value..")"
end

-- Dissect: Price Method
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Quotation Factor: Implies the contracted value

hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor = {}

-- Size: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.size = 4

-- Parse: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.parse = TvbRange.le_int

-- Display: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.display = function(value)
  return "Price Quotation Factor: "..value
end

-- Dissect: Price Quotation Factor
hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_quotation_factor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Priority

hkex_hkexderivatives_combinedretrans_omd_v1_49.priority = {}

-- Size: Priority
hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.size = 1

-- Parse: Priority
hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.parse = TvbRange.uint

-- Display: Priority
hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.labels = {
  [0] = "Priority: Not Specified (0)",
  [1] = "Priority: Low (1)",
  [2] = "Priority: Medium (2)",
  [3] = "Priority: High (3)",
  [4] = "Priority: Critical (4)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.labels[value] or "Priority: Unknown("..value..")"
end

-- Dissect: Priority
hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Or Call: Identifies whether the series is a put or call type

hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call = {}

-- Size: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.size = 1

-- Parse: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.labels = {
  [0] = "Put Or Call: Undefined (0)",
  [1] = "Put Or Call: Call (1)",
  [2] = "Put Or Call: Put (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.put_or_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Shows the quantity available at Calculated Opening Price

hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity = {}

-- Size: Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.size = 8

-- Parse: Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.parse = TvbRange.le_uint64

-- Display: Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ranking Type: This identifies how the instrument is ranked

hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type = {}

-- Size: Ranking Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.size = 2

-- Parse: Ranking Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.parse = TvbRange.le_uint

-- Display: Ranking Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.labels = {
  [1] = "Ranking Type: Price Then Time (1)",
  [2] = "Ranking Type: Inverted Price Then Time (2)",
  [3] = "Ranking Type: Price Then Traders Then Time (3)",
  [4] = "Ranking Type: Inverted Price Then Traders Then Time (4)",
  [5] = "Ranking Type: Price Then Market Makers Then Time (5)",
  [6] = "Ranking Type: Inverted Price Then Market Makers Then Time (6)",
  [7] = "Ranking Type: Price Then Baits Then Time (7)",
  [8] = "Ranking Type: Inverted Price Then Baits Then Time (8)",
  [11] = "Ranking Type: Price Then Own Orders Then Time (11)",
  [12] = "Ranking Type: Inverted Price Then Own Orders Then Time (12)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.labels[value] or "Ranking Type: Unknown("..value..")"
end

-- Dissect: Ranking Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.ranking_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retrans Status: Status of the Retransmission response

hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status = {}

-- Size: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.size = 1

-- Parse: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.parse = TvbRange.uint

-- Display: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.labels = {
  [0] = "Retrans Status: Request Accepted (0)",
  [1] = "Retrans Status: Unkown Unauthorized Channel Id (1)",
  [2] = "Retrans Status: Messages Not Available (2)",
  [100] = "Retrans Status: Exceeds Maximum Sequence Range (100)",
  [101] = "Retrans Status: Exceeds Maximum Requests In A Day (101)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.labels[value] or "Retrans Status: Unknown("..value..")"
end

-- Dissect: Retrans Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.retrans_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds To State Change: Number of seconds to the next

hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change = {}

-- Size: Seconds To State Change
hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.size = 2

-- Parse: Seconds To State Change
hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.parse = TvbRange.le_uint

-- Display: Seconds To State Change
hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.display = function(value)
  return "Seconds To State Change: "..value
end

-- Dissect: Seconds To State Change
hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.seconds_to_state_change, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Send Time: Send time field — set to 0 on Tcp retrans per §3.5

hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time = {}

-- Size: Send Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time.size = 8

-- Parse: Send Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.send_time
  if hkex_hkexderivatives_combinedretrans_omd_v1_49.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seq Num: Sequence number field — set to 0 on Tcp retrans per §3.5

hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num = {}

-- Size: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.size = 4

-- Parse: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series Status: The actual status of the series

hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status = {}

-- Size: Series Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.size = 1

-- Parse: Series Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.parse = TvbRange.uint

-- Display: Series Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.labels = {
  [0] = "Series Status: Not Available (0)",
  [1] = "Series Status: Active (1)",
  [2] = "Series Status: Suspended (2)",
  [3] = "Series Status: Issued (3)",
  [4] = "Series Status: Delisted (4)",
  [5] = "Series Status: Locked (5)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.labels[value] or "Series Status: Unknown("..value..")"
end

-- Dissect: Series Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session

hkex_hkexderivatives_combinedretrans_omd_v1_49.session = {}

-- Size: Session
hkex_hkexderivatives_combinedretrans_omd_v1_49.session.size = 1

-- Parse: Session
hkex_hkexderivatives_combinedretrans_omd_v1_49.session.parse = TvbRange.uint

-- Display: Session
hkex_hkexderivatives_combinedretrans_omd_v1_49.session.labels = {
  [0] = "Session: T Session (0)",
  [1] = "Session: T Plus One Session (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.session.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.session.labels[value] or "Session: Unknown("..value..")"
end

-- Dissect: Session
hkex_hkexderivatives_combinedretrans_omd_v1_49.session.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.session.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.session.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Status: Status of the session

hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status = {}

-- Size: Session Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.size = 1

-- Parse: Session Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.parse = TvbRange.uint

-- Display: Session Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.labels = {
  [0] = "Session Status: Session Active (0)",
  [5] = "Session Status: Invalid Username Or Ip Address (5)",
  [100] = "Session Status: User Already Connected (100)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.labels[value] or "Session Status: Unknown("..value..")"
end

-- Dissect: Session Status
hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.session_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement: ‘DecimalInPremium’

hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement = {}

-- Size: Settlement
hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.size = 4

-- Parse: Settlement
hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.parse = TvbRange.le_int

-- Display: Settlement
hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Settlement: No Value"
  end

  return "Settlement: "..value
end

-- Dissect: Settlement
hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.settlement, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Currency Id: Full descriptive name of the

hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id = {}

-- Size: Settlement Currency Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id.size = 32

-- Display: Settlement Currency Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id.display = function(value)
  return "Settlement Currency Id: "..value
end

-- Dissect: Settlement Currency Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.settlement_currency_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the order

hkex_hkexderivatives_combinedretrans_omd_v1_49.side = {}

-- Size: Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.side.size = 1

-- Parse: Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.side.parse = TvbRange.uint

-- Display: Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.side.labels = {
  [0] = "Side: Bid (0)",
  [1] = "Side: Offer (1)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.side.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.side.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.side.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source: Source ID for this alert message

hkex_hkexderivatives_combinedretrans_omd_v1_49.source = {}

-- Size: Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.source.size = 1

-- Parse: Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.source.parse = TvbRange.string

-- Display: Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.source.labels = {
  ["H"] = "Source: Trading System (H)",
  ["M"] = "Source: Other Market Alerts (M)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.source.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.source.labels[value] or "Source: Unknown("..value..")"
end

-- Dissect: Source
hkex_hkexderivatives_combinedretrans_omd_v1_49.source.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.source.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.source.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- State: Numeric identification of the State Type

hkex_hkexderivatives_combinedretrans_omd_v1_49.state = {}

-- Size: State
hkex_hkexderivatives_combinedretrans_omd_v1_49.state.size = 2

-- Parse: State
hkex_hkexderivatives_combinedretrans_omd_v1_49.state.parse = TvbRange.le_uint

-- Display: State
hkex_hkexderivatives_combinedretrans_omd_v1_49.state.labels = {
  [0] = "State: End Of The Current State If Not Available (0)",
  [1] = "State: Open Allocation (1)",
  [2] = "State: Market Closed (2)",
  [3] = "State: Market Open (3)",
  [4] = "State: Preopen Session (4)",
  [5] = "State: Preopen Allocation Session (5)",
  [6] = "State: Market Pause (6)",
  [7] = "State: Premarket Activities (7)",
  [8] = "State: Clearing Session Started (8)",
  [9] = "State: Clearing Session Closed (9)",
  [10] = "State: Ahft Market Closed (10)",
  [11] = "State: Ahft Reset Price Information (11)",
  [12] = "State: Ahft Inactive Non Order (12)",
  [13] = "State: Ahft Reset Price Information For Next Business Day (13)",
  [14] = "State: Ahft Market Open (14)",
  [15] = "State: Ahft Market Open Price Limit (15)",
  [16] = "State: Ahft Premarket Activities (16)",
  [17] = "State: Market Open With Price Controls (17)",
  [18] = "State: Market Closed Today (18)",
  [19] = "State: Market Open With Dynamic Price Banding Mechanism (19)",
  [20] = "State: Site Failover (20)",
  [21] = "State: Market Closed Today E (21)",
  [22] = "State: Ahft Market Closed E (22)",
  [23] = "State: Market Open With Dpbm And Vcm (23)",
  [24] = "State: Market Open With Vcm (24)",
  [25] = "State: Vcm Cool Off Status With Dynamic Price Banding Mechansim (25)",
  [26] = "State: Vcm Cool Off Status (26)",
  [27] = "State: Reset Counter For Vcm (27)",
  [28] = "State: Halt (28)",
  [29] = "State: Reset Price Information (29)",
  [30] = "State: Block Trade Only (30)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.state.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.state.labels[value] or "State: Unknown("..value..")"
end

-- Dissect: State
hkex_hkexderivatives_combinedretrans_omd_v1_49.state.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.state.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.state.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- State Level: Indicates the level which a state applies

hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level = {}

-- Size: State Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.size = 2

-- Parse: State Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.parse = TvbRange.le_uint

-- Display: State Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.labels = {
  [1] = "State Level: Market (1)",
  [2] = "State Level: Instrument Type (2)",
  [3] = "State Level: Instrument Class (3)",
  [4] = "State Level: Instrument Series (4)",
  [5] = "State Level: Underlying (5)",
  [99] = "State Level: End Of Business Day (99)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.labels[value] or "State Level: Unknown("..value..")"
end

-- Dissect: State Level
hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.state_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Statistics Aggregate Quantity: Volume – total within the latest

hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity = {}

-- Size: Statistics Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.size = 8

-- Parse: Statistics Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.parse = TvbRange.le_int64

-- Display: Statistics Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.display = function(value)
  return "Statistics Aggregate Quantity: "..value
end

-- Dissect: Statistics Aggregate Quantity
hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.statistics_aggregate_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: In general, it is the price at which a

hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price = {}

-- Size: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.size = 4

-- Parse: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.parse = TvbRange.le_int

-- Display: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suspended: Defines if the commodity is

hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended = {}

-- Size: Suspended
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.size = 1

-- Parse: Suspended
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.parse = TvbRange.string

-- Display: Suspended
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.labels = {
  ["Y"] = "Suspended: Yes (Y)",
  ["N"] = "Suspended: No (N)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.labels[value] or "Suspended: Unknown("..value..")"
end

-- Dissect: Suspended
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.suspended, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suspension Indicator: Indicates if the series is suspended

hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator = {}

-- Size: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.size = 1

-- Parse: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.parse = TvbRange.uint

-- Display: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.labels = {
  [1] = "Suspension Indicator: Suspended For Trading (1)",
  [2] = "Suspension Indicator: Not Suspended (2)",
  [3] = "Suspension Indicator: Locked (3)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.labels[value] or "Suspension Indicator: Unknown("..value..")"
end

-- Dissect: Suspension Indicator
hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.suspension_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Short Name

hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol = {}

-- Size: Symbol
hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.size = 32

-- Display: Symbol
hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Step Size: Minimum Fluctuation of the

hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size = {}

-- Size: Tick Step Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.size = 4

-- Parse: Tick Step Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.parse = TvbRange.le_int

-- Display: Tick Step Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.display = function(value)
  return "Tick Step Size: "..value
end

-- Dissect: Tick Step Size
hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.tick_step_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tradable: Defines if the instrument is a

hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable = {}

-- Size: Tradable
hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.size = 1

-- Parse: Tradable
hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.parse = TvbRange.uint

-- Display: Tradable
hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.labels = {
  [1] = "Tradable: Yes (1)",
  [2] = "Tradable: No (2)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.tradable, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique trade identification

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id = {}

-- Size: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.size = 8

-- Parse: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Report Volume: Total volume of reported trades

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume = {}

-- Size: Trade Report Volume
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.size = 8

-- Parse: Trade Report Volume
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.parse = TvbRange.le_uint64

-- Display: Trade Report Volume
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.display = function(value)
  return "Trade Report Volume: "..value
end

-- Dissect: Trade Report Volume
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_report_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Side: Side of Orderbook ID

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side = {}

-- Size: Trade Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.size = 1

-- Parse: Trade Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.parse = TvbRange.uint

-- Display: Trade Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.labels = {
  [0] = "Trade Side: Not Available (0)",
  [1] = "Trade Side: Not Defined (1)",
  [2] = "Trade Side: Buy Order (2)",
  [3] = "Trade Side: Sell Order (3)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.labels[value] or "Trade Side: Unknown("..value..")"
end

-- Dissect: Trade Side
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade State

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state = {}

-- Size: Trade State
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.size = 1

-- Parse: Trade State
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.parse = TvbRange.uint

-- Display: Trade State
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.labels = {
  [1] = "Trade State: Given Up Trade (1)",
  [2] = "Trade State: Rectified (2)",
  [3] = "Trade State: Deleted (3)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.labels[value] or "Trade State: Unknown("..value..")"
end

-- Dissect: Trade State
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Time: Date and time of the last

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time = {}

-- Size: Trade Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.size = 8

-- Parse: Trade Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.parse = TvbRange.le_uint64

-- Dissect: Trade Time
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_time
  if hkex_hkexderivatives_combinedretrans_omd_v1_49.timestamp_format == 3 then field = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover: Turnover of the current business day up to the close of the session

hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover = {}

-- Size: Turnover
hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.size = 8

-- Parse: Turnover
hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.parse = TvbRange.le_uint64

-- Display: Turnover
hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.display = function(value)
  return "Turnover: "..value
end

-- Dissect: Turnover
hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Code: Underlying Code of the Commodity

hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code = {}

-- Size: Underlying Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code.size = 20

-- Display: Underlying Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code.display = function(value)
  return "Underlying Code: "..value
end

-- Dissect: Underlying Code
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.underlying_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Price Unit: The price unit for the underlying

hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit = {}

-- Size: Underlying Price Unit
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.size = 1

-- Parse: Underlying Price Unit
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.parse = TvbRange.uint

-- Display: Underlying Price Unit
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.labels = {
  [1] = "Underlying Price Unit: Price (1)",
  [2] = "Underlying Price Unit: Yield (2)",
  [3] = "Underlying Price Unit: Points (3)",
  [4] = "Underlying Price Unit: Yield Diff (4)",
  [5] = "Underlying Price Unit: Imm Index (5)",
  [6] = "Underlying Price Unit: Basis Points (6)",
  [7] = "Underlying Price Unit: Inverted Yield (7)",
  [8] = "Underlying Price Unit: Percentage Of Nominal (8)",
  [9] = "Underlying Price Unit: Dirty Price (9)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.labels[value] or "Underlying Price Unit: Unknown("..value..")"
end

-- Dissect: Underlying Price Unit
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.underlying_price_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Type: Type of the underlying

hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type = {}

-- Size: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.size = 1

-- Parse: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.parse = TvbRange.uint

-- Display: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.labels = {
  [1] = "Underlying Type: Stock (1)",
  [2] = "Underlying Type: Currency (2)",
  [3] = "Underlying Type: Interest Rate (3)",
  [4] = "Underlying Type: Energy (4)",
  [5] = "Underlying Type: Soft And Agrics (5)",
  [6] = "Underlying Type: Metal (6)",
  [7] = "Underlying Type: Stock Index (7)",
  [8] = "Underlying Type: Currency Index (8)",
  [9] = "Underlying Type: Interest Rate Index (9)",
  [10] = "Underlying Type: Energy Index (10)",
  [11] = "Underlying Type: Softs And Agrics Index (11)",
  [12] = "Underlying Type: Metal Index (12)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.labels[value] or "Underlying Type: Unknown("..value..")"
end

-- Dissect: Underlying Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.underlying_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Action: Type of market data update action

hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action = {}

-- Size: Update Action
hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.size = 1

-- Parse: Update Action
hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.parse = TvbRange.uint

-- Display: Update Action
hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.labels = {
  [0] = "Update Action: New (0)",
  [1] = "Update Action: Change (1)",
  [2] = "Update Action: Delete (2)",
  [74] = "Update Action: Clear (74)",
}

hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.display = function(value)
  return hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.labels[value] or "Update Action: Unknown("..value..")"
end

-- Dissect: Update Action
hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.size
  local range = buffer(offset, length)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.update_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username to log on, padded

hkex_hkexderivatives_combinedretrans_omd_v1_49.username = {}

-- Size: Username
hkex_hkexderivatives_combinedretrans_omd_v1_49.username.size = 12

-- Display: Username
hkex_hkexderivatives_combinedretrans_omd_v1_49.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
hkex_hkexderivatives_combinedretrans_omd_v1_49.username.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.username.size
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

  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scaled Calculated Opening Price

hkex_hkexderivatives_combinedretrans_omd_v1_49.scaled_calculated_opening_price = {}

-- Display: Scaled Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.scaled_calculated_opening_price.display = function(value)
  return "Scaled Calculated Opening Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.scaled_calculated_opening_price.composite = function(buffer, offset, record, packet, parent)
  local length = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.scaled_calculated_opening_price, range, 0/0, "Scaled Calculated Opening Price: No Value")
    local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.display(mantissa)

    tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.calculated_opening_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.number_of_decimals_price)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.scaled_calculated_opening_price.display(value)
  local field_tree = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.scaled_calculated_opening_price, range, value, display)
  local mantissa_display = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.display(mantissa)

  tree.add(field_tree, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.calculated_opening_price, range, mantissa, mantissa_display)

  local number_of_decimals_price_entry = tree.add(field_tree, "Number Of Decimals Price: " .. tostring(record.number_of_decimals_price))
  tree.set_generated(number_of_decimals_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Calculated Opening Price
hkex_hkexderivatives_combinedretrans_omd_v1_49.scaled_calculated_opening_price.dissect = function(buffer, offset, packet, parent)
  if hkex_hkexderivatives_combinedretrans_omd_v1_49.format_decimals then
    local record = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.current
    if record ~= nil and record.number_of_decimals_price ~= nil then
      return hkex_hkexderivatives_combinedretrans_omd_v1_49.scaled_calculated_opening_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Hkex HkexDerivatives CombinedRetrans Omd 1.49
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Trade Statistics Message: Trade information for completed deals

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message = {}

-- Size: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.session.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.open.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.high.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.low.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.size

-- Display: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect(buffer, index, packet, parent)

  -- Deal Source: Uint8
  index, deal_source = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_source.dissect(buffer, index, packet, parent)

  -- Session: Uint8
  index, session = hkex_hkexderivatives_combinedretrans_omd_v1_49.session.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  end

  -- Statistics Aggregate Quantity: Int64
  index, statistics_aggregate_quantity = hkex_hkexderivatives_combinedretrans_omd_v1_49.statistics_aggregate_quantity.dissect(buffer, index, packet, parent)

  -- Open: Int32
  index, open = hkex_hkexderivatives_combinedretrans_omd_v1_49.open.dissect(buffer, index, packet, parent)

  -- High: Int32
  index, high = hkex_hkexderivatives_combinedretrans_omd_v1_49.high.dissect(buffer, index, packet, parent)

  -- Low: Int32
  index, low = hkex_hkexderivatives_combinedretrans_omd_v1_49.low.dissect(buffer, index, packet, parent)

  -- Filler 4: 4 Byte
  if show.padding then
    index, filler_4 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size
  end

  -- Trade Report Volume: Uint64
  index, trade_report_volume = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.dissect(buffer, index, packet, parent)

  -- Deal Count: Uint32
  index, deal_count = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.dissect(buffer, index, packet, parent)

  -- Turnover: Uint64
  index, turnover = hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_statistics_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Amendment Message: Represents a trade amendment or cancellation

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message = {}

-- Size: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size

-- Display: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Id: Uint64
  index, trade_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.dissect(buffer, index, packet, parent)

  -- Combo Group Id: Uint32
  index, combo_group_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect(buffer, index, packet, parent)

  -- Quantity: Uint64
  index, quantity = hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.dissect(buffer, index, packet, parent)

  -- Trade Time: Uint64
  index, trade_time = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.dissect(buffer, index, packet, parent)

  -- Trade State: Uint8
  index, trade_state = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_state.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  end

  return index
end

-- Dissect: Trade Amendment Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_amendment_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Deal Info: Trade condition bitmap

hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info = {}

-- Size: Deal Info
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.size = 2

-- Parse: Deal Info
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.parse = TvbRange.le_uint

-- Display: Deal Info
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Reported Trade flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Reported Trade"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Deal Info
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.bits = function(range, value, packet, parent)

  -- Reported Trade: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.reported_trade, range, value)

  -- Unused 15: 15 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_15, range, value)
end

-- Dissect: Deal Info
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.dissect = function(buffer, offset, packet, parent)
  local size = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.size
  local range = buffer(offset, size)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_info, range, display)

  if show.structs then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Condition: Trade condition bitmap

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition = {}

-- Size: Trade Condition
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.size = 2

-- Parse: Trade Condition
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.parse = TvbRange.le_uint

-- Display: Trade Condition
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Late Trade flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Late Trade"
  end
  -- Is Internal Trade Or Cross flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Internal Trade Or Cross"
  end
  -- Is Buy Write flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Buy Write"
  end
  -- Is Off Market flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Off Market"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Condition
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.bits = function(range, value, packet, parent)

  -- Late Trade: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.late_trade, range, value)

  -- Internal Trade Or Cross: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.internal_trade_or_cross, range, value)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_1, range, value)

  -- Buy Write: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.buy_write, range, value)

  -- Off Market: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.off_market, range, value)

  -- Unused 11: 11 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_11, range, value)
end

-- Dissect: Trade Condition
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.dissect = function(buffer, offset, packet, parent)
  local size = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.size
  local range = buffer(offset, size)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_condition, range, display)

  if show.structs then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Deal Type: Deal type bitmap

hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type = {}

-- Size: Deal Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.size = 1

-- Parse: Deal Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.parse = TvbRange.le_uint

-- Display: Deal Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Printable flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Printable"
  end
  -- Is Occurred At Cross flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Occurred At Cross"
  end
  -- Is Reported Trade flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Reported Trade"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Deal Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.bits = function(range, value, packet, parent)

  -- Printable: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.printable, range, value)

  -- Occurred At Cross: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.occurred_at_cross, range, value)

  -- Reported Trade: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.reported_trade, range, value)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_5, range, value)
end

-- Dissect: Deal Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.dissect = function(buffer, offset, packet, parent)
  local size = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.size
  local range = buffer(offset, size)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.display(range, value, packet, parent)
  local element = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.deal_type, range, display)

  if show.structs then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Message: The trade message is generated each time a trade has been performed

hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message = {}

-- Size: Trade Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.size

-- Display: Trade Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect(buffer, index, packet, parent)

  -- Trade Id: Uint64
  index, trade_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_id.dissect(buffer, index, packet, parent)

  -- Combo Group Id: Uint32
  index, combo_group_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_group_id.dissect(buffer, index, packet, parent)

  -- Trade Side: Uint8
  index, trade_side = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_side.dissect(buffer, index, packet, parent)

  -- Deal Type: Struct of 4 fields
  index, deal_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_type.dissect(buffer, index, packet, parent)

  -- Trade Condition: Struct of 6 fields
  index, trade_condition = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_condition.dissect(buffer, index, packet, parent)

  -- Deal Info: Struct of 2 fields
  index, deal_info = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_info.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  end

  -- Quantity: Uint64
  index, quantity = hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.dissect(buffer, index, packet, parent)

  -- Trade Time: Uint64
  index, trade_time = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.trade_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Commodity Status Message: The Commodity Status message is generated whenever a commodity status
-- changes

hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message = {}

-- Size: Commodity Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.size

-- Display: Commodity Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Commodity Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Commodity Code: Uint16
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.dissect(buffer, index, packet, parent)

  -- Suspended: String
  index, suspended = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspended.dissect(buffer, index, packet, parent)

  -- Locked: Uint8
  index, locked = hkex_hkexderivatives_combinedretrans_omd_v1_49.locked.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Commodity Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_status_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Status Message: The Series Status message is generated whenever there is a change to
-- suspension indicator or series status, or when the date/time of last trading is changed

hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message = {}

-- Size: Series Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size

-- Display: Series Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Suspension Indicator: Uint8
  index, suspension_indicator = hkex_hkexderivatives_combinedretrans_omd_v1_49.suspension_indicator.dissect(buffer, index, packet, parent)

  -- Series Status: Uint8
  index, series_status = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  end

  return index
end

-- Dissect: Series Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_status_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Status Message: The Market Status message can be used to derive the active state of a
-- series

hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message = {}

-- Size: Market Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.market.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.state.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size

-- Display: Market Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- State Level: Uint16
  index, state_level = hkex_hkexderivatives_combinedretrans_omd_v1_49.state_level.dissect(buffer, index, packet, parent)

  -- Market: Uint8
  index, market = hkex_hkexderivatives_combinedretrans_omd_v1_49.market.dissect(buffer, index, packet, parent)

  -- Instrument: Uint8
  index, instrument = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Commodity Code: Uint16
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  end

  -- Actual Start Date: String
  index, actual_start_date = hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_date.dissect(buffer, index, packet, parent)

  -- Actual Start Time: String
  index, actual_start_time = hkex_hkexderivatives_combinedretrans_omd_v1_49.actual_start_time.dissect(buffer, index, packet, parent)

  -- Planned Start Date: String
  index, planned_start_date = hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_date.dissect(buffer, index, packet, parent)

  -- Planned Start Time: String
  index, planned_start_time = hkex_hkexderivatives_combinedretrans_omd_v1_49.planned_start_time.dissect(buffer, index, packet, parent)

  -- Seconds To State Change: Uint16
  index, seconds_to_state_change = hkex_hkexderivatives_combinedretrans_omd_v1_49.seconds_to_state_change.dissect(buffer, index, packet, parent)

  -- State: Uint16
  index, state = hkex_hkexderivatives_combinedretrans_omd_v1_49.state.dissect(buffer, index, packet, parent)

  -- Priority: Uint8
  index, priority = hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  end

  return index
end

-- Dissect: Market Status Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market_status_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Statistics Message: Provides series information including high, low and open prices

hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message = {}

-- Size: Series Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.session.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.open.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.high.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.low.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.size

-- Display: Series Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Session: Uint8
  index, session = hkex_hkexderivatives_combinedretrans_omd_v1_49.session.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  end

  -- Open: Int32
  index, open = hkex_hkexderivatives_combinedretrans_omd_v1_49.open.dissect(buffer, index, packet, parent)

  -- High: Int32
  index, high = hkex_hkexderivatives_combinedretrans_omd_v1_49.high.dissect(buffer, index, packet, parent)

  -- Low: Int32
  index, low = hkex_hkexderivatives_combinedretrans_omd_v1_49.low.dissect(buffer, index, packet, parent)

  -- Trade Report Volume: Uint64
  index, trade_report_volume = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_report_volume.dissect(buffer, index, packet, parent)

  -- Deal Count: Uint32
  index, deal_count = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect(buffer, index, packet, parent)

  -- Turnover: Uint64
  index, turnover = hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Series Statistics Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_statistics_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Response

hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response = {}

-- Size: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.size

-- Display: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: Uint16
  index, channel_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.dissect(buffer, index, packet, parent)

  -- Retrans Status: Uint8
  index, retrans_status = hkex_hkexderivatives_combinedretrans_omd_v1_49.retrans_status.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  -- Begin Seq Num: Uint32
  index, begin_seq_num = hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Uint32
  index, end_seq_num = hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.retransmission_response, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request

hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request = {}

-- Size: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.size

-- Display: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: Uint16
  index, channel_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.channel_id.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  end

  -- Begin Seq Num: Uint32
  index, begin_seq_num = hkex_hkexderivatives_combinedretrans_omd_v1_49.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Uint32
  index, end_seq_num = hkex_hkexderivatives_combinedretrans_omd_v1_49.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.retransmission_request, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Response

hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response = {}

-- Size: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size

-- Display: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Status: Uint8
  index, session_status = hkex_hkexderivatives_combinedretrans_omd_v1_49.session_status.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  end

  return index
end

-- Dissect: Logon Response
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.logon_response, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon

hkex_hkexderivatives_combinedretrans_omd_v1_49.logon = {}

-- Size: Logon
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.username.size

-- Display: Logon
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: String
  index, username = hkex_hkexderivatives_combinedretrans_omd_v1_49.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon
hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.logon, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Complete: This message is published to mark the end of a refresh cycle

hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete = {}

-- Size: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.size

-- Display: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Uint32
  index, last_seq_num = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Complete
hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.refresh_complete, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Combination Definition Message: Describes a combination orderbook

hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message = {}

-- Size: Combination Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.size

-- Display: Combination Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Combo Orderbook Id: Uint32
  index, combo_orderbook_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.combo_orderbook_id.dissect(buffer, index, packet, parent)

  -- Leg Orderbook Id: Uint32
  index, leg_orderbook_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_orderbook_id.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  end

  -- Leg Side: String
  index, leg_side = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Int32
  index, leg_ratio = hkex_hkexderivatives_combinedretrans_omd_v1_49.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.combination_definition_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Definition Extended Message: Describes series static data

hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message = {}

-- Size: Series Definition Extended Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.country.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.market.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading.size

-- Display: Series Definition Extended Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Definition Extended Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.dissect(buffer, index, packet, parent)

  -- Country: Uint8
  index, country = hkex_hkexderivatives_combinedretrans_omd_v1_49.country.dissect(buffer, index, packet, parent)

  -- Market: Uint8
  index, market = hkex_hkexderivatives_combinedretrans_omd_v1_49.market.dissect(buffer, index, packet, parent)

  -- Instrument Group: Uint8
  index, instrument_group = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.dissect(buffer, index, packet, parent)

  -- Modifier: Uint8
  index, modifier = hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.dissect(buffer, index, packet, parent)

  -- Commodity Code: Uint16
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.dissect(buffer, index, packet, parent)

  -- Expiry Date: Uint16
  index, expiry_date = hkex_hkexderivatives_combinedretrans_omd_v1_49.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: Int32
  index, strike_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.dissect(buffer, index, packet, parent)

  -- Contract Size Extended: Int64
  index, contract_size_extended = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size_extended.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.dissect(buffer, index, packet, parent)

  -- Series Status: Uint8
  index, series_status = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status.dissect(buffer, index, packet, parent)

  -- Effective Tomorrow: Uint8
  index, effective_tomorrow = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.dissect(buffer, index, packet, parent)

  -- Price Quotation Factor: Int32
  index, price_quotation_factor = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.dissect(buffer, index, packet, parent)

  -- Price Method: Uint8
  index, price_method = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_method.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  -- Effective Exp Date: String
  index, effective_exp_date = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_exp_date.dissect(buffer, index, packet, parent)

  -- Date Time Last Trading: Int64
  index, date_time_last_trading = hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_last_trading.dissect(buffer, index, packet, parent)

  -- Date Time First Trading: Int64
  index, date_time_first_trading = hkex_hkexderivatives_combinedretrans_omd_v1_49.date_time_first_trading.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Series Definition Extended Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_definition_extended_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Definition Base Message: Describes basic series information

hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message = {}

-- Size: Series Definition Base Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size

-- Display: Series Definition Base Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Definition Base Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32
  index, orderbook_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = hkex_hkexderivatives_combinedretrans_omd_v1_49.symbol.dissect(buffer, index, packet, parent)

  -- Financial Product: Uint8
  index, financial_product = hkex_hkexderivatives_combinedretrans_omd_v1_49.financial_product.dissect(buffer, index, packet, parent)

  -- Number Of Decimals Price: Uint16
  index, number_of_decimals_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_decimals_price.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Uint8
  index, number_of_legs = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_legs.dissect(buffer, index, packet, parent)

  -- Strike Price: Int32
  index, strike_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.strike_price.dissect(buffer, index, packet, parent)

  -- Expiration Date: String
  index, expiration_date = hkex_hkexderivatives_combinedretrans_omd_v1_49.expiration_date.dissect(buffer, index, packet, parent)

  -- Decimal In Strike Price: Uint16
  index, decimal_in_strike_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Uint8
  index, put_or_call = hkex_hkexderivatives_combinedretrans_omd_v1_49.put_or_call.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  -- Cache Series Definition Base Message record by orderbook_id
  if show.records and not packet.visited then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.captured.series_definition_base_message[orderbook_id] = {
      record_frame = packet.number,
      record_previous = hkex_hkexderivatives_combinedretrans_omd_v1_49.captured.series_definition_base_message[orderbook_id],
      orderbook_id = orderbook_id,
      symbol = symbol,
      number_of_decimals_price = number_of_decimals_price,
    }
  end

  return index
end

-- Dissect: Series Definition Base Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.series_definition_base_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Class Definition Message: Describes individual instrument classes available from the OMD-D system

hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message = {}

-- Size: Class Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.country.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.market.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size

-- Display: Class Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Class Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Country: Uint8
  index, country = hkex_hkexderivatives_combinedretrans_omd_v1_49.country.dissect(buffer, index, packet, parent)

  -- Market: Uint8
  index, market = hkex_hkexderivatives_combinedretrans_omd_v1_49.market.dissect(buffer, index, packet, parent)

  -- Instrument Group: Uint8
  index, instrument_group = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_group.dissect(buffer, index, packet, parent)

  -- Modifier: Uint8
  index, modifier = hkex_hkexderivatives_combinedretrans_omd_v1_49.modifier.dissect(buffer, index, packet, parent)

  -- Commodity Code: Uint16
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  end

  -- Price Quotation Factor: Int32
  index, price_quotation_factor = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_quotation_factor.dissect(buffer, index, packet, parent)

  -- Contract Size: Uint32
  index, contract_size = hkex_hkexderivatives_combinedretrans_omd_v1_49.contract_size.dissect(buffer, index, packet, parent)

  -- Decimal In Strike Price: Uint16
  index, decimal_in_strike_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_strike_price.dissect(buffer, index, packet, parent)

  -- Decimal In Contract Size: Uint16
  index, decimal_in_contract_size = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_contract_size.dissect(buffer, index, packet, parent)

  -- Decimal In Premium: Uint16
  index, decimal_in_premium = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_premium.dissect(buffer, index, packet, parent)

  -- Ranking Type: Uint16
  index, ranking_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.ranking_type.dissect(buffer, index, packet, parent)

  -- Tradable: Uint8
  index, tradable = hkex_hkexderivatives_combinedretrans_omd_v1_49.tradable.dissect(buffer, index, packet, parent)

  -- Premium Unit 4 Price: Uint8
  index, premium_unit_4_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.premium_unit_4_price.dissect(buffer, index, packet, parent)

  -- Base Currency: String
  index, base_currency = hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.dissect(buffer, index, packet, parent)

  -- Instrument Class Id: String
  index, instrument_class_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_id.dissect(buffer, index, packet, parent)

  -- Instrument Class Name: String
  index, instrument_class_name = hkex_hkexderivatives_combinedretrans_omd_v1_49.instrument_class_name.dissect(buffer, index, packet, parent)

  -- Is Fractions: String
  index, is_fractions = hkex_hkexderivatives_combinedretrans_omd_v1_49.is_fractions.dissect(buffer, index, packet, parent)

  -- Settlement Currency Id: String
  index, settlement_currency_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement_currency_id.dissect(buffer, index, packet, parent)

  -- Effective Tomorrow: Uint8
  index, effective_tomorrow = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.dissect(buffer, index, packet, parent)

  -- Tick Step Size: Int32
  index, tick_step_size = hkex_hkexderivatives_combinedretrans_omd_v1_49.tick_step_size.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  return index
end

-- Dissect: Class Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.class_definition_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Commodity Definition Message: Describes individual commodities available from the OMD-D system

hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message = {}

-- Size: Commodity Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size

-- Display: Commodity Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Commodity Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Commodity Code: Uint16
  index, commodity_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_code.dissect(buffer, index, packet, parent)

  -- Decimal In Underlying Price: Uint16
  index, decimal_in_underlying_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.decimal_in_underlying_price.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.isin_code.dissect(buffer, index, packet, parent)

  -- Base Currency: String
  index, base_currency = hkex_hkexderivatives_combinedretrans_omd_v1_49.base_currency.dissect(buffer, index, packet, parent)

  -- Underlying Price Unit: Uint8
  index, underlying_price_unit = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_price_unit.dissect(buffer, index, packet, parent)

  -- Commodity Name: String
  index, commodity_name = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_name.dissect(buffer, index, packet, parent)

  -- Nominal Value: Int64
  index, nominal_value = hkex_hkexderivatives_combinedretrans_omd_v1_49.nominal_value.dissect(buffer, index, packet, parent)

  -- Underlying Code: String
  index, underlying_code = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_code.dissect(buffer, index, packet, parent)

  -- Underlying Type: Uint8
  index, underlying_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.underlying_type.dissect(buffer, index, packet, parent)

  -- Effective Tomorrow: Uint8
  index, effective_tomorrow = hkex_hkexderivatives_combinedretrans_omd_v1_49.effective_tomorrow.dissect(buffer, index, packet, parent)

  -- Commodity Id: String
  index, commodity_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_id.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_2.size
  end

  return index
end

-- Dissect: Commodity Definition Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.commodity_definition_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Request: The Quote Request message is generated whenever market participants request a new
-- quotation

hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request = {}

-- Size: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size

-- Display: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Number Of Lots: Int32
  index, number_of_lots = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_lots.dissect(buffer, index, packet, parent)

  -- Bid Ask Flag: Uint8
  index, bid_ask_flag = hkex_hkexderivatives_combinedretrans_omd_v1_49.bid_ask_flag.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  end

  return index
end

-- Dissect: Quote Request
hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.quote_request, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Clear Message: The Orderbook Clear message is used to inform clients that all existing
-- orders should be removed from both the bid and ask sides of the specified orderbook

hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message = {}

-- Size: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size

-- Display: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Clear Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.orderbook_clear_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delete Order Message: The Delete Order message is generated when an existing order identified by
-- the OrderBookID, OrderID and Side is deleted

hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message = {}

-- Size: Delete Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size

-- Display: Delete Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v1_49.side.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  return index
end

-- Dissect: Delete Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.delete_order_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Type: Order type bitmap

hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type = {}

-- Size: Order Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.size = 2

-- Parse: Order Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.parse = TvbRange.le_uint

-- Display: Order Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Force flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Force"
  end
  -- Is Short Sell flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Short Sell"
  end
  -- Is Market Bid flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Market Bid"
  end
  -- Is Price Stabilization flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Price Stabilization"
  end
  -- Is Override Crossing flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Override Crossing"
  end
  -- Is Undisclosed flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Undisclosed"
  end
  -- Is Fill And Kill Immediately flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Fill And Kill Immediately"
  end
  -- Is Firm Color Disabled flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Firm Color Disabled"
  end
  -- Is Convert To Aggressive flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Convert To Aggressive"
  end
  -- Is Bait Or Implied Order flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Bait Or Implied Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.bits = function(range, value, packet, parent)

  -- Force: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.force, range, value)

  -- Short Sell: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.short_sell, range, value)

  -- Market Bid: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market_bid, range, value)

  -- Price Stabilization: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.price_stabilization, range, value)

  -- Override Crossing: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.override_crossing, range, value)

  -- Undisclosed: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.undisclosed, range, value)

  -- Unused Order Type Bit 7: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_7, range, value)

  -- Unused Order Type Bit 8: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_8, range, value)

  -- Unused Order Type Bit 9: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_9, range, value)

  -- Unused Order Type Bit 10: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_10, range, value)

  -- Fill And Kill Immediately: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.fill_and_kill_immediately, range, value)

  -- Firm Color Disabled: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.firm_color_disabled, range, value)

  -- Convert To Aggressive: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.convert_to_aggressive, range, value)

  -- Bait Or Implied Order: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.bait_or_implied_order, range, value)

  -- Unused Order Type Bit 15: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_15, range, value)

  -- Unused Order Type Bit 16: 1 Bit
  tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.unused_order_type_bit_16, range, value)
end

-- Dissect: Order Type
hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.dissect = function(buffer, offset, packet, parent)
  local size = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.size
  local range = buffer(offset, size)
  local value = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.parse(range)
  local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.order_type, range, display)

  if show.structs then
    hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Modify Order Message: The Modify Order message is generated when an existing order identified by
-- the OrderID is modified

hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message = {}

-- Size: Modify Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.size

-- Display: Modify Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect(buffer, index, packet, parent)

  -- Order Quantity: Uint32
  index, order_quantity = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v1_49.side.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  -- Order Type: Struct of 16 fields
  index, order_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.dissect(buffer, index, packet, parent)

  -- Order Book Position: Uint32
  index, order_book_position = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.modify_order_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message: The Add Order message is generated when a new order is inserted into the order
-- book

hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message = {}

-- Size: Add Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.size

-- Display: Add Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect(buffer, index, packet, parent)

  -- Order Quantity: Uint32
  index, order_quantity = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_quantity.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v1_49.side.dissect(buffer, index, packet, parent)

  -- Lot Type: Uint8
  index, lot_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.lot_type.dissect(buffer, index, packet, parent)

  -- Order Type: Struct of 16 fields
  index, order_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_type.dissect(buffer, index, packet, parent)

  -- Order Book Position: Uint32
  index, order_book_position = hkex_hkexderivatives_combinedretrans_omd_v1_49.order_book_position.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.add_order_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Open Interest Message: Issued to show the Previous Day settlement price and open interest

hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message = {}

-- Size: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.size

-- Display: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Day Indicator: Uint16
  index, day_indicator = hkex_hkexderivatives_combinedretrans_omd_v1_49.day_indicator.dissect(buffer, index, packet, parent)

  -- Filler 6: 6 Byte
  if show.padding then
    index, filler_6 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_6.size
  end

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Settlement: Int32
  index, settlement = hkex_hkexderivatives_combinedretrans_omd_v1_49.settlement.dissect(buffer, index, packet, parent)

  -- Deal Count: Uint32
  index, deal_count = hkex_hkexderivatives_combinedretrans_omd_v1_49.deal_count.dissect(buffer, index, packet, parent)

  -- Gross Oi: Int32
  index, gross_oi = hkex_hkexderivatives_combinedretrans_omd_v1_49.gross_oi.dissect(buffer, index, packet, parent)

  -- Net Oi: Int32
  index, net_oi = hkex_hkexderivatives_combinedretrans_omd_v1_49.net_oi.dissect(buffer, index, packet, parent)

  -- Turnover: Uint64
  index, turnover = hkex_hkexderivatives_combinedretrans_omd_v1_49.turnover.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.open_interest_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Alert Message: The Market Alert message is generated periodically to relay market
-- announcements and alerts

hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message = {}

-- Calculate size of: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.source.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.header.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.size

  -- Calculate field size from count
  local content_count = buffer(offset + index - 1, 1):uint()
  index = index + content_count * 320

  return index
end

-- Display: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Alert Id: Uint16
  index, alert_id = hkex_hkexderivatives_combinedretrans_omd_v1_49.alert_id.dissect(buffer, index, packet, parent)

  -- Source: String
  index, source = hkex_hkexderivatives_combinedretrans_omd_v1_49.source.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  -- Header: Binary
  index, header = hkex_hkexderivatives_combinedretrans_omd_v1_49.header.dissect(buffer, index, packet, parent)

  -- Last Fragment: String
  index, last_fragment = hkex_hkexderivatives_combinedretrans_omd_v1_49.last_fragment.dissect(buffer, index, packet, parent)

  -- Info Type: Uint8
  index, info_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.info_type.dissect(buffer, index, packet, parent)

  -- Priority: Uint8
  index, priority = hkex_hkexderivatives_combinedretrans_omd_v1_49.priority.dissect(buffer, index, packet, parent)

  -- No Lines: Uint8
  index, no_lines = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_lines.dissect(buffer, index, packet, parent)

  -- Repeating: Content
  for content_index = 1, no_lines do
    index, content = hkex_hkexderivatives_combinedretrans_omd_v1_49.content.dissect(buffer, index, packet, parent, content_index)
  end

  return index
end

-- Dissect: Market Alert Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.market_alert_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Implied Volatility Message: Contains implied volitility

hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message = {}

-- Size: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.size

-- Display: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Implied Volatility: Uint32
  index, implied_volatility = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Implied Volatility Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.implied_volatility_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Disaster Recovery Signal Message: The Disaster Recovery Signal message is sent on a dedicated
-- multicast channel whenever a site failover scenario is triggered

hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message = {}

-- Size: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.size

-- Display: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dr Status: Uint32
  index, dr_status = hkex_hkexderivatives_combinedretrans_omd_v1_49.dr_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Signal Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.disaster_recovery_signal_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Reset: The Sequence Reset message is sent on each multicast channel at start of day

hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset = {}

-- Size: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.size

-- Display: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Seq No: Uint32
  index, new_seq_no = hkex_hkexderivatives_combinedretrans_omd_v1_49.new_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Reset
hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.sequence_reset, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Calculated Opening Price Message: The Calculated Opening Price (COP) message indicates an
-- instrument's theoretical opening price during the pre-opening phases of the market prior to an
-- auction

hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message = {}

-- Size: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.size

-- Display: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Calculated Opening Price: Int32
  index, calculated_opening_price = hkex_hkexderivatives_combinedretrans_omd_v1_49.scaled_calculated_opening_price.dissect(buffer, index, packet, parent)

  -- Filler 4: 4 Byte
  if show.padding then
    index, filler_4 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size
  end

  -- Quantity: Uint64
  index, quantity = hkex_hkexderivatives_combinedretrans_omd_v1_49.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Calculated Opening Price Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.calculated_opening_price_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Book Entry: The aggregate order book is sent whenever there is a orderbook change

hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry = {}

-- Size: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.side.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size

-- Display: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.fields = function(buffer, offset, packet, parent, book_entry_index)
  local index = offset

  -- Implicit Book Entry Index
  if book_entry_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.book_entry_index, book_entry_index)
    tree.set_generated(iteration)
  end

  -- Aggregate Quantity: Uint64
  index, aggregate_quantity = hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_quantity.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexderivatives_combinedretrans_omd_v1_49.price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Uint32
  index, number_of_orders = hkex_hkexderivatives_combinedretrans_omd_v1_49.number_of_orders.dissect(buffer, index, packet, parent)

  -- Side: Uint8
  index, side = hkex_hkexderivatives_combinedretrans_omd_v1_49.side.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_1.size
  end

  -- Price Level: Uint8
  index, price_level = hkex_hkexderivatives_combinedretrans_omd_v1_49.price_level.dissect(buffer, index, packet, parent)

  -- Update Action: Uint8
  index, update_action = hkex_hkexderivatives_combinedretrans_omd_v1_49.update_action.dissect(buffer, index, packet, parent)

  -- Filler 4: 4 Byte
  if show.padding then
    index, filler_4 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_4.size
  end

  return index
end

-- Dissect: Book Entry
hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.dissect = function(buffer, offset, packet, parent, book_entry_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.book_entry, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.fields(buffer, offset, packet, parent, book_entry_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.fields(buffer, offset, packet, parent, book_entry_index)
  end
end

-----------------------------------------------------------------------
-- Aggregate Order Book Update Message: The aggregate order book is sent whenever there is a
-- orderbook change

hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message = {}

-- Calculate size of: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size

  index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.size

  -- Calculate field size from count
  local book_entry_count = buffer(offset + index - 1, 1):uint()
  index = index + book_entry_count * 24

  return index
end

-- Display: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orderbook Id: Uint32 (record lookup)
  index, orderbook_id, orderbook_id_record = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_id.lookup(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexderivatives_combinedretrans_omd_v1_49.filler_3.size
  end

  -- No Entries: Uint8
  index, no_entries = hkex_hkexderivatives_combinedretrans_omd_v1_49.no_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Book Entry
  for book_entry_index = 1, no_entries do
    index, book_entry = hkex_hkexderivatives_combinedretrans_omd_v1_49.book_entry.dissect(buffer, index, packet, parent, book_entry_index)
  end

  return index
end

-- Dissect: Aggregate Order Book Update Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.aggregate_order_book_update_message, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

hkex_hkexderivatives_combinedretrans_omd_v1_49.payload = {}

-- Dispatch: Payload
hkex_hkexderivatives_combinedretrans_omd_v1_49.payload.dispatch = {
  [353] = hkex_hkexderivatives_combinedretrans_omd_v1_49.aggregate_order_book_update_message.dissect,
  [364] = hkex_hkexderivatives_combinedretrans_omd_v1_49.calculated_opening_price_message.dissect,
  [100] = hkex_hkexderivatives_combinedretrans_omd_v1_49.sequence_reset.dissect,
  [105] = hkex_hkexderivatives_combinedretrans_omd_v1_49.disaster_recovery_signal_message.dissect,
  [367] = hkex_hkexderivatives_combinedretrans_omd_v1_49.implied_volatility_message.dissect,
  [323] = hkex_hkexderivatives_combinedretrans_omd_v1_49.market_alert_message.dissect,
  [366] = hkex_hkexderivatives_combinedretrans_omd_v1_49.open_interest_message.dissect,
  [330] = hkex_hkexderivatives_combinedretrans_omd_v1_49.add_order_message.dissect,
  [331] = hkex_hkexderivatives_combinedretrans_omd_v1_49.modify_order_message.dissect,
  [332] = hkex_hkexderivatives_combinedretrans_omd_v1_49.delete_order_message.dissect,
  [335] = hkex_hkexderivatives_combinedretrans_omd_v1_49.orderbook_clear_message.dissect,
  [336] = hkex_hkexderivatives_combinedretrans_omd_v1_49.quote_request.dissect,
  [301] = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_definition_message.dissect,
  [302] = hkex_hkexderivatives_combinedretrans_omd_v1_49.class_definition_message.dissect,
  [303] = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_base_message.dissect,
  [304] = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_definition_extended_message.dissect,
  [305] = hkex_hkexderivatives_combinedretrans_omd_v1_49.combination_definition_message.dissect,
  [203] = hkex_hkexderivatives_combinedretrans_omd_v1_49.refresh_complete.dissect,
  [101] = hkex_hkexderivatives_combinedretrans_omd_v1_49.logon.dissect,
  [102] = hkex_hkexderivatives_combinedretrans_omd_v1_49.logon_response.dissect,
  [201] = hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_request.dissect,
  [202] = hkex_hkexderivatives_combinedretrans_omd_v1_49.retransmission_response.dissect,
  [363] = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_statistics_message.dissect,
  [320] = hkex_hkexderivatives_combinedretrans_omd_v1_49.market_status_message.dissect,
  [321] = hkex_hkexderivatives_combinedretrans_omd_v1_49.series_status_message.dissect,
  [322] = hkex_hkexderivatives_combinedretrans_omd_v1_49.commodity_status_message.dissect,
  [350] = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_message.dissect,
  [356] = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_amendment_message.dissect,
  [360] = hkex_hkexderivatives_combinedretrans_omd_v1_49.trade_statistics_message.dissect,
}

-- Dissect: Payload
hkex_hkexderivatives_combinedretrans_omd_v1_49.payload.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = hkex_hkexderivatives_combinedretrans_omd_v1_49.payload.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Msg Header: Omd message header

hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header = {}

-- Size: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.size

-- Display: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Size: 2 Byte Unsigned Fixed Width Integer
  index, msg_size = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_size.dissect(buffer, index, packet, parent)

  -- Msg Type: 2 Byte Unsigned Fixed Width Integer Enum with 29 values
  index, msg_type = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Msg Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.msg_header, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

hkex_hkexderivatives_combinedretrans_omd_v1_49.message = {}

-- Display: Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Msg Header: Struct of 2 fields
  index, msg_header = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 29 branches
  index = hkex_hkexderivatives_combinedretrans_omd_v1_49.payload.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Message
hkex_hkexderivatives_combinedretrans_omd_v1_49.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(hkex_hkexderivatives_combinedretrans_omd_v1_49.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(hkex_hkexderivatives_combinedretrans_omd_v1_49.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Message Buffer: The packet's message area: the messages it counts, or one ZliB block holding them

hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer = {}

-- Size of Message Buffer: not written, it needs Msg Count passed down from Packet

-- Display: Message Buffer
hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Buffer
hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer.fields = function(buffer, offset, packet, parent, msg_count)
  local index = offset

  -- Repeating: Message
  for message_index = 1, msg_count do

    -- Dependency element: Msg Size
    local msg_size = buffer(index, 2):le_uint()

    -- Runtime Size Of: Message
    index, message = hkex_hkexderivatives_combinedretrans_omd_v1_49.message.dissect(buffer, index, packet, parent, msg_size, message_index)
  end

  return index
end

-- Dissect: Message Buffer
hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer.dissect = function(buffer, offset, packet, parent, msg_count)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.message_buffer, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer.fields(buffer, offset, packet, parent, msg_count)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer.fields(buffer, offset, packet, parent, msg_count)
  end
end

-----------------------------------------------------------------------
-- Packet Header: Omd packet header (byte-identical to the Udp form; SeqNum and SendTime set to 0 on
-- Tcp per §3.5)

hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header = {}

-- Size: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.size =
  hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.size + 
  hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time.size

-- Display: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = hkex_hkexderivatives_combinedretrans_omd_v1_49.pkt_size.dissect(buffer, index, packet, parent)

  -- Msg Count: 1 Byte Unsigned Fixed Width Integer
  index, msg_count = hkex_hkexderivatives_combinedretrans_omd_v1_49.msg_count.dissect(buffer, index, packet, parent)

  -- Compression Mode: 1 Byte Unsigned Fixed Width Integer Enum with 2 values
  index, compression_mode = hkex_hkexderivatives_combinedretrans_omd_v1_49.compression_mode.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = hkex_hkexderivatives_combinedretrans_omd_v1_49.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Unsigned Fixed Width Integer
  index, send_time = hkex_hkexderivatives_combinedretrans_omd_v1_49.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.fields.packet_header, buffer(offset, 0))
    local index = hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Omd Tcp Packet

hkex_hkexderivatives_combinedretrans_omd_v1_49.packet = {}

-- Verify required size of Tcp packet
hkex_hkexderivatives_combinedretrans_omd_v1_49.packet.requiredsize = function(buffer)
  return buffer:len() >= hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.size
end

-- Dissect Packet
hkex_hkexderivatives_combinedretrans_omd_v1_49.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.dissect(buffer, index, packet, parent)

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
  index, message_buffer = hkex_hkexderivatives_combinedretrans_omd_v1_49.message_buffer.dissect(buffer, index, packet, parent, msg_count)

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
function omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.init()
  hkex_hkexderivatives_combinedretrans_omd_v1_49.captured.series_definition_base_message = {}
end

-- Dissector for Hkex HkexDerivatives CombinedRetrans Omd 1.49
function omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < hkex_hkexderivatives_combinedretrans_omd_v1_49.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 16 then
      parent:add_proto_expert_info(omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.experts.pkt_size_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_hkex_hkexderivatives_combinedretrans_omd_v1_49, buffer(index, size), omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.description, "("..size.." Bytes)")
    hkex_hkexderivatives_combinedretrans_omd_v1_49.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
hkex_hkexderivatives_combinedretrans_omd_v1_49.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local msg_type = buffer(18, 2):le_uint()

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

  -- Implied Volatility Message
  if msg_type == 367 then
    return true
  end

  -- Market Alert Message
  if msg_type == 323 then
    return true
  end

  -- Open Interest Message
  if msg_type == 366 then
    return true
  end

  -- Add Order Message
  if msg_type == 330 then
    return true
  end

  -- Modify Order Message
  if msg_type == 331 then
    return true
  end

  -- Delete Order Message
  if msg_type == 332 then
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

  -- Commodity Definition Message
  if msg_type == 301 then
    return true
  end

  -- Class Definition Message
  if msg_type == 302 then
    return true
  end

  -- Series Definition Base Message
  if msg_type == 303 then
    return true
  end

  -- Series Definition Extended Message
  if msg_type == 304 then
    return true
  end

  -- Combination Definition Message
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

  -- Series Statistics Message
  if msg_type == 363 then
    return true
  end

  -- Market Status Message
  if msg_type == 320 then
    return true
  end

  -- Series Status Message
  if msg_type == 321 then
    return true
  end

  -- Commodity Status Message
  if msg_type == 322 then
    return true
  end

  -- Trade Message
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

-- Dissector Heuristic for Hkex HkexDerivatives CombinedRetrans Omd 1.49 (Tcp)
local function omi_hkex_hkexderivatives_combinedretrans_omd_v1_49_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not hkex_hkexderivatives_combinedretrans_omd_v1_49.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not hkex_hkexderivatives_combinedretrans_omd_v1_49.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_hkex_hkexderivatives_combinedretrans_omd_v1_49
  omi_hkex_hkexderivatives_combinedretrans_omd_v1_49.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Hkex HkexDerivatives CombinedRetrans Omd 1.49
omi_hkex_hkexderivatives_combinedretrans_omd_v1_49:register_heuristic("tcp", omi_hkex_hkexderivatives_combinedretrans_omd_v1_49_tcp_heuristic)

-- Register Hkex HkexDerivatives CombinedRetrans Omd 1.49 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_hkex_hkexderivatives_combinedretrans_omd_v1_49)
