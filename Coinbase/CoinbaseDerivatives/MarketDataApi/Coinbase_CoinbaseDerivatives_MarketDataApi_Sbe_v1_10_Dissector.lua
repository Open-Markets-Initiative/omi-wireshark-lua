-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Protocol
local omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10 = Proto("Omi.Coinbase.CoinbaseDerivatives.MarketDataApi.Sbe.v1.10", "Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10")

-- Protocol table
local coinbase_coinbasederivatives_marketdataapi_sbe_v1_10 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Fields
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.active_instrument_count = ProtoField.new("Active Instrument Count", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.activeinstrumentcount", ftypes.INT32, nil, nil, nil, "activeInstrumentCount")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.aggressor_order_id = ProtoField.new("Aggressor Order Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.aggressororderid", ftypes.INT64, nil, nil, nil, "aggressorOrderId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.aggressor_receive_time_utc = ProtoField.new("Aggressor Receive Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.aggressorreceivetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "aggressorReceiveTime")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.aggressor_receive_time = ProtoField.new("Aggressor Receive Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.aggressorreceivetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "aggressorReceiveTime")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.beginseqnum", ftypes.INT64, nil, nil, nil, "beginSeqNum")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_ask_implied_price = ProtoField.new("Best Ask Implied Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.bestaskimpliedprice", ftypes.DOUBLE, nil, nil, nil, "bestAskImpliedPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_ask_implied_qty = ProtoField.new("Best Ask Implied Qty", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.bestaskimpliedqty", ftypes.INT32, nil, nil, nil, "bestAskImpliedQty")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_bid_implied_price = ProtoField.new("Best Bid Implied Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.bestbidimpliedprice", ftypes.DOUBLE, nil, nil, nil, "bestBidImpliedPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_bid_implied_qty = ProtoField.new("Best Bid Implied Qty", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.bestbidimpliedqty", ftypes.INT32, nil, nil, nil, "bestBidImpliedQty")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_price = ProtoField.new("Best Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.bestprice", ftypes.DOUBLE, nil, nil, nil, "bestPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_qty = ProtoField.new("Best Qty", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.bestqty", ftypes.INT32, nil, nil, nil, "bestQty")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.block_length = ProtoField.new("Block Length", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.blocklength", ftypes.UINT16, nil, nil, nil, "Length of message body excluding this header and any repeating groups or variable-length fields")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.buy_order_id = ProtoField.new("Buy Order Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.buyorderid", ftypes.INT64, nil, nil, nil, "buyOrderId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.cfi_code = ProtoField.new("Cfi Code", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.cficode", ftypes.STRING, nil, nil, nil, "cfiCode")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.channel_id = ProtoField.new("Channel Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.channelid", ftypes.UINT16, nil, nil, nil, "Channel identifier for product/instrument set")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.close_price = ProtoField.new("Close Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.closeprice", ftypes.DOUBLE, nil, nil, nil, "closePrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.contract_size = ProtoField.new("Contract Size", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.contractsize", ftypes.DOUBLE, nil, nil, nil, "contractSize")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.correlation_id = ProtoField.new("Correlation Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.correlationid", ftypes.INT64, nil, nil, nil, "correlationId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.currency = ProtoField.new("Currency", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.currency", ftypes.STRING, nil, nil, nil, "Currency used for price")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.day_of_month = ProtoField.new("Day Of Month", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.dayofmonth", ftypes.INT16, nil, nil, nil, "dayOfMonth")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.day_open_price = ProtoField.new("Day Open Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.dayopenprice", ftypes.DOUBLE, nil, nil, nil, "dayOpenPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.deepest_price = ProtoField.new("Deepest Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.deepestprice", ftypes.DOUBLE, nil, nil, nil, "deepestPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.definition_flags = ProtoField.new("Definition Flags", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.definitionflags", ftypes.STRING, nil, nil, nil, "InstrumentDefinitionFlags bit set")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.description = ProtoField.new("Description", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.description", ftypes.STRING, nil, nil, nil, "Instrument name")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.details = ProtoField.new("Details", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.details", ftypes.STRING, nil, nil, nil, "Retransmit reject reason in text")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.fair_value = ProtoField.new("Fair Value", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.fairvalue", ftypes.DOUBLE, nil, nil, nil, "fairValue")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.fair_value_limit = ProtoField.new("Fair Value Limit", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.fairvaluelimit", ftypes.INT32, nil, nil, nil, "fairValueLimit")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.fair_value_optional = ProtoField.new("Fair Value Optional", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.fairvalueoptional", ftypes.DOUBLE, nil, nil, nil, "fairValue")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_funding_rate = ProtoField.new("Final Funding Rate", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.finalfundingrate", ftypes.DOUBLE, nil, nil, nil, "finalFundingRate")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_funding_rate_timestamp_utc = ProtoField.new("Final Funding Rate Timestamp", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.finalfundingratetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "finalFundingRateTimestamp")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_funding_rate_timestamp = ProtoField.new("Final Funding Rate Timestamp", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.finalfundingratetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "finalFundingRateTimestamp")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_futures_mark_price = ProtoField.new("Final Futures Mark Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.finalfuturesmarkprice", ftypes.DOUBLE, nil, nil, nil, "finalFuturesMarkPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.first_trading_session_date = ProtoField.new("First Trading Session Date", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.firsttradingsessiondate", ftypes.UINT16, nil, nil, nil, "firstTradingSessionDate")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.flags = ProtoField.new("Flags", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.flags", ftypes.STRING, nil, nil, nil, "FundingRateFlags bit set")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.frame_length = ProtoField.new("Frame Length", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.framelength", ftypes.UINT16, nil, nil, nil, "Total message size in bytes including this header")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_interval_minutes = ProtoField.new("Funding Interval Minutes", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.fundingintervalminutes", ftypes.INT32, nil, nil, nil, "fundingIntervalMinutes")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_rate = ProtoField.new("Funding Rate", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.fundingrate", ftypes.DOUBLE, nil, nil, nil, "fundingRate")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_rate_applicable = ProtoField.new("Funding Rate Applicable", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.fundingrateapplicable", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "fundingRateApplicable")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.futures_mark_price = ProtoField.new("Futures Mark Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.futuresmarkprice", ftypes.DOUBLE, nil, nil, nil, "futuresMarkPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.futures_mark_price_optional = ProtoField.new("Futures Mark Price Optional", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.futuresmarkpriceoptional", ftypes.DOUBLE, nil, nil, nil, "futuresMarkPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.halt_reason = ProtoField.new("Halt Reason", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.haltreason", ftypes.UINT8, nil, nil, nil, "haltReason")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.high_price = ProtoField.new("High Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.highprice", ftypes.DOUBLE, nil, nil, nil, "highPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.incremental_update = ProtoField.new("Incremental Update", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.incrementalupdate", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Incremental update packet indicator (Bit 0)")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.indicative_open_price = ProtoField.new("Indicative Open Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.indicativeopenprice", ftypes.DOUBLE, nil, nil, nil, "indicativeOpenPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instr_header = ProtoField.new("Instr Header", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.instrheader", ftypes.STRING, nil, nil, nil, "Instrument Header")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instr_seq_num = ProtoField.new("Instr Seq Num", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.instrseqnum", ftypes.UINT32, nil, nil, nil, "instrSeqNum")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instrument_flags = ProtoField.new("Instrument Flags", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.instrumentflags", ftypes.UINT8, nil, nil, nil, "Bitset marking where the transaction begins and ends: 0x01 start of transaction, 0x02 end of transaction, 0x04 clear book")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instrument_id = ProtoField.new("Instrument Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.instrumentid", ftypes.INT32, nil, nil, nil, "instrumentId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instrument_side = ProtoField.new("Instrument Side", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.instrumentside", ftypes.INT8, nil, nil, nil, "1 buy, -1 sell, 0 opening fill, and -128 where side does not apply to the message")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_announced = ProtoField.new("Is Announced", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.isannounced", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "isAnnounced")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_call = ProtoField.new("Is Call", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.iscall", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "isCall")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_final = ProtoField.new("Is Final", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.isfinal", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "isFinal")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_prior_settlement_theoretical = ProtoField.new("Is Prior Settlement Theoretical", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.ispriorsettlementtheoretical", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "isPriorSettlementTheoretical")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_strike_delisted = ProtoField.new("Is Strike Delisted", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.isstrikedelisted", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "isStrikeDelisted")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.large_tick = ProtoField.new("Large Tick", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.largetick", ftypes.DOUBLE, nil, nil, nil, "largeTick")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.large_tick_threshold = ProtoField.new("Large Tick Threshold", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.largetickthreshold", ftypes.DOUBLE, nil, nil, nil, "largeTickThreshold")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_instr_seq_num = ProtoField.new("Last Instr Seq Num", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.lastinstrseqnum", ftypes.UINT32, nil, nil, nil, "lastInstrSeqNum")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_price = ProtoField.new("Last Trade Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.lasttradeprice", ftypes.DOUBLE, nil, nil, nil, "lastTradePrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_qty = ProtoField.new("Last Trade Qty", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.lasttradeqty", ftypes.INT32, nil, nil, nil, "lastTradeQty")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_time_utc = ProtoField.new("Last Trade Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.lasttradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "lastTradeTime")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_time = ProtoField.new("Last Trade Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.lasttradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "lastTradeTime")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trading_session_date = ProtoField.new("Last Trading Session Date", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.lasttradingsessiondate", ftypes.UINT16, nil, nil, nil, "lastTradingSessionDate")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.leg_1_instrument_id = ProtoField.new("Leg 1 Instrument Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.leg1instrumentid", ftypes.INT32, nil, nil, nil, "leg1InstrumentId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.leg_2_instrument_id = ProtoField.new("Leg 2 Instrument Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.leg2instrumentid", ftypes.INT32, nil, nil, nil, "leg2InstrumentId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.limit_down_price = ProtoField.new("Limit Down Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.limitdownprice", ftypes.DOUBLE, nil, nil, nil, "limitDownPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.limit_up_price = ProtoField.new("Limit Up Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.limitupprice", ftypes.DOUBLE, nil, nil, nil, "limitUpPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.logical_expiry = ProtoField.new("Logical Expiry", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.logicalexpiry", ftypes.STRING, nil, nil, nil, "OutrightInstrumentDefinitionMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.low_price = ProtoField.new("Low Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.lowprice", ftypes.DOUBLE, nil, nil, nil, "lowPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.match_id = ProtoField.new("Match Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.matchid", ftypes.INT64, nil, nil, nil, "matchId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.message_count = ProtoField.new("Message Count", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.messagecount", ftypes.UINT8, nil, nil, nil, "messageCount")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.month = ProtoField.new("Month", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.month", ftypes.INT16)
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.new_leg_1_price = ProtoField.new("New Leg 1 Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.newleg1price", ftypes.DOUBLE, nil, nil, nil, "newLeg1Price")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.new_leg_2_price = ProtoField.new("New Leg 2 Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.newleg2price", ftypes.DOUBLE, nil, nil, nil, "newLeg2Price")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.new_price = ProtoField.new("New Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.newprice", ftypes.DOUBLE, nil, nil, nil, "newPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_ask_implied_price = ProtoField.new("Next Ask Implied Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.nextaskimpliedprice", ftypes.DOUBLE, nil, nil, nil, "nextAskImpliedPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_ask_implied_qty = ProtoField.new("Next Ask Implied Qty", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.nextaskimpliedqty", ftypes.INT32, nil, nil, nil, "nextAskImpliedQty")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_bid_implied_price = ProtoField.new("Next Bid Implied Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.nextbidimpliedprice", ftypes.DOUBLE, nil, nil, nil, "nextBidImpliedPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_bid_implied_qty = ProtoField.new("Next Bid Implied Qty", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.nextbidimpliedqty", ftypes.INT32, nil, nil, nil, "nextBidImpliedQty")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_price = ProtoField.new("Next Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.nextprice", ftypes.DOUBLE, nil, nil, nil, "nextPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_qty = ProtoField.new("Next Qty", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.nextqty", ftypes.INT32, nil, nil, nil, "nextQty")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_contract_size = ProtoField.new("Old Contract Size", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.oldcontractsize", ftypes.INT32, nil, nil, nil, "oldContractSize")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_leg_1_price = ProtoField.new("Old Leg 1 Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.oldleg1price", ftypes.DOUBLE, nil, nil, nil, "oldLeg1Price")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_leg_2_price = ProtoField.new("Old Leg 2 Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.oldleg2price", ftypes.DOUBLE, nil, nil, nil, "oldLeg2Price")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_price = ProtoField.new("Old Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.oldprice", ftypes.DOUBLE, nil, nil, nil, "oldPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.open_interest = ProtoField.new("Open Interest", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.openinterest", ftypes.INT32, nil, nil, nil, "openInterest")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.option_expiry_type = ProtoField.new("Option Expiry Type", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.optionexpirytype", ftypes.INT8, nil, nil, nil, "optionExpiryType")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_count = ProtoField.new("Order Count", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.ordercount", ftypes.INT32, nil, nil, nil, "orderCount")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_id = ProtoField.new("Order Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.orderid", ftypes.INT64, nil, nil, nil, "orderId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.packet_flags = ProtoField.new("Packet Flags", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.packetflags", ftypes.STRING, nil, nil, nil, "Uint8 bit set carrying the packet type (INCREMENTAL_UPDATE / SNAPSHOT / RETRANSMIT)")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.packet_header = ProtoField.new("Packet Header", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.packetheader", ftypes.STRING, nil, nil, nil, "Coinbase Udp Common Header")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.padding = ProtoField.new("Padding", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.padding", ftypes.BYTES, nil, nil, nil, "Udp sbe alignment padding")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.predicted_funding_rate = ProtoField.new("Predicted Funding Rate", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.predictedfundingrate", ftypes.DOUBLE, nil, nil, nil, "predictedFundingRate")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.price = ProtoField.new("Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.price", ftypes.DOUBLE, nil, nil, nil, "Price encoded with 9 decimal places")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.prior_settlement_price = ProtoField.new("Prior Settlement Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.priorsettlementprice", ftypes.DOUBLE, nil, nil, nil, "priorSettlementPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.prior_settlement_price_optional = ProtoField.new("Prior Settlement Price Optional", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.priorsettlementpriceoptional", ftypes.DOUBLE, nil, nil, nil, "priorSettlementPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.product_code = ProtoField.new("Product Code", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.productcode", ftypes.STRING, nil, nil, nil, "productCode")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.product_group = ProtoField.new("Product Group", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.productgroup", ftypes.INT8, nil, nil, nil, "productGroup")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.product_id = ProtoField.new("Product Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.productid", ftypes.INT32, nil, nil, nil, "productId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.quantity = ProtoField.new("Quantity", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.quantity", ftypes.INT32, nil, nil, nil, "Quantity encoded with 0 decimal places")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reason = ProtoField.new("Reason", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.reason", ftypes.INT8, nil, nil, nil, "Why the retransmit was rejected: 1 sequence too low, 2 sequence too high, 3 rate limit exceeded, 4 other error")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved = ProtoField.new("Reserved", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.reserved", ftypes.INT16, nil, nil, nil, "Two bytes of padding, reserved for future use")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved_2_to_8 = ProtoField.new("Reserved 2 To 8", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.reserved2to8", ftypes.UINT8, nil, base.DEC, 0xFE, "7 reserved bits")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved_6_to_16 = ProtoField.new("Reserved 6 To 16", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.reserved6to16", ftypes.UINT16, nil, base.DEC, 0xFFE0, "11 reserved bits")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved_bits = ProtoField.new("Reserved Bits", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.reservedbits", ftypes.UINT8, nil, base.DEC, 0xF8, "Bits reserved for future use")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retransmit = ProtoField.new("Retransmit", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.retransmit", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Retransmit packet indicator (Bit 2)")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retry_delay_nanos = ProtoField.new("Retry Delay Nanos", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.retrydelaynanos", ftypes.INT64, nil, nil, nil, "retryDelayNanos")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.schema_id = ProtoField.new("Schema Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sell_order_id = ProtoField.new("Sell Order Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.sellorderid", ftypes.INT64, nil, nil, nil, "sellOrderId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sending_time_utc = ProtoField.new("Sending Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Nanoseconds since Unix epoch")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sending_time = ProtoField.new("Sending Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Nanoseconds since Unix epoch")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.seq_num = ProtoField.new("Seq Num", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.seqnum", ftypes.INT64, nil, nil, nil, "Sequence number of first message in packet")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.settlement_price = ProtoField.new("Settlement Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.settlementprice", ftypes.DOUBLE, nil, nil, nil, "settlementPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.small_tick = ProtoField.new("Small Tick", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.smalltick", ftypes.DOUBLE, nil, nil, nil, "smallTick")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.snapshot = ProtoField.new("Snapshot", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.snapshot", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Snapshot packet indicator (Bit 1)")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.snapshot_instrument_id = ProtoField.new("Snapshot Instrument Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.snapshotinstrumentid", ftypes.INT32, nil, nil, nil, "Instrument id of messages in snapshot packet (not used for incrementals)")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.snapshot_seq_num = ProtoField.new("Snapshot Seq Num", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.snapshotseqnum", ftypes.UINT16, nil, nil, nil, "snapshotSeqNum")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spot_mark_price = ProtoField.new("Spot Mark Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.spotmarkprice", ftypes.DOUBLE, nil, nil, nil, "spotMarkPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spot_mark_price_optional = ProtoField.new("Spot Mark Price Optional", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.spotmarkpriceoptional", ftypes.DOUBLE, nil, nil, nil, "spotMarkPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spread_buy_convention = ProtoField.new("Spread Buy Convention", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.spreadbuyconvention", ftypes.INT8, nil, nil, nil, "spreadBuyConvention")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.stat_type = ProtoField.new("Stat Type", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.stattype", ftypes.STRING, nil, nil, nil, "statType")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.strike_price = ProtoField.new("Strike Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.strikeprice", ftypes.DOUBLE, nil, nil, nil, "strikePrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.symbol = ProtoField.new("Symbol", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.symbol", ftypes.STRING, nil, nil, nil, "Instrument name or symbol")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.template_id = ProtoField.new("Template Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.tick_size = ProtoField.new("Tick Size", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.ticksize", ftypes.DOUBLE, nil, nil, nil, "tickSize")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_volume = ProtoField.new("Trade Volume", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradevolume", ftypes.INT32, nil, nil, nil, "tradeVolume")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trading_session_date = ProtoField.new("Trading Session Date", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradingsessiondate", ftypes.UINT16, nil, nil, nil, "tradingSessionDate")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trading_status = ProtoField.new("Trading Status", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradingstatus", ftypes.INT8, nil, nil, nil, "tradingStatus")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.transact_time_utc = ProtoField.new("Transact Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "transactTime")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.transact_time = ProtoField.new("Transact Time", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "transactTime")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.underlying_instrument_id = ProtoField.new("Underlying Instrument Id", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.underlyinginstrumentid", ftypes.INT32, nil, nil, nil, "underlyingInstrumentId")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.version = ProtoField.new("Version", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.version", ftypes.UINT16, nil, nil, nil, "Schema version")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.vwap_price = ProtoField.new("Vwap Price", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.vwapprice", ftypes.DOUBLE, nil, nil, nil, "vwapPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.vwap_price_optional = ProtoField.new("Vwap Price Optional", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.vwappriceoptional", ftypes.DOUBLE, nil, nil, nil, "vwapPrice")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.week_of_month = ProtoField.new("Week Of Month", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.weekofmonth", ftypes.INT16, nil, nil, nil, "weekOfMonth")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.year = ProtoField.new("Year", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.year", ftypes.INT16)

-- Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Framing
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.message_header = ProtoField.new("Message Header", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.messageheader", ftypes.STRING, nil, nil, nil, "Coinbase Sbe Market Data message header — frame length plus standard SBE header")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.packet = ProtoField.new("Packet", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.packet", ftypes.STRING, nil, nil, nil, "Coinbase Udp Packet")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sbe_message = ProtoField.new("Sbe Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.sbemessage", ftypes.STRING)

-- Coinbase CoinbaseDerivatives MarketDataApi 1.10 Application Messages
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.end_of_cycle_message = ProtoField.new("End Of Cycle Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.endofcyclemessage", ftypes.STRING, nil, nil, nil, "EndOfCycleMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.end_of_snapshot_message = ProtoField.new("End Of Snapshot Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.endofsnapshotmessage", ftypes.STRING, nil, nil, nil, "EndOfSnapshotMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_rate_message = ProtoField.new("Funding Rate Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.fundingratemessage", ftypes.STRING, nil, nil, nil, "FundingRateMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.implied_order_update_message = ProtoField.new("Implied Order Update Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.impliedorderupdatemessage", ftypes.STRING, nil, nil, nil, "ImpliedOrderUpdateMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.market_stat_message = ProtoField.new("Market Stat Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.marketstatmessage", ftypes.STRING, nil, nil, nil, "MarketStatMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.open_interest_message = ProtoField.new("Open Interest Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.openinterestmessage", ftypes.STRING, nil, nil, nil, "OpenInterestMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.option_instrument_definition_message = ProtoField.new("Option Instrument Definition Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.optioninstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "OptionInstrumentDefinitionMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_delete_message = ProtoField.new("Order Delete Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.orderdeletemessage", ftypes.STRING, nil, nil, nil, "OrderDeleteMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_put_message = ProtoField.new("Order Put Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.orderputmessage", ftypes.STRING, nil, nil, nil, "OrderPutMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_snapshot_message = ProtoField.new("Order Snapshot Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.ordersnapshotmessage", ftypes.STRING, nil, nil, nil, "OrderSnapshotMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.outright_instrument_definition_message = ProtoField.new("Outright Instrument Definition Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.outrightinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "OutrightInstrumentDefinitionMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retransmit_reject_message = ProtoField.new("Retransmit Reject Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.retransmitrejectmessage", ftypes.STRING, nil, nil, nil, "RetransmitRejectMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retransmit_request_message = ProtoField.new("Retransmit Request Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.retransmitrequestmessage", ftypes.STRING, nil, nil, nil, "RetransmitRequestMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spread_instrument_definition_message = ProtoField.new("Spread Instrument Definition Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.spreadinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "SpreadInstrumentDefinitionMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spread_trade_amend_message = ProtoField.new("Spread Trade Amend Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.spreadtradeamendmessage", ftypes.STRING, nil, nil, nil, "SpreadTradeAmendMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.start_of_option_instrument_snapshot_message = ProtoField.new("Start Of Option Instrument Snapshot Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.startofoptioninstrumentsnapshotmessage", ftypes.STRING, nil, nil, nil, "StartOfOptionInstrumentSnapshotMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.start_of_outright_instrument_snapshot_message = ProtoField.new("Start Of Outright Instrument Snapshot Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.startofoutrightinstrumentsnapshotmessage", ftypes.STRING, nil, nil, nil, "StartOfOutrightInstrumentSnapshotMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.start_of_spread_instrument_snapshot_message = ProtoField.new("Start Of Spread Instrument Snapshot Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.startofspreadinstrumentsnapshotmessage", ftypes.STRING, nil, nil, nil, "StartOfSpreadInstrumentSnapshotMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_amend_message = ProtoField.new("Trade Amend Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradeamendmessage", ftypes.STRING, nil, nil, nil, "TradeAmendMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_bust_message = ProtoField.new("Trade Bust Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradebustmessage", ftypes.STRING, nil, nil, nil, "TradeBustMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_message = ProtoField.new("Trade Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.trademessage", ftypes.STRING, nil, nil, nil, "TradeMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_session_volume_message = ProtoField.new("Trade Session Volume Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradesessionvolumemessage", ftypes.STRING, nil, nil, nil, "TradeSessionVolumeMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_summary_message = ProtoField.new("Trade Summary Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradesummarymessage", ftypes.STRING, nil, nil, nil, "TradeSummaryMessage")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trading_status_update_message = ProtoField.new("Trading Status Update Message", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.tradingstatusupdatemessage", ftypes.STRING, nil, nil, nil, "TradingStatusUpdateMessage")

-- Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Generated Fields
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sbe_message_index = ProtoField.new("Sbe Message Index", "coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.sbemessageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.experts.undecoded = ProtoExpert.new("coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.experts.trailing_bytes = ProtoExpert.new("coinbase.coinbasederivatives.marketdataapi.sbe.v1.10.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.indexes = true

-- Register Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Show Options
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_application_messages then
    show.application_messages = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_application_messages
  end
  if show.headers ~= omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_headers then
    show.headers = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_headers
  end
  if show.structs ~= omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_structs then
    show.structs = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_structs
  end
  if show.indexes ~= omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_indexes then
    show.indexes = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.show_indexes
  end
  if coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format ~= omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.timestamp_format then
    coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prefs.timestamp_format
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
-- Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Active Instrument Count

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count = {}

-- Size: Active Instrument Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.size = 4

-- Parse: Active Instrument Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.parse = TvbRange.le_int

-- Display: Active Instrument Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.display = function(value)
  return "Active Instrument Count: "..value
end

-- Dissect: Active Instrument Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.active_instrument_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Order Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id = {}

-- Size: Aggressor Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.size = 8

-- Parse: Aggressor Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.parse = TvbRange.le_int64

-- Display: Aggressor Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.display = function(value)
  return "Aggressor Order Id: "..value
end

-- Dissect: Aggressor Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.aggressor_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Receive Time

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time = {}

-- Size: Aggressor Receive Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time.size = 8

-- Parse: Aggressor Receive Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time.parse = TvbRange.le_int64

-- Dissect: Aggressor Receive Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.aggressor_receive_time
  if coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.aggressor_receive_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Begin Seq Num

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num = {}

-- Size: Begin Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.size = 8

-- Parse: Begin Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.parse = TvbRange.le_int64

-- Display: Begin Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Implied Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price = {}

-- Size: Best Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.size = 8

-- Parse: Best Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.parse = TvbRange.le_int64

-- Display: Best Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Best Ask Implied Price: No Value"
  end

  return "Best Ask Implied Price: "..value
end

-- Translate: Best Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Best Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_ask_implied_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Implied Qty

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty = {}

-- Size: Best Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.size = 4

-- Parse: Best Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.parse = TvbRange.le_int

-- Display: Best Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Best Ask Implied Qty: No Value"
  end

  return "Best Ask Implied Qty: "..value
end

-- Dissect: Best Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_ask_implied_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Implied Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price = {}

-- Size: Best Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.size = 8

-- Parse: Best Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.parse = TvbRange.le_int64

-- Display: Best Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Best Bid Implied Price: No Value"
  end

  return "Best Bid Implied Price: "..value
end

-- Translate: Best Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Best Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_bid_implied_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Implied Qty

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty = {}

-- Size: Best Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.size = 4

-- Parse: Best Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.parse = TvbRange.le_int

-- Display: Best Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Best Bid Implied Qty: No Value"
  end

  return "Best Bid Implied Qty: "..value
end

-- Dissect: Best Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_bid_implied_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price = {}

-- Size: Best Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.size = 8

-- Parse: Best Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.parse = TvbRange.le_int64

-- Display: Best Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Best Price: No Value"
  end

  return "Best Price: "..value
end

-- Translate: Best Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Best Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Qty

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty = {}

-- Size: Best Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.size = 4

-- Parse: Best Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.parse = TvbRange.le_int

-- Display: Best Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.display = function(value)
  return "Best Qty: "..value
end

-- Dissect: Best Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.best_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Length of message body excluding this header and any repeating groups or
-- variable-length fields

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length = {}

-- Size: Block Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.size = 2

-- Parse: Block Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.parse = TvbRange.le_uint

-- Display: Block Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Order Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id = {}

-- Size: Buy Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.size = 8

-- Parse: Buy Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.parse = TvbRange.le_int64

-- Display: Buy Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Buy Order Id: No Value"
  end

  return "Buy Order Id: "..value
end

-- Dissect: Buy Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.buy_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi Code

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code = {}

-- Size: Cfi Code
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size = 8

-- Display: Cfi Code
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Code: No Value"
  end

  return "Cfi Code: "..value
end

-- Dissect: Cfi Code
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size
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

  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.cfi_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Channel identifier for product/instrument set

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id = {}

-- Size: Channel Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.size = 2

-- Parse: Channel Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Close Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price = {}

-- Size: Close Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.size = 8

-- Parse: Close Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.parse = TvbRange.le_int64

-- Display: Close Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Close Price: No Value"
  end

  return "Close Price: "..value
end

-- Translate: Close Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Close Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size = {}

-- Size: Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.size = 8

-- Parse: Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.parse = TvbRange.le_int64

-- Display: Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Translate: Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correlation Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id = {}

-- Size: Correlation Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.size = 8

-- Parse: Correlation Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.parse = TvbRange.le_int64

-- Display: Correlation Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.display = function(value)
  return "Correlation Id: "..value
end

-- Dissect: Correlation Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.correlation_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency used for price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency = {}

-- Size: Currency
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.size = 8

-- Display: Currency
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.size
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

  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day Of Month

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month = {}

-- Size: Day Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.size = 2

-- Parse: Day Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.parse = TvbRange.le_int

-- Display: Day Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Day Of Month: No Value"
  end

  return "Day Of Month: "..value
end

-- Dissect: Day Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.day_of_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day Open Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price = {}

-- Size: Day Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.size = 8

-- Parse: Day Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.parse = TvbRange.le_int64

-- Display: Day Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Day Open Price: No Value"
  end

  return "Day Open Price: "..value
end

-- Translate: Day Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Day Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.day_open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deepest Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price = {}

-- Size: Deepest Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.size = 8

-- Parse: Deepest Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.parse = TvbRange.le_int64

-- Display: Deepest Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.display = function(value)
  return "Deepest Price: "..value
end

-- Translate: Deepest Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Deepest Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.deepest_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Description: Instrument name

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description = {}

-- Size: Description
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size = 32

-- Display: Description
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Description: No Value"
  end

  return "Description: "..value
end

-- Dissect: Description
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size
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

  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Details: Retransmit reject reason in text

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details = {}

-- Size: Details
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details.size = 40

-- Display: Details
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Details: No Value"
  end

  return "Details: "..value
end

-- Dissect: Details
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details.size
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

  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fair Value

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value = {}

-- Size: Fair Value
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.size = 8

-- Parse: Fair Value
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.parse = TvbRange.le_int64

-- Display: Fair Value
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.display = function(value)
  return "Fair Value: "..value
end

-- Translate: Fair Value
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Fair Value
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.fair_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fair Value Limit

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit = {}

-- Size: Fair Value Limit
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.size = 4

-- Parse: Fair Value Limit
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.parse = TvbRange.le_int

-- Display: Fair Value Limit
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.display = function(value)
  return "Fair Value Limit: "..value
end

-- Dissect: Fair Value Limit
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.fair_value_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fair Value Optional: fairValue

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional = {}

-- Size: Fair Value Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.size = 8

-- Parse: Fair Value Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.parse = TvbRange.le_int64

-- Display: Fair Value Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Fair Value Optional: No Value"
  end

  return "Fair Value Optional: "..value
end

-- Translate: Fair Value Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Fair Value Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.fair_value_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Final Funding Rate

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate = {}

-- Size: Final Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.size = 8

-- Parse: Final Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.parse = TvbRange.le_int64

-- Display: Final Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Final Funding Rate: No Value"
  end

  return "Final Funding Rate: "..value
end

-- Translate: Final Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Final Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_funding_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Final Funding Rate Timestamp

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp = {}

-- Size: Final Funding Rate Timestamp
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.size = 8

-- Parse: Final Funding Rate Timestamp
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.parse = TvbRange.le_int64

-- Dissect: Final Funding Rate Timestamp
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_funding_rate_timestamp
  if coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_funding_rate_timestamp_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Final Funding Rate Timestamp: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Final Futures Mark Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price = {}

-- Size: Final Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.size = 8

-- Parse: Final Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.parse = TvbRange.le_int64

-- Display: Final Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Final Futures Mark Price: No Value"
  end

  return "Final Futures Mark Price: "..value
end

-- Translate: Final Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Final Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.final_futures_mark_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Trading Session Date

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date = {}

-- Size: First Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size = 2

-- Parse: First Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.parse = TvbRange.le_uint

-- Display: First Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.display = function(value)
  return string.format("First Trading Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.first_trading_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Frame Length: Total message size in bytes including this header

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length = {}

-- Size: Frame Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.size = 2

-- Parse: Frame Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.parse = TvbRange.le_uint

-- Display: Frame Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.display = function(value)
  return "Frame Length: "..value
end

-- Dissect: Frame Length
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.frame_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Funding Interval Minutes

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes = {}

-- Size: Funding Interval Minutes
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.size = 4

-- Parse: Funding Interval Minutes
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.parse = TvbRange.le_int

-- Display: Funding Interval Minutes
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.display = function(value)
  return "Funding Interval Minutes: "..value
end

-- Dissect: Funding Interval Minutes
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_interval_minutes, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Funding Rate

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate = {}

-- Size: Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.size = 8

-- Parse: Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.parse = TvbRange.le_int64

-- Display: Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.display = function(value)
  return "Funding Rate: "..value
end

-- Translate: Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Futures Mark Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price = {}

-- Size: Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.size = 8

-- Parse: Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.parse = TvbRange.le_int64

-- Display: Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.display = function(value)
  return "Futures Mark Price: "..value
end

-- Translate: Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Futures Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.futures_mark_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Futures Mark Price Optional: futuresMarkPrice

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional = {}

-- Size: Futures Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.size = 8

-- Parse: Futures Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.parse = TvbRange.le_int64

-- Display: Futures Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Futures Mark Price Optional: No Value"
  end

  return "Futures Mark Price Optional: "..value
end

-- Translate: Futures Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Futures Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.futures_mark_price_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason = {}

-- Size: Halt Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.size = 1

-- Parse: Halt Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.parse = TvbRange.uint

-- Display: Halt Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.display = function(value)
  if value == 1 then
    return "Halt Reason: Scheduled (1)"
  end
  if value == 2 then
    return "Halt Reason: Price Fluctuation Event (2)"
  end
  if value == 3 then
    return "Halt Reason: System Disruption (3)"
  end
  if value == 4 then
    return "Halt Reason: Fast Market Event (4)"
  end
  if value == 255 then
    return "Halt Reason: No Value"
  end

  return "Halt Reason: Unknown("..value..")"
end

-- Dissect: Halt Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price = {}

-- Size: High Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.size = 8

-- Parse: High Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.parse = TvbRange.le_int64

-- Display: High Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "High Price: No Value"
  end

  return "High Price: "..value
end

-- Translate: High Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: High Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Open Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price = {}

-- Size: Indicative Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.size = 8

-- Parse: Indicative Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.parse = TvbRange.le_int64

-- Display: Indicative Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Indicative Open Price: No Value"
  end

  return "Indicative Open Price: "..value
end

-- Translate: Indicative Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Indicative Open Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.indicative_open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instr Seq Num

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num = {}

-- Size: Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.size = 4

-- Parse: Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.parse = TvbRange.le_uint

-- Display: Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.display = function(value)
  return "Instr Seq Num: "..value
end

-- Dissect: Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instr_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Flags: Bitset marking where the transaction begins and ends: 0x01 start of
-- transaction, 0x02 end of transaction, 0x04 clear book

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags = {}

-- Size: Instrument Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.size = 1

-- Parse: Instrument Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.parse = TvbRange.uint

-- Display: Instrument Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.display = function(value)
  return "Instrument Flags: "..value
end

-- Dissect: Instrument Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instrument_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id = {}

-- Size: Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.size = 4

-- Parse: Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.parse = TvbRange.le_int

-- Display: Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Side: 1 buy, -1 sell, 0 opening fill, and -128 where side does not apply to the
-- message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side = {}

-- Size: Instrument Side
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.size = 1

-- Parse: Instrument Side
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.parse = TvbRange.int

-- Display: Instrument Side
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.display = function(value)
  if value == 1 then
    return "Instrument Side: Buy (1)"
  end
  if value == -1 then
    return "Instrument Side: Sell (-1)"
  end
  if value == 0 then
    return "Instrument Side: Opening Fill (0)"
  end
  if value == -128 then
    return "Instrument Side: No Value"
  end

  return "Instrument Side: Unknown("..value..")"
end

-- Dissect: Instrument Side
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instrument_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Large Tick

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick = {}

-- Size: Large Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.size = 8

-- Parse: Large Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.parse = TvbRange.le_int64

-- Display: Large Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.display = function(value)
  return "Large Tick: "..value
end

-- Translate: Large Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Large Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.large_tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Large Tick Threshold

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold = {}

-- Size: Large Tick Threshold
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.size = 8

-- Parse: Large Tick Threshold
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.parse = TvbRange.le_int64

-- Display: Large Tick Threshold
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.display = function(value)
  return "Large Tick Threshold: "..value
end

-- Translate: Large Tick Threshold
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Large Tick Threshold
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.large_tick_threshold, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Instr Seq Num

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num = {}

-- Size: Last Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.size = 4

-- Parse: Last Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.parse = TvbRange.le_uint

-- Display: Last Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.display = function(value)
  return "Last Instr Seq Num: "..value
end

-- Dissect: Last Instr Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_instr_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price = {}

-- Size: Last Trade Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.size = 8

-- Parse: Last Trade Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.parse = TvbRange.le_int64

-- Display: Last Trade Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Trade Price: No Value"
  end

  return "Last Trade Price: "..value
end

-- Translate: Last Trade Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Last Trade Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Qty

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty = {}

-- Size: Last Trade Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.size = 4

-- Parse: Last Trade Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.parse = TvbRange.le_int

-- Display: Last Trade Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Last Trade Qty: No Value"
  end

  return "Last Trade Qty: "..value
end

-- Dissect: Last Trade Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Time

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time = {}

-- Size: Last Trade Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time.size = 8

-- Parse: Last Trade Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time.parse = TvbRange.le_int64

-- Dissect: Last Trade Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_time
  if coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trade_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Last Trade Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Last Trading Session Date

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date = {}

-- Size: Last Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size = 2

-- Parse: Last Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.parse = TvbRange.le_uint

-- Display: Last Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.display = function(value)
  return string.format("Last Trading Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.last_trading_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Instrument Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id = {}

-- Size: Leg 1 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.size = 4

-- Parse: Leg 1 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.parse = TvbRange.le_int

-- Display: Leg 1 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.display = function(value)
  return "Leg 1 Instrument Id: "..value
end

-- Dissect: Leg 1 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.leg_1_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Instrument Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id = {}

-- Size: Leg 2 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.size = 4

-- Parse: Leg 2 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.parse = TvbRange.le_int

-- Display: Leg 2 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.display = function(value)
  return "Leg 2 Instrument Id: "..value
end

-- Dissect: Leg 2 Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.leg_2_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Down Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price = {}

-- Size: Limit Down Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.size = 8

-- Parse: Limit Down Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.parse = TvbRange.le_int64

-- Display: Limit Down Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.display = function(value)
  return "Limit Down Price: "..value
end

-- Translate: Limit Down Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Limit Down Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.limit_down_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Up Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price = {}

-- Size: Limit Up Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.size = 8

-- Parse: Limit Up Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.parse = TvbRange.le_int64

-- Display: Limit Up Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.display = function(value)
  return "Limit Up Price: "..value
end

-- Translate: Limit Up Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Limit Up Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.limit_up_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price = {}

-- Size: Low Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.size = 8

-- Parse: Low Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.parse = TvbRange.le_int64

-- Display: Low Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Low Price: No Value"
  end

  return "Low Price: "..value
end

-- Translate: Low Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Low Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id = {}

-- Size: Match Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.size = 8

-- Parse: Match Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.parse = TvbRange.le_int64

-- Display: Match Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count = {}

-- Size: Message Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.size = 1

-- Parse: Message Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.parse = TvbRange.uint

-- Display: Message Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month = {}

-- Size: Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.size = 2

-- Parse: Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.parse = TvbRange.le_int

-- Display: Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Month: No Value"
  end

  return "Month: "..value
end

-- Dissect: Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Leg 1 Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price = {}

-- Size: New Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.size = 8

-- Parse: New Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.parse = TvbRange.le_int64

-- Display: New Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.display = function(value)
  return "New Leg 1 Price: "..value
end

-- Translate: New Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: New Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.new_leg_1_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Leg 2 Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price = {}

-- Size: New Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.size = 8

-- Parse: New Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.parse = TvbRange.le_int64

-- Display: New Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.display = function(value)
  return "New Leg 2 Price: "..value
end

-- Translate: New Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: New Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.new_leg_2_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price = {}

-- Size: New Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.size = 8

-- Parse: New Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.parse = TvbRange.le_int64

-- Display: New Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.display = function(value)
  return "New Price: "..value
end

-- Translate: New Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: New Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.new_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Ask Implied Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price = {}

-- Size: Next Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.size = 8

-- Parse: Next Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.parse = TvbRange.le_int64

-- Display: Next Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Next Ask Implied Price: No Value"
  end

  return "Next Ask Implied Price: "..value
end

-- Translate: Next Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Next Ask Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_ask_implied_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Ask Implied Qty

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty = {}

-- Size: Next Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.size = 4

-- Parse: Next Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.parse = TvbRange.le_int

-- Display: Next Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Next Ask Implied Qty: No Value"
  end

  return "Next Ask Implied Qty: "..value
end

-- Dissect: Next Ask Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_ask_implied_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Bid Implied Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price = {}

-- Size: Next Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.size = 8

-- Parse: Next Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.parse = TvbRange.le_int64

-- Display: Next Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Next Bid Implied Price: No Value"
  end

  return "Next Bid Implied Price: "..value
end

-- Translate: Next Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Next Bid Implied Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_bid_implied_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Bid Implied Qty

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty = {}

-- Size: Next Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.size = 4

-- Parse: Next Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.parse = TvbRange.le_int

-- Display: Next Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Next Bid Implied Qty: No Value"
  end

  return "Next Bid Implied Qty: "..value
end

-- Dissect: Next Bid Implied Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_bid_implied_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price = {}

-- Size: Next Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.size = 8

-- Parse: Next Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.parse = TvbRange.le_int64

-- Display: Next Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Next Price: No Value"
  end

  return "Next Price: "..value
end

-- Translate: Next Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Next Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Qty

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty = {}

-- Size: Next Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.size = 4

-- Parse: Next Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.parse = TvbRange.le_int

-- Display: Next Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.display = function(value)
  return "Next Qty: "..value
end

-- Dissect: Next Qty
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.next_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Old Contract Size

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size = {}

-- Size: Old Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.size = 4

-- Parse: Old Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.parse = TvbRange.le_int

-- Display: Old Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.display = function(value)
  return "Old Contract Size: "..value
end

-- Dissect: Old Contract Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Old Leg 1 Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price = {}

-- Size: Old Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.size = 8

-- Parse: Old Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.parse = TvbRange.le_int64

-- Display: Old Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.display = function(value)
  return "Old Leg 1 Price: "..value
end

-- Translate: Old Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Old Leg 1 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_leg_1_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Old Leg 2 Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price = {}

-- Size: Old Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.size = 8

-- Parse: Old Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.parse = TvbRange.le_int64

-- Display: Old Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.display = function(value)
  return "Old Leg 2 Price: "..value
end

-- Translate: Old Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Old Leg 2 Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_leg_2_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Old Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price = {}

-- Size: Old Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.size = 8

-- Parse: Old Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.parse = TvbRange.le_int64

-- Display: Old Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.display = function(value)
  return "Old Price: "..value
end

-- Translate: Old Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Old Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.old_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest = {}

-- Size: Open Interest
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.size = 4

-- Parse: Open Interest
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.parse = TvbRange.le_int

-- Display: Open Interest
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Open Interest: No Value"
  end

  return "Open Interest: "..value
end

-- Dissect: Open Interest
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Expiry Type

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type = {}

-- Size: Option Expiry Type
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.size = 1

-- Parse: Option Expiry Type
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.parse = TvbRange.int

-- Display: Option Expiry Type
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.labels = {
  [0] = "Option Expiry Type: Weekly (0)",
  [1] = "Option Expiry Type: Monthly (1)",
}

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.display = function(value)
  return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.labels[value] or "Option Expiry Type: Unknown("..value..")"
end

-- Dissect: Option Expiry Type
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.option_expiry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count = {}

-- Size: Order Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.size = 4

-- Parse: Order Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.parse = TvbRange.le_int

-- Display: Order Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id = {}

-- Size: Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.size = 8

-- Parse: Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.parse = TvbRange.le_int64

-- Display: Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding: Udp sbe alignment padding

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.padding = {}

-- Display: Padding
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.padding.display = function(value)
  return "Padding: "..value
end

-- Dissect runtime sized field: Padding
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.padding.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.padding.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.padding, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Predicted Funding Rate

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate = {}

-- Size: Predicted Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.size = 8

-- Parse: Predicted Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.parse = TvbRange.le_int64

-- Display: Predicted Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Predicted Funding Rate: No Value"
  end

  return "Predicted Funding Rate: "..value
end

-- Translate: Predicted Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Predicted Funding Rate
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.predicted_funding_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price encoded with 9 decimal places

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price = {}

-- Size: Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.size = 8

-- Parse: Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.parse = TvbRange.le_int64

-- Display: Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Settlement Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price = {}

-- Size: Prior Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.size = 8

-- Parse: Prior Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.parse = TvbRange.le_int64

-- Display: Prior Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.display = function(value)
  return "Prior Settlement Price: "..value
end

-- Translate: Prior Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Prior Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.prior_settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Settlement Price Optional: priorSettlementPrice

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional = {}

-- Size: Prior Settlement Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.size = 8

-- Parse: Prior Settlement Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.parse = TvbRange.le_int64

-- Display: Prior Settlement Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Prior Settlement Price Optional: No Value"
  end

  return "Prior Settlement Price Optional: "..value
end

-- Translate: Prior Settlement Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Prior Settlement Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.prior_settlement_price_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Code

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code = {}

-- Size: Product Code
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size = 8

-- Display: Product Code
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Product Code: No Value"
  end

  return "Product Code: "..value
end

-- Dissect: Product Code
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size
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

  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.product_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Group

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group = {}

-- Size: Product Group
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size = 1

-- Parse: Product Group
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.parse = TvbRange.int

-- Display: Product Group
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.labels = {
  [0] = "Product Group: Currency (0)",
  [1] = "Product Group: Equity (1)",
  [2] = "Product Group: Energy (2)",
  [3] = "Product Group: Metals (3)",
  [4] = "Product Group: Interest Rate (4)",
  [5] = "Product Group: Agriculture (5)",
  [6] = "Product Group: Crypto (6)",
}

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.display = function(value)
  return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.labels[value] or "Product Group: Unknown("..value..")"
end

-- Dissect: Product Group
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.product_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id = {}

-- Size: Product Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size = 4

-- Parse: Product Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.parse = TvbRange.le_int

-- Display: Product Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Quantity encoded with 0 decimal places

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity = {}

-- Size: Quantity
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.size = 4

-- Parse: Quantity
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.parse = TvbRange.le_int

-- Display: Quantity
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Why the retransmit was rejected: 1 sequence too low, 2 sequence too high, 3 rate limit
-- exceeded, 4 other error

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason = {}

-- Size: Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.size = 1

-- Parse: Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.parse = TvbRange.int

-- Display: Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.labels = {
  [1] = "Reason: Seq Too Low (1)",
  [2] = "Reason: Seq Too High (2)",
  [3] = "Reason: Rate Limit Exceeded (3)",
  [4] = "Reason: Other Error (4)",
}

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.display = function(value)
  return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Two bytes of padding, reserved for future use

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved = {}

-- Size: Reserved
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.size = 2

-- Parse: Reserved
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.parse = TvbRange.le_int

-- Display: Reserved
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retry Delay Nanos

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos = {}

-- Size: Retry Delay Nanos
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.size = 8

-- Parse: Retry Delay Nanos
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.parse = TvbRange.le_int64

-- Display: Retry Delay Nanos
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.display = function(value)
  return "Retry Delay Nanos: "..value
end

-- Dissect: Retry Delay Nanos
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retry_delay_nanos, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id = {}

-- Size: Schema Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.size = 2

-- Parse: Schema Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.display = function(value)
  if value == 1201 then
    return "Schema Id: Cb Dcm Gateway Sbe Codec Marketdata (1201)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Order Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id = {}

-- Size: Sell Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.size = 8

-- Parse: Sell Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.parse = TvbRange.le_int64

-- Display: Sell Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Sell Order Id: No Value"
  end

  return "Sell Order Id: "..value
end

-- Dissect: Sell Order Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sell_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Nanoseconds since Unix epoch

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time = {}

-- Size: Sending Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time.size = 8

-- Parse: Sending Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time.parse = TvbRange.le_int64

-- Dissect: Sending Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sending_time
  if coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: Sequence number of first message in packet

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num = {}

-- Size: Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.size = 8

-- Parse: Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.parse = TvbRange.le_int64

-- Display: Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price = {}

-- Size: Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.size = 8

-- Parse: Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Settlement Price: No Value"
  end

  return "Settlement Price: "..value
end

-- Translate: Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Settlement Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Small Tick

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick = {}

-- Size: Small Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.size = 8

-- Parse: Small Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.parse = TvbRange.le_int64

-- Display: Small Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.display = function(value)
  return "Small Tick: "..value
end

-- Translate: Small Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Small Tick
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.small_tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Instrument Id: Instrument id of messages in snapshot packet (not used for incrementals)

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id = {}

-- Size: Snapshot Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.size = 4

-- Parse: Snapshot Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.parse = TvbRange.le_int

-- Display: Snapshot Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.display = function(value)
  return "Snapshot Instrument Id: "..value
end

-- Dissect: Snapshot Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.snapshot_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Seq Num

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num = {}

-- Size: Snapshot Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.size = 2

-- Parse: Snapshot Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.parse = TvbRange.le_uint

-- Display: Snapshot Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.display = function(value)
  return "Snapshot Seq Num: "..value
end

-- Dissect: Snapshot Seq Num
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.snapshot_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spot Mark Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price = {}

-- Size: Spot Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.size = 8

-- Parse: Spot Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.parse = TvbRange.le_int64

-- Display: Spot Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.display = function(value)
  return "Spot Mark Price: "..value
end

-- Translate: Spot Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Spot Mark Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spot_mark_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spot Mark Price Optional: spotMarkPrice

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional = {}

-- Size: Spot Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.size = 8

-- Parse: Spot Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.parse = TvbRange.le_int64

-- Display: Spot Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Spot Mark Price Optional: No Value"
  end

  return "Spot Mark Price Optional: "..value
end

-- Translate: Spot Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Spot Mark Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spot_mark_price_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread Buy Convention

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention = {}

-- Size: Spread Buy Convention
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.size = 1

-- Parse: Spread Buy Convention
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.parse = TvbRange.int

-- Display: Spread Buy Convention
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.labels = {
  [1] = "Spread Buy Convention: Use Far Bid (1)",
  [-1] = "Spread Buy Convention: Use Near Bid (-1)",
}

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.display = function(value)
  return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.labels[value] or "Spread Buy Convention: Unknown("..value..")"
end

-- Dissect: Spread Buy Convention
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spread_buy_convention, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stat Type

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type = {}

-- Size: Stat Type
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type.size = 1

-- Display: Stat Type
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Stat Type: No Value"
  end

  if value == "4" then
    return "Stat Type: Day Opening Price (4)"
  end
  if value == "5" then
    return "Stat Type: Closing Price (5)"
  end
  if value == "6" then
    return "Stat Type: Settlement Price (6)"
  end
  if value == "7" then
    return "Stat Type: Trading Session High Price (7)"
  end
  if value == "8" then
    return "Stat Type: Trading Session Low Price (8)"
  end
  if value == "F" then
    return "Stat Type: Reference Price (F)"
  end
  if value == "I" then
    return "Stat Type: Indicative Opening Price (I)"
  end

  return "Stat Type: Unknown("..value..")"
end

-- Dissect: Stat Type
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.stat_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price = {}

-- Size: Strike Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.size = 8

-- Parse: Strike Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Strike Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Instrument name or symbol

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol = {}

-- Size: Symbol
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size = 24

-- Display: Symbol
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size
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

  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id = {}

-- Size: Template Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.size = 2

-- Parse: Template Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.parse = TvbRange.le_uint

-- Display: Template Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.labels = {
  [10] = "Template Id: Outright Instrument Definition Message (10)",
  [11] = "Template Id: Spread Instrument Definition Message (11)",
  [12] = "Template Id: Option Instrument Definition Message (12)",
  [17] = "Template Id: Trading Status Update Message (17)",
  [20] = "Template Id: Order Put Message (20)",
  [21] = "Template Id: Order Delete Message (21)",
  [22] = "Template Id: Implied Order Update Message (22)",
  [33] = "Template Id: Trade Summary Message (33)",
  [30] = "Template Id: Trade Message (30)",
  [31] = "Template Id: Trade Amend Message (31)",
  [34] = "Template Id: Spread Trade Amend Message (34)",
  [32] = "Template Id: Trade Bust Message (32)",
  [40] = "Template Id: Market Stat Message (40)",
  [41] = "Template Id: Trade Session Volume Message (41)",
  [42] = "Template Id: Open Interest Message (42)",
  [43] = "Template Id: Funding Rate Message (43)",
  [110] = "Template Id: Start Of Outright Instrument Snapshot Message (110)",
  [111] = "Template Id: Start Of Spread Instrument Snapshot Message (111)",
  [112] = "Template Id: Start Of Option Instrument Snapshot Message (112)",
  [120] = "Template Id: Order Snapshot Message (120)",
  [122] = "Template Id: End Of Snapshot Message (122)",
  [124] = "Template Id: End Of Cycle Message (124)",
  [200] = "Template Id: Retransmit Request Message (200)",
  [202] = "Template Id: Retransmit Reject Message (202)",
}

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.display = function(value)
  return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size = {}

-- Size: Tick Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.size = 8

-- Parse: Tick Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.parse = TvbRange.le_int64

-- Display: Tick Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Translate: Tick Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Tick Size
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume = {}

-- Size: Trade Volume
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.size = 4

-- Parse: Trade Volume
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.parse = TvbRange.le_int

-- Display: Trade Volume
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Date

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date = {}

-- Size: Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.size = 2

-- Parse: Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.parse = TvbRange.le_uint

-- Display: Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.display = function(value)
  return string.format("Trading Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trading Session Date
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trading_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status = {}

-- Size: Trading Status
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size = 1

-- Parse: Trading Status
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.parse = TvbRange.int

-- Display: Trading Status
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.labels = {
  [0] = "Trading Status: Pre Open (0)",
  [1] = "Trading Status: Open (1)",
  [2] = "Trading Status: Halt (2)",
  [3] = "Trading Status: Pause (3)",
  [4] = "Trading Status: Close (4)",
  [5] = "Trading Status: Pre Open No Cancel (5)",
  [6] = "Trading Status: Expired (6)",
}

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.display = function(value)
  return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time = {}

-- Size: Transact Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.size = 8

-- Parse: Transact Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.parse = TvbRange.le_int64

-- Dissect: Transact Time
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.transact_time
  if coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Instrument Id

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id = {}

-- Size: Underlying Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.size = 4

-- Parse: Underlying Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.parse = TvbRange.le_int

-- Display: Underlying Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.display = function(value)
  return "Underlying Instrument Id: "..value
end

-- Dissect: Underlying Instrument Id
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.underlying_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version = {}

-- Size: Version
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.size = 2

-- Parse: Version
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.parse = TvbRange.le_uint

-- Display: Version
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.display = function(value)
  if value == 10 then
    return "Version: 10"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap Price

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price = {}

-- Size: Vwap Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.size = 8

-- Parse: Vwap Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.parse = TvbRange.le_int64

-- Display: Vwap Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.display = function(value)
  return "Vwap Price: "..value
end

-- Translate: Vwap Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Vwap Price
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.vwap_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap Price Optional: vwapPrice

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional = {}

-- Size: Vwap Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.size = 8

-- Parse: Vwap Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.parse = TvbRange.le_int64

-- Display: Vwap Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Vwap Price Optional: No Value"
  end

  return "Vwap Price Optional: "..value
end

-- Translate: Vwap Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Vwap Price Optional
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.parse(range)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.translate(raw)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.vwap_price_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Week Of Month

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month = {}

-- Size: Week Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.size = 2

-- Parse: Week Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.parse = TvbRange.le_int

-- Display: Week Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Week Of Month: No Value"
  end

  return "Week Of Month: "..value
end

-- Dissect: Week Of Month
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.week_of_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year = {}

-- Size: Year
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.size = 2

-- Parse: Year
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.parse = TvbRange.le_int

-- Display: Year
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Year: No Value"
  end

  return "Year: "..value
end

-- Dissect: Year
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.year, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10
-----------------------------------------------------------------------

-- ***********************************************************************
-- Retransmit Reject Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message = {}

-- Size: Retransmit Reject Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.size

-- Display: Retransmit Reject Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Reject Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Retry Delay Nanos: int64
  index, retry_delay_nanos = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retry_delay_nanos.dissect(buffer, index, packet, parent)

  -- Details: char40
  index, details = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.details.dissect(buffer, index, packet, parent)

  -- Reason: RetransmitRejectReason
  index, reason = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmit Reject Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retransmit_reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmit Request Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message = {}

-- Size: Retransmit Request Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.size

-- Display: Retransmit Request Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Request Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: int64
  index, begin_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.begin_seq_num.dissect(buffer, index, packet, parent)

  -- Message Count: uint8
  index, message_count = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmit Request Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retransmit_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Cycle Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message = {}

-- Size: End Of Cycle Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.size

-- Display: End Of Cycle Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Cycle Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Active Instrument Count: int32
  index, active_instrument_count = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.active_instrument_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Cycle Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.end_of_cycle_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Definition Flags: InstrumentDefinitionFlags bit set

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags = {}

-- Size: Definition Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.size = 2

-- Parse: Definition Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.parse = TvbRange.le_uint

-- Display: Definition Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Prior Settlement Theoretical flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Is Prior Settlement Theoretical"
  end
  -- Is Is Announced flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Is Announced"
  end
  -- Is Is Call flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Is Call"
  end
  -- Is Is Strike Delisted flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Strike Delisted"
  end
  -- Is Funding Rate Applicable flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Funding Rate Applicable"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Definition Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.bits = function(range, value, packet, parent)

  -- Is Prior Settlement Theoretical: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_prior_settlement_theoretical, range, value)

  -- Is Announced: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_announced, range, value)

  -- Is Call: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_call, range, value)

  -- Is Strike Delisted: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_strike_delisted, range, value)

  -- Funding Rate Applicable: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_rate_applicable, range, value)

  -- Reserved 6 To 16: 11 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved_6_to_16, range, value)
end

-- Dissect: Definition Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.size
  local range = buffer(offset, size)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.definition_flags, range, display)

  if show.structs then
    coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- End Of Snapshot Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message = {}

-- Size: End Of Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.size

-- Display: End Of Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Seq Num: uint16
  index, snapshot_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Volume: Quantity0
  index, trade_volume = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Indicative Open Price: Price
  index, indicative_open_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.indicative_open_price.dissect(buffer, index, packet, parent)

  -- Day Open Price: Price
  index, day_open_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_open_price.dissect(buffer, index, packet, parent)

  -- Close Price: Price
  index, close_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.close_price.dissect(buffer, index, packet, parent)

  -- Low Price: Price
  index, low_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.low_price.dissect(buffer, index, packet, parent)

  -- High Price: Price
  index, high_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.high_price.dissect(buffer, index, packet, parent)

  -- Vwap Price Optional: Price
  index, vwap_price_optional = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price_optional.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.dissect(buffer, index, packet, parent)

  -- Last Trade Price: Price
  index, last_trade_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Time: int64
  index, last_trade_time = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_time.dissect(buffer, index, packet, parent)

  -- Best Bid Implied Price: Price
  index, best_bid_implied_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_price.dissect(buffer, index, packet, parent)

  -- Best Ask Implied Price: Price
  index, best_ask_implied_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_price.dissect(buffer, index, packet, parent)

  -- Next Bid Implied Price: Price
  index, next_bid_implied_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_price.dissect(buffer, index, packet, parent)

  -- Next Ask Implied Price: Price
  index, next_ask_implied_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_price.dissect(buffer, index, packet, parent)

  -- Limit Down Price: Price
  index, limit_down_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.dissect(buffer, index, packet, parent)

  -- Limit Up Price: Price
  index, limit_up_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.dissect(buffer, index, packet, parent)

  -- Last Trade Qty: Quantity0
  index, last_trade_qty = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trade_qty.dissect(buffer, index, packet, parent)

  -- Open Interest: Quantity0
  index, open_interest = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest.dissect(buffer, index, packet, parent)

  -- Best Bid Implied Qty: Quantity0
  index, best_bid_implied_qty = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_bid_implied_qty.dissect(buffer, index, packet, parent)

  -- Best Ask Implied Qty: Quantity0
  index, best_ask_implied_qty = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_ask_implied_qty.dissect(buffer, index, packet, parent)

  -- Next Bid Implied Qty: Quantity0
  index, next_bid_implied_qty = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_bid_implied_qty.dissect(buffer, index, packet, parent)

  -- Next Ask Implied Qty: Quantity0
  index, next_ask_implied_qty = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_ask_implied_qty.dissect(buffer, index, packet, parent)

  -- Prior Settlement Price Optional: Price
  index, prior_settlement_price_optional = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.dissect(buffer, index, packet, parent)

  -- Definition Flags: Struct of 6 fields
  index, definition_flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.dissect(buffer, index, packet, parent)

  -- Final Funding Rate: Price
  index, final_funding_rate = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate.dissect(buffer, index, packet, parent)

  -- Final Futures Mark Price: Price
  index, final_futures_mark_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_futures_mark_price.dissect(buffer, index, packet, parent)

  -- Final Funding Rate Timestamp: TimestampNanos
  index, final_funding_rate_timestamp = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.dissect(buffer, index, packet, parent)

  -- Futures Mark Price Optional: Price
  index, futures_mark_price_optional = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price_optional.dissect(buffer, index, packet, parent)

  -- Predicted Funding Rate: Price
  index, predicted_funding_rate = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.predicted_funding_rate.dissect(buffer, index, packet, parent)

  -- Spot Mark Price Optional: Price
  index, spot_mark_price_optional = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price_optional.dissect(buffer, index, packet, parent)

  -- Fair Value Optional: Price
  index, fair_value_optional = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.end_of_snapshot_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Snapshot Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message = {}

-- Size: Order Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.size

-- Display: Order Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Seq Num: uint16
  index, snapshot_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: int64
  index, order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_snapshot_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logical Expiry: OutrightInstrumentDefinitionMessage

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry = {}

-- Size: Logical Expiry
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.size

-- Display: Logical Expiry
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.display = function(packet, parent, year, month, day, week)
  if year == 0 then
    return "No Value"
  end

  local text = string.format("%04d", year)
  if month ~= 0 then text = text..string.format("-%02d", month) end
  if day ~= 0 then text = text..string.format("-%02d", day) end
  if week ~= 0 then text = text.." week "..week end

  return text
end

-- Dissect Fields: Logical Expiry
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: int16
  index, year = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.year.dissect(buffer, index, packet, parent)

  -- Month: int16
  index, month = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.month.dissect(buffer, index, packet, parent)

  -- Week Of Month: int16
  index, week_of_month = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.week_of_month.dissect(buffer, index, packet, parent)

  -- Day Of Month: int16
  index, day_of_month = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.day_of_month.dissect(buffer, index, packet, parent)

  return index, year, month, day_of_month, week_of_month
end

-- Dissect: Logical Expiry
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.logical_expiry, buffer(offset, 0))
    local index, year, month, day, week = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Option Instrument Snapshot Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message = {}

-- Size: Start Of Option Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.size

-- Display: Start Of Option Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Option Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Seq Num: uint16
  index, snapshot_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.dissect(buffer, index, packet, parent)

  -- Last Instr Seq Num: uint32
  index, last_instr_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: char24
  index, symbol = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.dissect(buffer, index, packet, parent)

  -- Product Code: char8
  index, product_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.dissect(buffer, index, packet, parent)

  -- Description: char32
  index, description = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.dissect(buffer, index, packet, parent)

  -- Small Tick: Price
  index, small_tick = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.dissect(buffer, index, packet, parent)

  -- Cfi Code: char8
  index, cfi_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.dissect(buffer, index, packet, parent)

  -- Large Tick: Price
  index, large_tick = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.dissect(buffer, index, packet, parent)

  -- Large Tick Threshold: Price
  index, large_tick_threshold = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Instrument Id: int32
  index, underlying_instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.dissect(buffer, index, packet, parent)

  -- Order Count: int32
  index, order_count = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: uint16
  index, first_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: uint16
  index, last_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Trading Session Date: uint16
  index, trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.dissect(buffer, index, packet, parent)

  -- Product Group: ProductGroup
  index, product_group = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentTradingStatus
  index, trading_status = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect(buffer, index, packet, parent)

  -- Definition Flags: Struct of 6 fields
  index, definition_flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.dissect(buffer, index, packet, parent)

  -- Option Expiry Type: OptionExpiryType
  index, option_expiry_type = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.dissect(buffer, index, packet, parent)

  -- Logical Expiry: Struct of 4 fields
  index, logical_expiry = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReason
  index, halt_reason = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Option Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.start_of_option_instrument_snapshot_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Spread Instrument Snapshot Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message = {}

-- Size: Start Of Spread Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.size

-- Display: Start Of Spread Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Spread Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Seq Num: uint16
  index, snapshot_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.dissect(buffer, index, packet, parent)

  -- Last Instr Seq Num: uint32
  index, last_instr_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: char24
  index, symbol = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.dissect(buffer, index, packet, parent)

  -- Product Code: char8
  index, product_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.dissect(buffer, index, packet, parent)

  -- Description: char32
  index, description = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.dissect(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.dissect(buffer, index, packet, parent)

  -- Cfi Code: char8
  index, cfi_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: char8
  index, currency = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.dissect(buffer, index, packet, parent)

  -- Old Contract Size: Quantity0
  index, old_contract_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.dissect(buffer, index, packet, parent)

  -- Order Count: int32
  index, order_count = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: uint16
  index, first_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: uint16
  index, last_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Trading Session Date: uint16
  index, trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.dissect(buffer, index, packet, parent)

  -- Product Group: ProductGroup
  index, product_group = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentTradingStatus
  index, trading_status = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect(buffer, index, packet, parent)

  -- Leg 1 Instrument Id: int32
  index, leg_1_instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg 2 Instrument Id: int32
  index, leg_2_instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.dissect(buffer, index, packet, parent)

  -- Spread Buy Convention: SpreadBuyConvention
  index, spread_buy_convention = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.dissect(buffer, index, packet, parent)

  -- Logical Expiry: Struct of 4 fields
  index, logical_expiry = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReason
  index, halt_reason = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Spread Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.start_of_spread_instrument_snapshot_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Outright Instrument Snapshot Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message = {}

-- Size: Start Of Outright Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.size

-- Display: Start Of Outright Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Outright Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Seq Num: uint16
  index, snapshot_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_seq_num.dissect(buffer, index, packet, parent)

  -- Last Instr Seq Num: uint32
  index, last_instr_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_instr_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: char24
  index, symbol = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.dissect(buffer, index, packet, parent)

  -- Product Code: char8
  index, product_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.dissect(buffer, index, packet, parent)

  -- Description: char32
  index, description = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.dissect(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.dissect(buffer, index, packet, parent)

  -- Cfi Code: char8
  index, cfi_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: char8
  index, currency = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.dissect(buffer, index, packet, parent)

  -- Old Contract Size: Quantity0
  index, old_contract_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.dissect(buffer, index, packet, parent)

  -- Order Count: int32
  index, order_count = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_count.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: uint16
  index, first_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: uint16
  index, last_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Trading Session Date: uint16
  index, trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.dissect(buffer, index, packet, parent)

  -- Product Group: ProductGroup
  index, product_group = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentTradingStatus
  index, trading_status = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect(buffer, index, packet, parent)

  -- Contract Size: Quantity8
  index, contract_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.dissect(buffer, index, packet, parent)

  -- Logical Expiry: Struct of 4 fields
  index, logical_expiry = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.dissect(buffer, index, packet, parent)

  -- Funding Interval Minutes: int32
  index, funding_interval_minutes = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.dissect(buffer, index, packet, parent)

  -- Fair Value Limit: int32
  index, fair_value_limit = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReason
  index, halt_reason = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Outright Instrument Snapshot Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.start_of_outright_instrument_snapshot_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flags: FundingRateFlags bit set

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags = {}

-- Size: Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.size = 1

-- Parse: Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.parse = TvbRange.le_uint

-- Display: Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Final flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Final"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.bits = function(range, value, packet, parent)

  -- Is Final: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.is_final, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved_2_to_8, range, value)
end

-- Dissect: Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.size
  local range = buffer(offset, size)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.flags, range, display)

  if show.structs then
    coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Instr Header: Instrument Header

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header = {}

-- Size: Instr Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.size

-- Display: Instr Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instr Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Flags: 1 Byte Unsigned Fixed Width Integer
  index, instrument_flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_flags.dissect(buffer, index, packet, parent)

  -- Instrument Side: 1 Byte Signed Fixed Width Integer Enum with 4 values
  index, instrument_side = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_side.dissect(buffer, index, packet, parent)

  -- Instrument Id: int32
  index, instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instrument_id.dissect(buffer, index, packet, parent)

  -- Instr Seq Num: uint32
  index, instr_seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_seq_num.dissect(buffer, index, packet, parent)

  -- Trading Session Date: uint16
  index, trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_session_date.dissect(buffer, index, packet, parent)

  -- Reserved: int16
  index, reserved = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.reserved.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instr Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.instr_header, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Funding Rate Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message = {}

-- Size: Funding Rate Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.size

-- Display: Funding Rate Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Funding Rate Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Funding Rate: Price
  index, funding_rate = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate.dissect(buffer, index, packet, parent)

  -- Futures Mark Price: Price
  index, futures_mark_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.futures_mark_price.dissect(buffer, index, packet, parent)

  -- Spot Mark Price: Price
  index, spot_mark_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spot_mark_price.dissect(buffer, index, packet, parent)

  -- Fair Value: Price
  index, fair_value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value.dissect(buffer, index, packet, parent)

  -- Final Funding Rate Timestamp: TimestampNanos
  index, final_funding_rate_timestamp = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.final_funding_rate_timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.correlation_id.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 2 fields
  index, flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Funding Rate Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.funding_rate_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Open Interest Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message = {}

-- Size: Open Interest Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.size

-- Display: Open Interest Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.open_interest_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Session Volume Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message = {}

-- Size: Trade Session Volume Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.size

-- Display: Trade Session Volume Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Session Volume Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Vwap Price: Price
  index, vwap_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Quantity0
  index, trade_volume = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Session Volume Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_session_volume_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Stat Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message = {}

-- Size: Market Stat Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type.size

-- Display: Market Stat Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Stat Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.dissect(buffer, index, packet, parent)

  -- Stat Type: MarketStatType
  index, stat_type = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.stat_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Stat Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.market_stat_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Bust Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message = {}

-- Size: Trade Bust Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.size

-- Display: Trade Bust Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Match Id: int64
  index, match_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.dissect(buffer, index, packet, parent)

  -- Buy Order Id: int64
  index, buy_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: int64
  index, sell_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_bust_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spread Trade Amend Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message = {}

-- Size: Spread Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.size

-- Display: Spread Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Match Id: int64
  index, match_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.dissect(buffer, index, packet, parent)

  -- Buy Order Id: int64
  index, buy_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: int64
  index, sell_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.dissect(buffer, index, packet, parent)

  -- Old Price: Price
  index, old_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.dissect(buffer, index, packet, parent)

  -- New Price: Price
  index, new_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.dissect(buffer, index, packet, parent)

  -- Old Leg 1 Price: Price
  index, old_leg_1_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_1_price.dissect(buffer, index, packet, parent)

  -- New Leg 1 Price: Price
  index, new_leg_1_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_1_price.dissect(buffer, index, packet, parent)

  -- Old Leg 2 Price: Price
  index, old_leg_2_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_leg_2_price.dissect(buffer, index, packet, parent)

  -- New Leg 2 Price: Price
  index, new_leg_2_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_leg_2_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spread_trade_amend_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Amend Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message = {}

-- Size: Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.size

-- Display: Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Match Id: int64
  index, match_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.dissect(buffer, index, packet, parent)

  -- Buy Order Id: int64
  index, buy_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: int64
  index, sell_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.dissect(buffer, index, packet, parent)

  -- Old Price: Price
  index, old_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_price.dissect(buffer, index, packet, parent)

  -- New Price: Price
  index, new_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.new_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Amend Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_amend_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message = {}

-- Size: Trade Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.size

-- Display: Trade Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Match Id: int64
  index, match_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.match_id.dissect(buffer, index, packet, parent)

  -- Buy Order Id: int64
  index, buy_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: int64
  index, sell_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sell_order_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Summary Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message = {}

-- Size: Trade Summary Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.size

-- Display: Trade Summary Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Summary Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Aggressor Order Id: int64
  index, aggressor_order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_order_id.dissect(buffer, index, packet, parent)

  -- Aggressor Receive Time: int64
  index, aggressor_receive_time = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.aggressor_receive_time.dissect(buffer, index, packet, parent)

  -- Vwap Price: Price
  index, vwap_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.vwap_price.dissect(buffer, index, packet, parent)

  -- Deepest Price: Price
  index, deepest_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.deepest_price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Summary Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trade_summary_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Implied Order Update Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message = {}

-- Size: Implied Order Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.size

-- Display: Implied Order Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Implied Order Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Best Price: Price
  index, best_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_price.dissect(buffer, index, packet, parent)

  -- Next Price: Price
  index, next_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_price.dissect(buffer, index, packet, parent)

  -- Best Qty: Quantity0
  index, best_qty = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.best_qty.dissect(buffer, index, packet, parent)

  -- Next Qty: Quantity0
  index, next_qty = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.next_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Implied Order Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.implied_order_update_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message = {}

-- Size: Order Delete Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.size

-- Display: Order Delete Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Order Id: int64
  index, order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_delete_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Put Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message = {}

-- Size: Order Put Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.size

-- Display: Order Put Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Put Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Order Id: int64
  index, order_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Put Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.order_put_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Update Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message = {}

-- Size: Trading Status Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.size

-- Display: Trading Status Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Limit Down Price: Price
  index, limit_down_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.dissect(buffer, index, packet, parent)

  -- Limit Up Price: Price
  index, limit_up_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentTradingStatus
  index, trading_status = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReason
  index, halt_reason = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Update Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.trading_status_update_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Instrument Definition Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message = {}

-- Size: Option Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.size

-- Display: Option Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Symbol: char24
  index, symbol = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.dissect(buffer, index, packet, parent)

  -- Product Code: char8
  index, product_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.dissect(buffer, index, packet, parent)

  -- Description: char32
  index, description = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.dissect(buffer, index, packet, parent)

  -- Small Tick: Price
  index, small_tick = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.small_tick.dissect(buffer, index, packet, parent)

  -- Cfi Code: char8
  index, cfi_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.dissect(buffer, index, packet, parent)

  -- Large Tick: Price
  index, large_tick = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick.dissect(buffer, index, packet, parent)

  -- Large Tick Threshold: Price
  index, large_tick_threshold = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.large_tick_threshold.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.strike_price.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: uint16
  index, first_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: uint16
  index, last_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Prior Settlement Price: Price
  index, prior_settlement_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.dissect(buffer, index, packet, parent)

  -- Underlying Instrument Id: int32
  index, underlying_instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.underlying_instrument_id.dissect(buffer, index, packet, parent)

  -- Product Group: ProductGroup
  index, product_group = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentTradingStatus
  index, trading_status = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect(buffer, index, packet, parent)

  -- Definition Flags: Struct of 6 fields
  index, definition_flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.dissect(buffer, index, packet, parent)

  -- Option Expiry Type: OptionExpiryType
  index, option_expiry_type = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_expiry_type.dissect(buffer, index, packet, parent)

  -- Logical Expiry: Struct of 4 fields
  index, logical_expiry = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.option_instrument_definition_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spread Instrument Definition Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message = {}

-- Size: Spread Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.size

-- Display: Spread Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Symbol: char24
  index, symbol = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.dissect(buffer, index, packet, parent)

  -- Product Code: char8
  index, product_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.dissect(buffer, index, packet, parent)

  -- Description: char32
  index, description = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.dissect(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.dissect(buffer, index, packet, parent)

  -- Cfi Code: char8
  index, cfi_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: char8
  index, currency = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: uint16
  index, first_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: uint16
  index, last_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Old Contract Size: Quantity0
  index, old_contract_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.dissect(buffer, index, packet, parent)

  -- Prior Settlement Price Optional: Price
  index, prior_settlement_price_optional = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.dissect(buffer, index, packet, parent)

  -- Limit Down Price: Price
  index, limit_down_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.dissect(buffer, index, packet, parent)

  -- Limit Up Price: Price
  index, limit_up_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.dissect(buffer, index, packet, parent)

  -- Product Group: ProductGroup
  index, product_group = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentTradingStatus
  index, trading_status = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect(buffer, index, packet, parent)

  -- Leg 1 Instrument Id: int32
  index, leg_1_instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_1_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg 2 Instrument Id: int32
  index, leg_2_instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.leg_2_instrument_id.dissect(buffer, index, packet, parent)

  -- Spread Buy Convention: SpreadBuyConvention
  index, spread_buy_convention = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_buy_convention.dissect(buffer, index, packet, parent)

  -- Definition Flags: Struct of 6 fields
  index, definition_flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.dissect(buffer, index, packet, parent)

  -- Logical Expiry: Struct of 4 fields
  index, logical_expiry = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.spread_instrument_definition_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Outright Instrument Definition Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message = {}

-- Size: Outright Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.size

-- Display: Outright Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instr Header: Struct of 7 fields
  index, instr_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.instr_header.dissect(buffer, index, packet, parent)

  -- Symbol: char24
  index, symbol = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.symbol.dissect(buffer, index, packet, parent)

  -- Product Code: char8
  index, product_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_code.dissect(buffer, index, packet, parent)

  -- Description: char32
  index, description = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description.dissect(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.tick_size.dissect(buffer, index, packet, parent)

  -- Cfi Code: char8
  index, cfi_code = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: char8
  index, currency = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.currency.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: uint16
  index, first_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: uint16
  index, last_trading_session_date = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Old Contract Size: Quantity0
  index, old_contract_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.old_contract_size.dissect(buffer, index, packet, parent)

  -- Prior Settlement Price Optional: Price
  index, prior_settlement_price_optional = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.prior_settlement_price_optional.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.settlement_price.dissect(buffer, index, packet, parent)

  -- Limit Down Price: Price
  index, limit_down_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_down_price.dissect(buffer, index, packet, parent)

  -- Limit Up Price: Price
  index, limit_up_price = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.limit_up_price.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_id.dissect(buffer, index, packet, parent)

  -- Product Group: ProductGroup
  index, product_group = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.product_group.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentTradingStatus
  index, trading_status = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status.dissect(buffer, index, packet, parent)

  -- Definition Flags: Struct of 6 fields
  index, definition_flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.definition_flags.dissect(buffer, index, packet, parent)

  -- Contract Size: Quantity8
  index, contract_size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.contract_size.dissect(buffer, index, packet, parent)

  -- Logical Expiry: Struct of 4 fields
  index, logical_expiry = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.logical_expiry.dissect(buffer, index, packet, parent)

  -- Funding Interval Minutes: int32
  index, funding_interval_minutes = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_interval_minutes.dissect(buffer, index, packet, parent)

  -- Fair Value Limit: int32
  index, fair_value_limit = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fair_value_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Instrument Definition Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.outright_instrument_definition_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.payload = {}

-- Dispatch: Payload
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.payload.dispatch = {
  [10] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.outright_instrument_definition_message.dissect,
  [11] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_instrument_definition_message.dissect,
  [12] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.option_instrument_definition_message.dissect,
  [17] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trading_status_update_message.dissect,
  [20] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_put_message.dissect,
  [21] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_delete_message.dissect,
  [22] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.implied_order_update_message.dissect,
  [33] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_summary_message.dissect,
  [30] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_message.dissect,
  [31] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_amend_message.dissect,
  [34] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.spread_trade_amend_message.dissect,
  [32] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_bust_message.dissect,
  [40] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.market_stat_message.dissect,
  [41] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.trade_session_volume_message.dissect,
  [42] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.open_interest_message.dissect,
  [43] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.funding_rate_message.dissect,
  [110] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_outright_instrument_snapshot_message.dissect,
  [111] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_spread_instrument_snapshot_message.dissect,
  [112] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.start_of_option_instrument_snapshot_message.dissect,
  [120] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.order_snapshot_message.dissect,
  [122] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_snapshot_message.dissect,
  [124] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.end_of_cycle_message.dissect,
  [200] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_request_message.dissect,
  [202] = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.retransmit_reject_message.dissect,
}

-- Dissect: Payload
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Coinbase Sbe Market Data message header — frame length plus standard SBE header

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header = {}

-- Size: Message Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.size

-- Display: Message Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Frame Length: uint16
  index, frame_length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.frame_length.dissect(buffer, index, packet, parent)

  -- Block Length: uint16
  index, block_length = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.message_header, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message = {}

-- Display: Sbe Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message.fields = function(buffer, offset, packet, parent, size_of_sbe_message, sbe_message_index)
  local index = offset

  -- Implicit Sbe Message Index
  if sbe_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sbe_message_index, sbe_message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 5 fields
  index, message_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 24 branches
  index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.payload.dissect(buffer, index, packet, parent, template_id)

  -- Dependency element: Frame Length
  local frame_length = buffer(offset, 2):le_uint()

  -- Runtime Size Of: Padding
  local size_of_padding = frame_length - (index - offset)

  -- Padding: 0 Byte
  index, padding = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.padding.dissect(buffer, index, packet, parent, size_of_padding)

  return index
end

-- Dissect: Sbe Message
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message.dissect = function(buffer, offset, packet, parent, size_of_sbe_message, sbe_message_index)
  local index = offset + size_of_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message, sbe_message_index)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_sbe_message)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message, sbe_message_index)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet Flags: Uint8 bit set carrying the packet type (INCREMENTAL_UPDATE / SNAPSHOT / RETRANSMIT)

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags = {}

-- Size: Packet Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.size = 1

-- Parse: Packet Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.parse = TvbRange.le_uint

-- Display: Packet Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Incremental Update flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Incremental Update"
  end
  -- Is Snapshot flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Snapshot"
  end
  -- Is Retransmit flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Retransmit"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.bits = function(range, value, packet, parent)

  -- Incremental Update: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.incremental_update, range, value)

  -- Snapshot: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.snapshot, range, value)

  -- Retransmit: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.retransmit, range, value)

  -- Reserved Bits: 5 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.reserved_bits, range, value)
end

-- Dissect: Packet Flags
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.size
  local range = buffer(offset, size)
  local value = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.parse(range)
  local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.packet_flags, range, display)

  if show.structs then
    coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Packet Header: Coinbase Udp Common Header

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header = {}

-- Size: Packet Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.size =
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.size + 
  coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.size

-- Display: Packet Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: 8 Byte Signed Fixed Width Integer
  index, sending_time = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sending_time.dissect(buffer, index, packet, parent)

  -- Seq Num: 8 Byte Signed Fixed Width Integer
  index, seq_num = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.seq_num.dissect(buffer, index, packet, parent)

  -- Channel Id: 2 Byte Unsigned Fixed Width Integer
  index, channel_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.channel_id.dissect(buffer, index, packet, parent)

  -- Packet Flags: Struct of 4 fields
  index, packet_flags = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_flags.dissect(buffer, index, packet, parent)

  -- Message Count: uint8
  index, message_count = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.message_count.dissect(buffer, index, packet, parent)

  -- Snapshot Instrument Id: 4 Byte Signed Fixed Width Integer
  index, snapshot_instrument_id = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.snapshot_instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.fields.packet_header, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Coinbase Udp Packet

coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet = {}

-- Verify required size of Udp packet
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet.requiredsize = function(buffer)
  return buffer:len() >= coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.size
end

-- Dissect Packet
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 6 fields
  index, packet_header = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 5, 1):uint()

  -- Repeating: Sbe Message
  for sbe_message_index = 1, message_count do

    -- Dependency element: Frame Length
    local frame_length = buffer(index, 2):le_uint()

    -- Runtime Size Of: Sbe Message
    index, sbe_message = coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.sbe_message.dissect(buffer, index, packet, parent, frame_length, sbe_message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.init()
end

-- Dissector for Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10
function omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10, buffer(), omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.description, "("..buffer:len().." Bytes)")
  return coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet.fingerprint = function(buffer)
  if buffer:len() < 30 then
    return false
  end

  local template_id = buffer(28, 2):le_uint()

  -- Outright Instrument Definition Message
  if template_id == 10 then
    return true
  end

  -- Spread Instrument Definition Message
  if template_id == 11 then
    return true
  end

  -- Option Instrument Definition Message
  if template_id == 12 then
    return true
  end

  -- Trading Status Update Message
  if template_id == 17 then
    return true
  end

  -- Order Put Message
  if template_id == 20 then
    return true
  end

  -- Order Delete Message
  if template_id == 21 then
    return true
  end

  -- Implied Order Update Message
  if template_id == 22 then
    return true
  end

  -- Trade Summary Message
  if template_id == 33 then
    return true
  end

  -- Trade Message
  if template_id == 30 then
    return true
  end

  -- Trade Amend Message
  if template_id == 31 then
    return true
  end

  -- Spread Trade Amend Message
  if template_id == 34 then
    return true
  end

  -- Trade Bust Message
  if template_id == 32 then
    return true
  end

  -- Market Stat Message
  if template_id == 40 then
    return true
  end

  -- Trade Session Volume Message
  if template_id == 41 then
    return true
  end

  -- Open Interest Message
  if template_id == 42 then
    return true
  end

  -- Funding Rate Message
  if template_id == 43 then
    return true
  end

  -- Start Of Outright Instrument Snapshot Message
  if template_id == 110 then
    return true
  end

  -- Start Of Spread Instrument Snapshot Message
  if template_id == 111 then
    return true
  end

  -- Start Of Option Instrument Snapshot Message
  if template_id == 112 then
    return true
  end

  -- Order Snapshot Message
  if template_id == 120 then
    return true
  end

  -- End Of Snapshot Message
  if template_id == 122 then
    return true
  end

  -- End Of Cycle Message
  if template_id == 124 then
    return true
  end

  -- Retransmit Request Message
  if template_id == 200 then
    return true
  end

  -- Retransmit Reject Message
  if template_id == 202 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 30 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(30, 2):le_uint()

  if value == 1201 then
    return true
  end

  return false
end

-- Verify Version Field
coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 32 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(32, 2):le_uint()

  if value == 10 then
    return true
  end

  return false
end

-- Dissector Heuristic for Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 (Udp)
local function omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.version.verify(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10
  omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10
omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10:register_heuristic("udp", omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10_udp_heuristic)

-- Register Coinbase CoinbaseDerivatives MarketDataApi Sbe 1.10 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_coinbase_coinbasederivatives_marketdataapi_sbe_v1_10)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Coinbase
--   Version: 1.10
--   Date: Friday, October 2, 2026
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
