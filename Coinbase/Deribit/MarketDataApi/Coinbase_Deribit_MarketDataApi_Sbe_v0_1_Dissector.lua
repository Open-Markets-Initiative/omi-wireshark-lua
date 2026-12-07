-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Coinbase Deribit MarketDataApi Sbe 0.1 Protocol
local omi_coinbase_deribit_marketdataapi_sbe_v0_1 = Proto("Omi.Coinbase.Deribit.MarketDataApi.Sbe.v0.1", "Coinbase Deribit MarketDataApi Sbe 0.1")

-- Protocol table
local coinbase_deribit_marketdataapi_sbe_v0_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Coinbase Deribit MarketDataApi Sbe 0.1 Fields
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.active_instrument_count = ProtoField.new("Active Instrument Count", "coinbase.deribit.marketdataapi.sbe.v0.1.activeinstrumentcount", ftypes.INT32, nil, nil, nil, "activeInstrumentCount")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.base_currency = ProtoField.new("Base Currency", "coinbase.deribit.marketdataapi.sbe.v0.1.basecurrency", ftypes.STRING, nil, nil, nil, "baseCurrency")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.base_increment = ProtoField.new("Base Increment", "coinbase.deribit.marketdataapi.sbe.v0.1.baseincrement", ftypes.DOUBLE, nil, nil, nil, "baseIncrement")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "coinbase.deribit.marketdataapi.sbe.v0.1.beginseqnum", ftypes.INT64, nil, nil, nil, "beginSeqNum")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.block_rfq_id = ProtoField.new("Block Rfq Id", "coinbase.deribit.marketdataapi.sbe.v0.1.blockrfqid", ftypes.INT64, nil, nil, nil, "blockRfqId")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.block_trade_id = ProtoField.new("Block Trade Id", "coinbase.deribit.marketdataapi.sbe.v0.1.blocktradeid", ftypes.INT64, nil, nil, nil, "blockTradeId")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.channel_id = ProtoField.new("Channel Id", "coinbase.deribit.marketdataapi.sbe.v0.1.channelid", ftypes.INT32, nil, nil, nil, "Channel identifier for the product / instrument set")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.creation_time_utc = ProtoField.new("Creation Time", "coinbase.deribit.marketdataapi.sbe.v0.1.creationtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "creationTime")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.creation_time = ProtoField.new("Creation Time", "coinbase.deribit.marketdataapi.sbe.v0.1.creationtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "creationTime")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.current_funding = ProtoField.new("Current Funding", "coinbase.deribit.marketdataapi.sbe.v0.1.currentfunding", ftypes.DOUBLE, nil, nil, nil, "currentFunding")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.day_of_month = ProtoField.new("Day Of Month", "coinbase.deribit.marketdataapi.sbe.v0.1.dayofmonth", ftypes.INT16, nil, nil, nil, "dayOfMonth")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.deepest_price = ProtoField.new("Deepest Price", "coinbase.deribit.marketdataapi.sbe.v0.1.deepestprice", ftypes.DOUBLE, nil, nil, nil, "deepestPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.delivery_price = ProtoField.new("Delivery Price", "coinbase.deribit.marketdataapi.sbe.v0.1.deliveryprice", ftypes.DOUBLE, nil, nil, nil, "deliveryPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.details = ProtoField.new("Details", "coinbase.deribit.marketdataapi.sbe.v0.1.details", ftypes.STRING)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.end_of_transaction = ProtoField.new("End Of Transaction", "coinbase.deribit.marketdataapi.sbe.v0.1.endoftransaction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "End of transaction indicator")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.estimated_delivery_price = ProtoField.new("Estimated Delivery Price", "coinbase.deribit.marketdataapi.sbe.v0.1.estimateddeliveryprice", ftypes.DOUBLE, nil, nil, nil, "estimatedDeliveryPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.expiry_time_utc = ProtoField.new("Expiry Time", "coinbase.deribit.marketdataapi.sbe.v0.1.expirytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "expiryTime")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.expiry_time = ProtoField.new("Expiry Time", "coinbase.deribit.marketdataapi.sbe.v0.1.expirytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "expiryTime")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.fill_price = ProtoField.new("Fill Price", "coinbase.deribit.marketdataapi.sbe.v0.1.fillprice", ftypes.DOUBLE, nil, nil, nil, "fillPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.fill_qty_mantissa = ProtoField.new("Fill Qty Mantissa", "coinbase.deribit.marketdataapi.sbe.v0.1.fillqtymantissa", ftypes.INT64, nil, nil, nil, "fillQtyMantissa")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.flags = ProtoField.new("Flags", "coinbase.deribit.marketdataapi.sbe.v0.1.flags", ftypes.STRING, nil, nil, nil, "InstrumentFlags bit set")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.funding_8h = ProtoField.new("Funding 8h", "coinbase.deribit.marketdataapi.sbe.v0.1.funding8h", ftypes.DOUBLE, nil, nil, nil, "funding8h")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.implied_volatility = ProtoField.new("Implied Volatility", "coinbase.deribit.marketdataapi.sbe.v0.1.impliedvolatility", ftypes.DOUBLE, nil, nil, nil, "impliedVolatility")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.increment_seq_num = ProtoField.new("Increment Seq Num", "coinbase.deribit.marketdataapi.sbe.v0.1.incrementseqnum", ftypes.INT64, nil, nil, nil, "incrementSeqNum")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_seq_num = ProtoField.new("Incremental Seq Num", "coinbase.deribit.marketdataapi.sbe.v0.1.incrementalseqnum", ftypes.INT64, nil, nil, nil, "incrementalSeqNum")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_timestamp_utc = ProtoField.new("Incremental Timestamp", "coinbase.deribit.marketdataapi.sbe.v0.1.incrementaltimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "incrementalTimestamp")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_timestamp = ProtoField.new("Incremental Timestamp", "coinbase.deribit.marketdataapi.sbe.v0.1.incrementaltimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "incrementalTimestamp")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_update = ProtoField.new("Incremental Update", "coinbase.deribit.marketdataapi.sbe.v0.1.incrementalupdate", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Incremental update packet indicator (Bit 0)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.index_price = ProtoField.new("Index Price", "coinbase.deribit.marketdataapi.sbe.v0.1.indexprice", ftypes.DOUBLE, nil, nil, nil, "indexPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_id = ProtoField.new("Instrument Id", "coinbase.deribit.marketdataapi.sbe.v0.1.instrumentid", ftypes.INT64, nil, nil, nil, "instrumentId")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_liquidation = ProtoField.new("Is Liquidation", "coinbase.deribit.marketdataapi.sbe.v0.1.isliquidation", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002, "isLiquidation")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_perpetual = ProtoField.new("Is Perpetual", "coinbase.deribit.marketdataapi.sbe.v0.1.isperpetual", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000004, "isPerpetual")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_put_option = ProtoField.new("Is Put Option", "coinbase.deribit.marketdataapi.sbe.v0.1.isputoption", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002, "isPutOption")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_reversed = ProtoField.new("Is Reversed", "coinbase.deribit.marketdataapi.sbe.v0.1.isreversed", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001, "isReversed")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_sell = ProtoField.new("Is Sell", "coinbase.deribit.marketdataapi.sbe.v0.1.issell", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001, "isSell")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_size_0 = ProtoField.new("Large Tick Size 0", "coinbase.deribit.marketdataapi.sbe.v0.1.largeticksize0", ftypes.DOUBLE, nil, nil, nil, "largeTickSize0")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_size_1 = ProtoField.new("Large Tick Size 1", "coinbase.deribit.marketdataapi.sbe.v0.1.largeticksize1", ftypes.DOUBLE, nil, nil, nil, "largeTickSize1")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_threshold_0 = ProtoField.new("Large Tick Threshold 0", "coinbase.deribit.marketdataapi.sbe.v0.1.largetickthreshold0", ftypes.DOUBLE, nil, nil, nil, "largeTickThreshold0")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_threshold_1 = ProtoField.new("Large Tick Threshold 1", "coinbase.deribit.marketdataapi.sbe.v0.1.largetickthreshold1", ftypes.DOUBLE, nil, nil, nil, "largeTickThreshold1")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.logical_expiry = ProtoField.new("Logical Expiry", "coinbase.deribit.marketdataapi.sbe.v0.1.logicalexpiry", ftypes.STRING, nil, nil, nil, "InstrumentMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.maker_flags = ProtoField.new("Maker Flags", "coinbase.deribit.marketdataapi.sbe.v0.1.makerflags", ftypes.STRING, nil, nil, nil, "TradeFlags bit set")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.maker_order_id = ProtoField.new("Maker Order Id", "coinbase.deribit.marketdataapi.sbe.v0.1.makerorderid", ftypes.INT64, nil, nil, nil, "makerOrderId")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.mark_price = ProtoField.new("Mark Price", "coinbase.deribit.marketdataapi.sbe.v0.1.markprice", ftypes.DOUBLE, nil, nil, nil, "markPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.match_id = ProtoField.new("Match Id", "coinbase.deribit.marketdataapi.sbe.v0.1.matchid", ftypes.INT64, nil, nil, nil, "matchId")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.max_buy_price = ProtoField.new("Max Buy Price", "coinbase.deribit.marketdataapi.sbe.v0.1.maxbuyprice", ftypes.DOUBLE, nil, nil, nil, "maxBuyPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_count = ProtoField.new("Message Count", "coinbase.deribit.marketdataapi.sbe.v0.1.messagecount", ftypes.UINT16, nil, nil, nil, "Count of messages contained within the packet")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_count_short = ProtoField.new("Message Count Short", "coinbase.deribit.marketdataapi.sbe.v0.1.messagecountshort", ftypes.UINT8, nil, nil, nil, "messageCount")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_flags = ProtoField.new("Message Flags", "coinbase.deribit.marketdataapi.sbe.v0.1.messageflags", ftypes.STRING, nil, nil, nil, "Uint16 bit set carrying transaction boundary indicators")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_length = ProtoField.new("Message Length", "coinbase.deribit.marketdataapi.sbe.v0.1.messagelength", ftypes.UINT16, nil, nil, nil, "Length of the message including this header")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.min_sell_price = ProtoField.new("Min Sell Price", "coinbase.deribit.marketdataapi.sbe.v0.1.minsellprice", ftypes.DOUBLE, nil, nil, nil, "minSellPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.month = ProtoField.new("Month", "coinbase.deribit.marketdataapi.sbe.v0.1.month", ftypes.INT16)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.name = ProtoField.new("Name", "coinbase.deribit.marketdataapi.sbe.v0.1.name", ftypes.STRING)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.number_of_legs = ProtoField.new("Number Of Legs", "coinbase.deribit.marketdataapi.sbe.v0.1.numberoflegs", ftypes.UINT16, nil, nil, nil, "numberOfLegs")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.order_id = ProtoField.new("Order Id", "coinbase.deribit.marketdataapi.sbe.v0.1.orderid", ftypes.INT64, nil, nil, nil, "orderId")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.packet_reserved_bits = ProtoField.new("Packet Reserved Bits", "coinbase.deribit.marketdataapi.sbe.v0.1.packetreservedbits", ftypes.UINT16, nil, base.DEC, 0xFFF8, "Bits reserved for future use")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.packet_type = ProtoField.new("Packet Type", "coinbase.deribit.marketdataapi.sbe.v0.1.packettype", ftypes.STRING, nil, nil, nil, "Uint16 bit set carrying the packet type (INCREMENTAL_UPDATE / SNAPSHOT / RETRANSMIT)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.padding = ProtoField.new("Padding", "coinbase.deribit.marketdataapi.sbe.v0.1.padding", ftypes.BYTES, nil, nil, nil, "Alignment padding out to the message length")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.price = ProtoField.new("Price", "coinbase.deribit.marketdataapi.sbe.v0.1.price", ftypes.DOUBLE)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.quantity_exponent = ProtoField.new("Quantity Exponent", "coinbase.deribit.marketdataapi.sbe.v0.1.quantityexponent", ftypes.INT8, nil, nil, nil, "quantityExponent")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.quantity_mantissa = ProtoField.new("Quantity Mantissa", "coinbase.deribit.marketdataapi.sbe.v0.1.quantitymantissa", ftypes.INT64, nil, nil, nil, "quantityMantissa")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.quote_currency = ProtoField.new("Quote Currency", "coinbase.deribit.marketdataapi.sbe.v0.1.quotecurrency", ftypes.STRING, nil, nil, nil, "quoteCurrency")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reason = ProtoField.new("Reason", "coinbase.deribit.marketdataapi.sbe.v0.1.reason", ftypes.INT8)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reserved_3_to_32 = ProtoField.new("Reserved 3 To 32", "coinbase.deribit.marketdataapi.sbe.v0.1.reserved3to32", ftypes.UINT32, nil, base.DEC, 0xFFFFFFFC, "30 reserved bits")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reserved_4_to_32 = ProtoField.new("Reserved 4 To 32", "coinbase.deribit.marketdataapi.sbe.v0.1.reserved4to32", ftypes.UINT32, nil, base.DEC, 0xFFFFFFF8, "29 reserved bits")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reserved_bits = ProtoField.new("Reserved Bits", "coinbase.deribit.marketdataapi.sbe.v0.1.reservedbits", ftypes.UINT16, nil, base.DEC, 0xFFFC, "Bits reserved for future use")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retransmit = ProtoField.new("Retransmit", "coinbase.deribit.marketdataapi.sbe.v0.1.retransmit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Retransmit packet indicator (Bit 2)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retry_delay_nanos = ProtoField.new("Retry Delay Nanos", "coinbase.deribit.marketdataapi.sbe.v0.1.retrydelaynanos", ftypes.INT64, nil, nil, nil, "retryDelayNanos")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.schema_version = ProtoField.new("Schema Version", "coinbase.deribit.marketdataapi.sbe.v0.1.schemaversion", ftypes.UINT16)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.sending_time_utc = ProtoField.new("Sending Time", "coinbase.deribit.marketdataapi.sbe.v0.1.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC timestamp of when the packet was sent, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.sending_time = ProtoField.new("Sending Time", "coinbase.deribit.marketdataapi.sbe.v0.1.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC timestamp of when the packet was sent, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.seq_num = ProtoField.new("Seq Num", "coinbase.deribit.marketdataapi.sbe.v0.1.seqnum", ftypes.INT64, nil, nil, nil, "Sequence number of the first message in the packet")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.settlement_price = ProtoField.new("Settlement Price", "coinbase.deribit.marketdataapi.sbe.v0.1.settlementprice", ftypes.DOUBLE, nil, nil, nil, "settlementPrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.snapshot = ProtoField.new("Snapshot", "coinbase.deribit.marketdataapi.sbe.v0.1.snapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Snapshot packet indicator (Bit 1)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.start_of_transaction = ProtoField.new("Start Of Transaction", "coinbase.deribit.marketdataapi.sbe.v0.1.startoftransaction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Start of transaction indicator")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.status = ProtoField.new("Status", "coinbase.deribit.marketdataapi.sbe.v0.1.status", ftypes.INT8)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.strike_price = ProtoField.new("Strike Price", "coinbase.deribit.marketdataapi.sbe.v0.1.strikeprice", ftypes.DOUBLE, nil, nil, nil, "strikePrice")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.symbol = ProtoField.new("Symbol", "coinbase.deribit.marketdataapi.sbe.v0.1.symbol", ftypes.STRING)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.taker_flags = ProtoField.new("Taker Flags", "coinbase.deribit.marketdataapi.sbe.v0.1.takerflags", ftypes.STRING, nil, nil, nil, "TradeFlags bit set")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.taker_order_id = ProtoField.new("Taker Order Id", "coinbase.deribit.marketdataapi.sbe.v0.1.takerorderid", ftypes.INT64, nil, nil, nil, "takerOrderId")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.template_id = ProtoField.new("Template Id", "coinbase.deribit.marketdataapi.sbe.v0.1.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.tick_size = ProtoField.new("Tick Size", "coinbase.deribit.marketdataapi.sbe.v0.1.ticksize", ftypes.DOUBLE, nil, nil, nil, "tickSize")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.timestamp_utc = ProtoField.new("Timestamp", "coinbase.deribit.marketdataapi.sbe.v0.1.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.timestamp = ProtoField.new("Timestamp", "coinbase.deribit.marketdataapi.sbe.v0.1.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.total_filled_mantissa = ProtoField.new("Total Filled Mantissa", "coinbase.deribit.marketdataapi.sbe.v0.1.totalfilledmantissa", ftypes.INT64, nil, nil, nil, "totalFilledMantissa")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trading_status = ProtoField.new("Trading Status", "coinbase.deribit.marketdataapi.sbe.v0.1.tradingstatus", ftypes.INT8, nil, nil, nil, "tradingStatus")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.transact_time_utc = ProtoField.new("Transact Time", "coinbase.deribit.marketdataapi.sbe.v0.1.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC timestamp of when the transaction occurred, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.transact_time = ProtoField.new("Transact Time", "coinbase.deribit.marketdataapi.sbe.v0.1.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC timestamp of when the transaction occurred, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.type = ProtoField.new("Type", "coinbase.deribit.marketdataapi.sbe.v0.1.type", ftypes.INT8)
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.week_of_month = ProtoField.new("Week Of Month", "coinbase.deribit.marketdataapi.sbe.v0.1.weekofmonth", ftypes.INT16, nil, nil, nil, "weekOfMonth")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.year = ProtoField.new("Year", "coinbase.deribit.marketdataapi.sbe.v0.1.year", ftypes.INT16)

-- Coinbase Deribit MarketDataApi Sbe 0.1 Framing
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.md_message = ProtoField.new("Md Message", "coinbase.deribit.marketdataapi.sbe.v0.1.mdmessage", ftypes.STRING, nil, nil, nil, "Coinbase Deribit Market Data per-message wrapper — Md Message Header plus payload")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.md_message_header = ProtoField.new("Md Message Header", "coinbase.deribit.marketdataapi.sbe.v0.1.mdmessageheader", ftypes.STRING, nil, nil, nil, "Coinbase Deribit Market Data per-message header")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.packet = ProtoField.new("Packet", "coinbase.deribit.marketdataapi.sbe.v0.1.packet", ftypes.STRING, nil, nil, nil, "Coinbase Deribit Market Data Udp Packet")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.packet_header = ProtoField.new("Packet Header", "coinbase.deribit.marketdataapi.sbe.v0.1.packetheader", ftypes.STRING, nil, nil, nil, "Coinbase Deribit Market Data packet header — 24 bytes, common to all multicast channels")

-- Coinbase Deribit MarketDataApi 0.1 Application Messages
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.ask_delete_message = ProtoField.new("Ask Delete Message", "coinbase.deribit.marketdataapi.sbe.v0.1.askdeletemessage", ftypes.STRING, nil, nil, nil, "AskDeleteMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.ask_put_message = ProtoField.new("Ask Put Message", "coinbase.deribit.marketdataapi.sbe.v0.1.askputmessage", ftypes.STRING, nil, nil, nil, "AskPutMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.ask_qty_reduced_message = ProtoField.new("Ask Qty Reduced Message", "coinbase.deribit.marketdataapi.sbe.v0.1.askqtyreducedmessage", ftypes.STRING, nil, nil, nil, "AskQtyReducedMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.bid_delete_message = ProtoField.new("Bid Delete Message", "coinbase.deribit.marketdataapi.sbe.v0.1.biddeletemessage", ftypes.STRING, nil, nil, nil, "BidDeleteMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.bid_put_message = ProtoField.new("Bid Put Message", "coinbase.deribit.marketdataapi.sbe.v0.1.bidputmessage", ftypes.STRING, nil, nil, nil, "BidPutMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.bid_qty_reduced_message = ProtoField.new("Bid Qty Reduced Message", "coinbase.deribit.marketdataapi.sbe.v0.1.bidqtyreducedmessage", ftypes.STRING, nil, nil, nil, "BidQtyReducedMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.block_trade_message = ProtoField.new("Block Trade Message", "coinbase.deribit.marketdataapi.sbe.v0.1.blocktrademessage", ftypes.STRING, nil, nil, nil, "BlockTradeMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.end_of_cycle_message = ProtoField.new("End Of Cycle Message", "coinbase.deribit.marketdataapi.sbe.v0.1.endofcyclemessage", ftypes.STRING, nil, nil, nil, "EndOfCycleMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_info_message = ProtoField.new("Instrument Info Message", "coinbase.deribit.marketdataapi.sbe.v0.1.instrumentinfomessage", ftypes.STRING, nil, nil, nil, "InstrumentInfoMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_message = ProtoField.new("Instrument Message", "coinbase.deribit.marketdataapi.sbe.v0.1.instrumentmessage", ftypes.STRING, nil, nil, nil, "InstrumentMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_ref_message = ProtoField.new("Instrument Ref Message", "coinbase.deribit.marketdataapi.sbe.v0.1.instrumentrefmessage", ftypes.STRING, nil, nil, nil, "InstrumentRefMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retransmit_reject_message = ProtoField.new("Retransmit Reject Message", "coinbase.deribit.marketdataapi.sbe.v0.1.retransmitrejectmessage", ftypes.STRING, nil, nil, nil, "RetransmitRejectMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retransmit_request_message = ProtoField.new("Retransmit Request Message", "coinbase.deribit.marketdataapi.sbe.v0.1.retransmitrequestmessage", ftypes.STRING, nil, nil, nil, "RetransmitRequestMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.snapshot_header_message = ProtoField.new("Snapshot Header Message", "coinbase.deribit.marketdataapi.sbe.v0.1.snapshotheadermessage", ftypes.STRING, nil, nil, nil, "SnapshotHeaderMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.snapshot_trailer_message = ProtoField.new("Snapshot Trailer Message", "coinbase.deribit.marketdataapi.sbe.v0.1.snapshottrailermessage", ftypes.STRING, nil, nil, nil, "SnapshotTrailerMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trade_message = ProtoField.new("Trade Message", "coinbase.deribit.marketdataapi.sbe.v0.1.trademessage", ftypes.STRING, nil, nil, nil, "TradeMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trade_summary_message = ProtoField.new("Trade Summary Message", "coinbase.deribit.marketdataapi.sbe.v0.1.tradesummarymessage", ftypes.STRING, nil, nil, nil, "TradeSummaryMessage")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trading_status_update_message = ProtoField.new("Trading Status Update Message", "coinbase.deribit.marketdataapi.sbe.v0.1.tradingstatusupdatemessage", ftypes.STRING, nil, nil, nil, "TradingStatusUpdateMessage")

-- Coinbase Deribit MarketDataApi 0.1 Session Messages
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.empty_packet = ProtoField.new("Empty Packet", "coinbase.deribit.marketdataapi.sbe.v0.1.emptypacket", ftypes.BYTES, nil, nil, nil, "A packet header with no messages behind it, message count zero")

-- Coinbase Deribit MarketDataApi Sbe 0.1 Generated Fields
omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.md_message_index = ProtoField.new("Md Message Index", "coinbase.deribit.marketdataapi.sbe.v0.1.mdmessageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Coinbase Deribit MarketDataApi Sbe 0.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Coinbase Deribit MarketDataApi Sbe 0.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Coinbase Deribit MarketDataApi Sbe 0.1 Show Options
omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_application_messages then
    show.application_messages = omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_application_messages
  end
  if show.headers ~= omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_headers then
    show.headers = omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_headers
  end
  if show.structs ~= omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_structs then
    show.structs = omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_structs
  end
  if show.indexes ~= omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_indexes then
    show.indexes = omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.show_indexes
  end
  if coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format ~= omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.timestamp_format then
    coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format = omi_coinbase_deribit_marketdataapi_sbe_v0_1.prefs.timestamp_format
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
-- Coinbase Deribit MarketDataApi Sbe 0.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Active Instrument Count

coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count = {}

-- Size: Active Instrument Count
coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.size = 4

-- Parse: Active Instrument Count
coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.parse = TvbRange.le_int

-- Display: Active Instrument Count
coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.display = function(value)
  return "Active Instrument Count: "..value
end

-- Dissect: Active Instrument Count
coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.active_instrument_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Base Currency

coinbase_deribit_marketdataapi_sbe_v0_1.base_currency = {}

-- Size: Base Currency
coinbase_deribit_marketdataapi_sbe_v0_1.base_currency.size = 8

-- Display: Base Currency
coinbase_deribit_marketdataapi_sbe_v0_1.base_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Base Currency: No Value"
  end

  return "Base Currency: "..value
end

-- Dissect: Base Currency
coinbase_deribit_marketdataapi_sbe_v0_1.base_currency.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.base_currency.size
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

  local display = coinbase_deribit_marketdataapi_sbe_v0_1.base_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.base_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Base Increment

coinbase_deribit_marketdataapi_sbe_v0_1.base_increment = {}

-- Size: Base Increment
coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.size = 8

-- Parse: Base Increment
coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.parse = TvbRange.le_int64

-- Display: Base Increment
coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.display = function(value)
  return "Base Increment: "..value
end

-- Translate: Base Increment
coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Base Increment
coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.base_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Begin Seq Num

coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num = {}

-- Size: Begin Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.size = 8

-- Parse: Begin Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.parse = TvbRange.le_int64

-- Display: Begin Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Rfq Id

coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id = {}

-- Size: Block Rfq Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.size = 8

-- Parse: Block Rfq Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.parse = TvbRange.le_int64

-- Display: Block Rfq Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Block Rfq Id: No Value"
  end

  return "Block Rfq Id: "..value
end

-- Dissect: Block Rfq Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.block_rfq_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Trade Id

coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id = {}

-- Size: Block Trade Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.size = 8

-- Parse: Block Trade Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.parse = TvbRange.le_int64

-- Display: Block Trade Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.display = function(value)
  return "Block Trade Id: "..value
end

-- Dissect: Block Trade Id
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.block_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Channel identifier for the product / instrument set

coinbase_deribit_marketdataapi_sbe_v0_1.channel_id = {}

-- Size: Channel Id
coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.size = 4

-- Parse: Channel Id
coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.parse = TvbRange.le_int

-- Display: Channel Id
coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Creation Time

coinbase_deribit_marketdataapi_sbe_v0_1.creation_time = {}

-- Size: Creation Time
coinbase_deribit_marketdataapi_sbe_v0_1.creation_time.size = 8

-- Parse: Creation Time
coinbase_deribit_marketdataapi_sbe_v0_1.creation_time.parse = TvbRange.le_int64

-- Dissect: Creation Time
coinbase_deribit_marketdataapi_sbe_v0_1.creation_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.creation_time.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.creation_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.creation_time
  if coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format == 3 then field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.creation_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Creation Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Current Funding

coinbase_deribit_marketdataapi_sbe_v0_1.current_funding = {}

-- Size: Current Funding
coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.size = 8

-- Parse: Current Funding
coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.parse = TvbRange.le_float

-- Display: Current Funding
coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.display = function(value)
  return "Current Funding: "..value
end

-- Dissect: Current Funding
coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.current_funding, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day Of Month

coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month = {}

-- Size: Day Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.size = 2

-- Parse: Day Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.parse = TvbRange.le_int

-- Display: Day Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Day Of Month: No Value"
  end

  return "Day Of Month: "..value
end

-- Dissect: Day Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.day_of_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deepest Price

coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price = {}

-- Size: Deepest Price
coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.size = 8

-- Parse: Deepest Price
coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.parse = TvbRange.le_int64

-- Display: Deepest Price
coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.display = function(value)
  return "Deepest Price: "..value
end

-- Translate: Deepest Price
coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Deepest Price
coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.deepest_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery Price

coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price = {}

-- Size: Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.size = 8

-- Parse: Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.parse = TvbRange.le_int64

-- Display: Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Delivery Price: No Value"
  end

  return "Delivery Price: "..value
end

-- Translate: Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.delivery_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Details

coinbase_deribit_marketdataapi_sbe_v0_1.details = {}

-- Size: Details
coinbase_deribit_marketdataapi_sbe_v0_1.details.size = 40

-- Display: Details
coinbase_deribit_marketdataapi_sbe_v0_1.details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Details: No Value"
  end

  return "Details: "..value
end

-- Dissect: Details
coinbase_deribit_marketdataapi_sbe_v0_1.details.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.details.size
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

  local display = coinbase_deribit_marketdataapi_sbe_v0_1.details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Estimated Delivery Price

coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price = {}

-- Size: Estimated Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.size = 8

-- Parse: Estimated Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.parse = TvbRange.le_int64

-- Display: Estimated Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Estimated Delivery Price: No Value"
  end

  return "Estimated Delivery Price: "..value
end

-- Translate: Estimated Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Estimated Delivery Price
coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.estimated_delivery_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Time

coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time = {}

-- Size: Expiry Time
coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time.size = 8

-- Parse: Expiry Time
coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time.parse = TvbRange.le_int64

-- Dissect: Expiry Time
coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.expiry_time
  if coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format == 3 then field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.expiry_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Expiry Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Fill Price

coinbase_deribit_marketdataapi_sbe_v0_1.fill_price = {}

-- Size: Fill Price
coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.size = 8

-- Parse: Fill Price
coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.parse = TvbRange.le_int64

-- Display: Fill Price
coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Fill Price
coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.fill_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Qty Mantissa

coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa = {}

-- Size: Fill Qty Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.size = 8

-- Parse: Fill Qty Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.parse = TvbRange.le_int64

-- Display: Fill Qty Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.display = function(value)
  return "Fill Qty Mantissa: "..value
end

-- Dissect: Fill Qty Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.fill_qty_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Funding 8h

coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h = {}

-- Size: Funding 8h
coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.size = 8

-- Parse: Funding 8h
coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.parse = TvbRange.le_float

-- Display: Funding 8h
coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.display = function(value)
  return "Funding 8h: "..value
end

-- Dissect: Funding 8h
coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.funding_8h, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Implied Volatility

coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility = {}

-- Size: Implied Volatility
coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.size = 8

-- Parse: Implied Volatility
coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.parse = TvbRange.le_float

-- Display: Implied Volatility
coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.display = function(value)
  return "Implied Volatility: "..value
end

-- Dissect: Implied Volatility
coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.implied_volatility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Increment Seq Num

coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num = {}

-- Size: Increment Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.size = 8

-- Parse: Increment Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.parse = TvbRange.le_int64

-- Display: Increment Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.display = function(value)
  return "Increment Seq Num: "..value
end

-- Dissect: Increment Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.increment_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Incremental Seq Num

coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num = {}

-- Size: Incremental Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.size = 8

-- Parse: Incremental Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.parse = TvbRange.le_int64

-- Display: Incremental Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.display = function(value)
  return "Incremental Seq Num: "..value
end

-- Dissect: Incremental Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Incremental Timestamp

coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp = {}

-- Size: Incremental Timestamp
coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp.size = 8

-- Parse: Incremental Timestamp
coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp.parse = TvbRange.le_int64

-- Dissect: Incremental Timestamp
coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_timestamp
  if coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format == 3 then field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Index Price

coinbase_deribit_marketdataapi_sbe_v0_1.index_price = {}

-- Size: Index Price
coinbase_deribit_marketdataapi_sbe_v0_1.index_price.size = 8

-- Parse: Index Price
coinbase_deribit_marketdataapi_sbe_v0_1.index_price.parse = TvbRange.le_int64

-- Display: Index Price
coinbase_deribit_marketdataapi_sbe_v0_1.index_price.display = function(value)
  return "Index Price: "..value
end

-- Translate: Index Price
coinbase_deribit_marketdataapi_sbe_v0_1.index_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Index Price
coinbase_deribit_marketdataapi_sbe_v0_1.index_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.index_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.index_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.index_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.index_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.index_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id

coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id = {}

-- Size: Instrument Id
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size = 8

-- Parse: Instrument Id
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.parse = TvbRange.le_int64

-- Display: Instrument Id
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Large Tick Size 0

coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0 = {}

-- Size: Large Tick Size 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.size = 8

-- Parse: Large Tick Size 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.parse = TvbRange.le_int64

-- Display: Large Tick Size 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Large Tick Size 0: No Value"
  end

  return "Large Tick Size 0: "..value
end

-- Translate: Large Tick Size 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Large Tick Size 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_size_0, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Large Tick Size 1

coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1 = {}

-- Size: Large Tick Size 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.size = 8

-- Parse: Large Tick Size 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.parse = TvbRange.le_int64

-- Display: Large Tick Size 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Large Tick Size 1: No Value"
  end

  return "Large Tick Size 1: "..value
end

-- Translate: Large Tick Size 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Large Tick Size 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_size_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Large Tick Threshold 0

coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0 = {}

-- Size: Large Tick Threshold 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.size = 8

-- Parse: Large Tick Threshold 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.parse = TvbRange.le_int64

-- Display: Large Tick Threshold 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Large Tick Threshold 0: No Value"
  end

  return "Large Tick Threshold 0: "..value
end

-- Translate: Large Tick Threshold 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Large Tick Threshold 0
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_threshold_0, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Large Tick Threshold 1

coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1 = {}

-- Size: Large Tick Threshold 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.size = 8

-- Parse: Large Tick Threshold 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.parse = TvbRange.le_int64

-- Display: Large Tick Threshold 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Large Tick Threshold 1: No Value"
  end

  return "Large Tick Threshold 1: "..value
end

-- Translate: Large Tick Threshold 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Large Tick Threshold 1
coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.large_tick_threshold_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maker Order Id

coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id = {}

-- Size: Maker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.size = 8

-- Parse: Maker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.parse = TvbRange.le_int64

-- Display: Maker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Maker Order Id: No Value"
  end

  return "Maker Order Id: "..value
end

-- Dissect: Maker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.maker_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mark Price

coinbase_deribit_marketdataapi_sbe_v0_1.mark_price = {}

-- Size: Mark Price
coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.size = 8

-- Parse: Mark Price
coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.parse = TvbRange.le_int64

-- Display: Mark Price
coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.display = function(value)
  return "Mark Price: "..value
end

-- Translate: Mark Price
coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Mark Price
coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.mark_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id

coinbase_deribit_marketdataapi_sbe_v0_1.match_id = {}

-- Size: Match Id
coinbase_deribit_marketdataapi_sbe_v0_1.match_id.size = 8

-- Parse: Match Id
coinbase_deribit_marketdataapi_sbe_v0_1.match_id.parse = TvbRange.le_int64

-- Display: Match Id
coinbase_deribit_marketdataapi_sbe_v0_1.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
coinbase_deribit_marketdataapi_sbe_v0_1.match_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.match_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.match_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Buy Price

coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price = {}

-- Size: Max Buy Price
coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.size = 8

-- Parse: Max Buy Price
coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.parse = TvbRange.le_int64

-- Display: Max Buy Price
coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.display = function(value)
  return "Max Buy Price: "..value
end

-- Translate: Max Buy Price
coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Max Buy Price
coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.max_buy_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Count of messages contained within the packet

coinbase_deribit_marketdataapi_sbe_v0_1.message_count = {}

-- Size: Message Count
coinbase_deribit_marketdataapi_sbe_v0_1.message_count.size = 2

-- Parse: Message Count
coinbase_deribit_marketdataapi_sbe_v0_1.message_count.parse = TvbRange.le_uint

-- Display: Message Count
coinbase_deribit_marketdataapi_sbe_v0_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
coinbase_deribit_marketdataapi_sbe_v0_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.message_count.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.message_count.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count Short: messageCount

coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short = {}

-- Size: Message Count Short
coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.size = 1

-- Parse: Message Count Short
coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.parse = TvbRange.uint

-- Display: Message Count Short
coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.display = function(value)
  return "Message Count Short: "..value
end

-- Dissect: Message Count Short
coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_count_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of the message including this header

coinbase_deribit_marketdataapi_sbe_v0_1.message_length = {}

-- Size: Message Length
coinbase_deribit_marketdataapi_sbe_v0_1.message_length.size = 2

-- Parse: Message Length
coinbase_deribit_marketdataapi_sbe_v0_1.message_length.parse = TvbRange.le_uint

-- Display: Message Length
coinbase_deribit_marketdataapi_sbe_v0_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
coinbase_deribit_marketdataapi_sbe_v0_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.message_length.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.message_length.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Sell Price

coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price = {}

-- Size: Min Sell Price
coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.size = 8

-- Parse: Min Sell Price
coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.parse = TvbRange.le_int64

-- Display: Min Sell Price
coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.display = function(value)
  return "Min Sell Price: "..value
end

-- Translate: Min Sell Price
coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Min Sell Price
coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.min_sell_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month

coinbase_deribit_marketdataapi_sbe_v0_1.month = {}

-- Size: Month
coinbase_deribit_marketdataapi_sbe_v0_1.month.size = 2

-- Parse: Month
coinbase_deribit_marketdataapi_sbe_v0_1.month.parse = TvbRange.le_int

-- Display: Month
coinbase_deribit_marketdataapi_sbe_v0_1.month.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Month: No Value"
  end

  return "Month: "..value
end

-- Dissect: Month
coinbase_deribit_marketdataapi_sbe_v0_1.month.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.month.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.month.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Name

coinbase_deribit_marketdataapi_sbe_v0_1.name = {}

-- Size: Name
coinbase_deribit_marketdataapi_sbe_v0_1.name.size = 128

-- Display: Name
coinbase_deribit_marketdataapi_sbe_v0_1.name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Name: No Value"
  end

  return "Name: "..value
end

-- Dissect: Name
coinbase_deribit_marketdataapi_sbe_v0_1.name.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.name.size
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

  local display = coinbase_deribit_marketdataapi_sbe_v0_1.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs

coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs = {}

-- Size: Number Of Legs
coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.size = 2

-- Parse: Number Of Legs
coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.parse = TvbRange.le_uint

-- Display: Number Of Legs
coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

coinbase_deribit_marketdataapi_sbe_v0_1.order_id = {}

-- Size: Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size = 8

-- Parse: Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.order_id.parse = TvbRange.le_int64

-- Display: Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding: Alignment padding out to the message length

coinbase_deribit_marketdataapi_sbe_v0_1.padding = {}

-- Display: Padding
coinbase_deribit_marketdataapi_sbe_v0_1.padding.display = function(value)
  return "Padding: "..value
end

-- Dissect runtime sized field: Padding
coinbase_deribit_marketdataapi_sbe_v0_1.padding.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.padding.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.padding, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Price

coinbase_deribit_marketdataapi_sbe_v0_1.price = {}

-- Size: Price
coinbase_deribit_marketdataapi_sbe_v0_1.price.size = 8

-- Parse: Price
coinbase_deribit_marketdataapi_sbe_v0_1.price.parse = TvbRange.le_int64

-- Display: Price
coinbase_deribit_marketdataapi_sbe_v0_1.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
coinbase_deribit_marketdataapi_sbe_v0_1.price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Price
coinbase_deribit_marketdataapi_sbe_v0_1.price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Exponent

coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent = {}

-- Size: Quantity Exponent
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.size = 1

-- Parse: Quantity Exponent
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.parse = TvbRange.int

-- Display: Quantity Exponent
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.display = function(value)
  return "Quantity Exponent: "..value
end

-- Dissect: Quantity Exponent
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.quantity_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Mantissa

coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa = {}

-- Size: Quantity Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.size = 8

-- Parse: Quantity Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.parse = TvbRange.le_int64

-- Display: Quantity Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.display = function(value)
  return "Quantity Mantissa: "..value
end

-- Dissect: Quantity Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.quantity_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Currency

coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency = {}

-- Size: Quote Currency
coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency.size = 8

-- Display: Quote Currency
coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Currency: No Value"
  end

  return "Quote Currency: "..value
end

-- Dissect: Quote Currency
coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency.size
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

  local display = coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.quote_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason

coinbase_deribit_marketdataapi_sbe_v0_1.reason = {}

-- Size: Reason
coinbase_deribit_marketdataapi_sbe_v0_1.reason.size = 1

-- Parse: Reason
coinbase_deribit_marketdataapi_sbe_v0_1.reason.parse = TvbRange.int

-- Display: Reason
coinbase_deribit_marketdataapi_sbe_v0_1.reason.labels = {
  [1] = "Reason: Seq Too Low (1)",
  [2] = "Reason: Seq Too High (2)",
  [3] = "Reason: Rate Limit Exceeded (3)",
  [4] = "Reason: Other Error (4)",
}

coinbase_deribit_marketdataapi_sbe_v0_1.reason.display = function(value)
  return coinbase_deribit_marketdataapi_sbe_v0_1.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
coinbase_deribit_marketdataapi_sbe_v0_1.reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.reason.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retry Delay Nanos

coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos = {}

-- Size: Retry Delay Nanos
coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.size = 8

-- Parse: Retry Delay Nanos
coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.parse = TvbRange.le_int64

-- Display: Retry Delay Nanos
coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.display = function(value)
  return "Retry Delay Nanos: "..value
end

-- Dissect: Retry Delay Nanos
coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retry_delay_nanos, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Version

coinbase_deribit_marketdataapi_sbe_v0_1.schema_version = {}

-- Size: Schema Version
coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.size = 2

-- Parse: Schema Version
coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.parse = TvbRange.le_uint

-- Display: Schema Version
coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.display = function(value)
  return "Schema Version: "..value
end

-- Dissect: Schema Version
coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.schema_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: UTC timestamp of when the packet was sent, nanoseconds since Unix epoch (January
-- 1st, 1970, 00:00:00 GMT)

coinbase_deribit_marketdataapi_sbe_v0_1.sending_time = {}

-- Size: Sending Time
coinbase_deribit_marketdataapi_sbe_v0_1.sending_time.size = 8

-- Parse: Sending Time
coinbase_deribit_marketdataapi_sbe_v0_1.sending_time.parse = TvbRange.le_int64

-- Dissect: Sending Time
coinbase_deribit_marketdataapi_sbe_v0_1.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.sending_time.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.sending_time
  if coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format == 3 then field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: Sequence number of the first message in the packet

coinbase_deribit_marketdataapi_sbe_v0_1.seq_num = {}

-- Size: Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.size = 8

-- Parse: Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.parse = TvbRange.le_int64

-- Display: Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price

coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price = {}

-- Size: Settlement Price
coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.size = 8

-- Parse: Settlement Price
coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Settlement Price: No Value"
  end

  return "Settlement Price: "..value
end

-- Translate: Settlement Price
coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Settlement Price
coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status

coinbase_deribit_marketdataapi_sbe_v0_1.status = {}

-- Size: Status
coinbase_deribit_marketdataapi_sbe_v0_1.status.size = 1

-- Parse: Status
coinbase_deribit_marketdataapi_sbe_v0_1.status.parse = TvbRange.int

-- Display: Status
coinbase_deribit_marketdataapi_sbe_v0_1.status.labels = {
  [0] = "Status: Open (0)",
  [1] = "Status: Inactive (1)",
  [2] = "Status: Settlement (2)",
  [3] = "Status: Delivered (3)",
  [4] = "Status: Locked (4)",
  [5] = "Status: Halted (5)",
}

coinbase_deribit_marketdataapi_sbe_v0_1.status.display = function(value)
  return coinbase_deribit_marketdataapi_sbe_v0_1.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
coinbase_deribit_marketdataapi_sbe_v0_1.status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.status.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.status.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

coinbase_deribit_marketdataapi_sbe_v0_1.strike_price = {}

-- Size: Strike Price
coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.size = 8

-- Parse: Strike Price
coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Strike Price
coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

coinbase_deribit_marketdataapi_sbe_v0_1.symbol = {}

-- Size: Symbol
coinbase_deribit_marketdataapi_sbe_v0_1.symbol.size = 64

-- Display: Symbol
coinbase_deribit_marketdataapi_sbe_v0_1.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
coinbase_deribit_marketdataapi_sbe_v0_1.symbol.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.symbol.size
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

  local display = coinbase_deribit_marketdataapi_sbe_v0_1.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Taker Order Id

coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id = {}

-- Size: Taker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.size = 8

-- Parse: Taker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.parse = TvbRange.le_int64

-- Display: Taker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.display = function(value)
  return "Taker Order Id: "..value
end

-- Dissect: Taker Order Id
coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.taker_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

coinbase_deribit_marketdataapi_sbe_v0_1.template_id = {}

-- Size: Template Id
coinbase_deribit_marketdataapi_sbe_v0_1.template_id.size = 2

-- Parse: Template Id
coinbase_deribit_marketdataapi_sbe_v0_1.template_id.parse = TvbRange.le_uint

-- Display: Template Id
coinbase_deribit_marketdataapi_sbe_v0_1.template_id.labels = {
  [10] = "Template Id: Instrument Message (10)",
  [12] = "Template Id: Trading Status Update Message (12)",
  [13] = "Template Id: Instrument Info Message (13)",
  [14] = "Template Id: Instrument Ref Message (14)",
  [20] = "Template Id: Bid Put Message (20)",
  [21] = "Template Id: Ask Put Message (21)",
  [22] = "Template Id: Bid Qty Reduced Message (22)",
  [23] = "Template Id: Ask Qty Reduced Message (23)",
  [24] = "Template Id: Bid Delete Message (24)",
  [25] = "Template Id: Ask Delete Message (25)",
  [30] = "Template Id: Trade Summary Message (30)",
  [31] = "Template Id: Trade Message (31)",
  [33] = "Template Id: Block Trade Message (33)",
  [100] = "Template Id: Snapshot Header Message (100)",
  [101] = "Template Id: Snapshot Trailer Message (101)",
  [119] = "Template Id: End Of Cycle Message (119)",
  [200] = "Template Id: Retransmit Request Message (200)",
  [202] = "Template Id: Retransmit Reject Message (202)",
}

coinbase_deribit_marketdataapi_sbe_v0_1.template_id.display = function(value)
  return coinbase_deribit_marketdataapi_sbe_v0_1.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
coinbase_deribit_marketdataapi_sbe_v0_1.template_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.template_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.template_id.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size

coinbase_deribit_marketdataapi_sbe_v0_1.tick_size = {}

-- Size: Tick Size
coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.size = 8

-- Parse: Tick Size
coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.parse = TvbRange.le_int64

-- Display: Tick Size
coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Translate: Tick Size
coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Tick Size
coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.parse(range)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.translate(raw)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

coinbase_deribit_marketdataapi_sbe_v0_1.timestamp = {}

-- Size: Timestamp
coinbase_deribit_marketdataapi_sbe_v0_1.timestamp.size = 8

-- Parse: Timestamp
coinbase_deribit_marketdataapi_sbe_v0_1.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
coinbase_deribit_marketdataapi_sbe_v0_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.timestamp.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.timestamp
  if coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format == 3 then field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Filled Mantissa

coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa = {}

-- Size: Total Filled Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.size = 8

-- Parse: Total Filled Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.parse = TvbRange.le_int64

-- Display: Total Filled Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.display = function(value)
  return "Total Filled Mantissa: "..value
end

-- Dissect: Total Filled Mantissa
coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.total_filled_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

coinbase_deribit_marketdataapi_sbe_v0_1.trading_status = {}

-- Size: Trading Status
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.size = 1

-- Parse: Trading Status
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.parse = TvbRange.int

-- Display: Trading Status
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.labels = {
  [0] = "Trading Status: Open (0)",
  [1] = "Trading Status: Inactive (1)",
  [2] = "Trading Status: Settlement (2)",
  [3] = "Trading Status: Delivered (3)",
  [4] = "Trading Status: Locked (4)",
  [5] = "Trading Status: Halted (5)",
}

coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.display = function(value)
  return coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: UTC timestamp of when the transaction occurred, nanoseconds since Unix epoch
-- (January 1st, 1970, 00:00:00 GMT)

coinbase_deribit_marketdataapi_sbe_v0_1.transact_time = {}

-- Size: Transact Time
coinbase_deribit_marketdataapi_sbe_v0_1.transact_time.size = 8

-- Parse: Transact Time
coinbase_deribit_marketdataapi_sbe_v0_1.transact_time.parse = TvbRange.le_int64

-- Dissect: Transact Time
coinbase_deribit_marketdataapi_sbe_v0_1.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.transact_time.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.transact_time
  if coinbase_deribit_marketdataapi_sbe_v0_1.timestamp_format == 3 then field = omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.transact_time_utc end

  if value == Int64(0x00000000, 0x00000000) then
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
-- Type

coinbase_deribit_marketdataapi_sbe_v0_1.type = {}

-- Size: Type
coinbase_deribit_marketdataapi_sbe_v0_1.type.size = 1

-- Parse: Type
coinbase_deribit_marketdataapi_sbe_v0_1.type.parse = TvbRange.int

-- Display: Type
coinbase_deribit_marketdataapi_sbe_v0_1.type.labels = {
  [0] = "Type: Perp Future (0)",
  [1] = "Type: Option (1)",
  [2] = "Type: Spot (2)",
  [3] = "Type: Future Combo (3)",
  [4] = "Type: Option Combo (4)",
  [5] = "Type: Dated Future (5)",
}

coinbase_deribit_marketdataapi_sbe_v0_1.type.display = function(value)
  return coinbase_deribit_marketdataapi_sbe_v0_1.type.labels[value] or "Type: Unknown("..value..")"
end

-- Dissect: Type
coinbase_deribit_marketdataapi_sbe_v0_1.type.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.type.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.type.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Week Of Month

coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month = {}

-- Size: Week Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.size = 2

-- Parse: Week Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.parse = TvbRange.le_int

-- Display: Week Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Week Of Month: No Value"
  end

  return "Week Of Month: "..value
end

-- Dissect: Week Of Month
coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.week_of_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year

coinbase_deribit_marketdataapi_sbe_v0_1.year = {}

-- Size: Year
coinbase_deribit_marketdataapi_sbe_v0_1.year.size = 2

-- Parse: Year
coinbase_deribit_marketdataapi_sbe_v0_1.year.parse = TvbRange.le_int

-- Display: Year
coinbase_deribit_marketdataapi_sbe_v0_1.year.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Year: No Value"
  end

  return "Year: "..value
end

-- Dissect: Year
coinbase_deribit_marketdataapi_sbe_v0_1.year.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_marketdataapi_sbe_v0_1.year.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.year.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.year, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Coinbase Deribit MarketDataApi Sbe 0.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Retransmit Reject Message

coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message = {}

-- Size: Retransmit Reject Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.details.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.reason.size

-- Display: Retransmit Reject Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Reject Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Retry Delay Nanos: int64
  index, retry_delay_nanos = coinbase_deribit_marketdataapi_sbe_v0_1.retry_delay_nanos.dissect(buffer, index, packet, parent)

  -- Details: char40
  index, details = coinbase_deribit_marketdataapi_sbe_v0_1.details.dissect(buffer, index, packet, parent)

  -- Reason: RetransmitRejectReason
  index, reason = coinbase_deribit_marketdataapi_sbe_v0_1.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmit Reject Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retransmit_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmit Request Message

coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message = {}

-- Size: Retransmit Request Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.size

-- Display: Retransmit Request Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Request Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: int64
  index, begin_seq_num = coinbase_deribit_marketdataapi_sbe_v0_1.begin_seq_num.dissect(buffer, index, packet, parent)

  -- Message Count Short: uint8
  index, message_count_short = coinbase_deribit_marketdataapi_sbe_v0_1.message_count_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmit Request Message
coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retransmit_request_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Cycle Message

coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message = {}

-- Size: End Of Cycle Message
coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.size

-- Display: End Of Cycle Message
coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Cycle Message
coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Active Instrument Count: int32
  index, active_instrument_count = coinbase_deribit_marketdataapi_sbe_v0_1.active_instrument_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Cycle Message
coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.end_of_cycle_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Trailer Message

coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message = {}

-- Size: Snapshot Trailer Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.timestamp.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.size

-- Display: Snapshot Trailer Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Trailer Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_marketdataapi_sbe_v0_1.timestamp.dissect(buffer, index, packet, parent)

  -- Increment Seq Num: int64
  index, increment_seq_num = coinbase_deribit_marketdataapi_sbe_v0_1.increment_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Trailer Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.snapshot_trailer_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Header Message

coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message = {}

-- Size: Snapshot Header Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.size

-- Display: Snapshot Header Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Header Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Incremental Timestamp: TimestampNanos
  index, incremental_timestamp = coinbase_deribit_marketdataapi_sbe_v0_1.incremental_timestamp.dissect(buffer, index, packet, parent)

  -- Incremental Seq Num: int64
  index, incremental_seq_num = coinbase_deribit_marketdataapi_sbe_v0_1.incremental_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Header Message
coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.snapshot_header_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Taker Flags: TradeFlags bit set

coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags = {}

-- Size: Taker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.size = 4

-- Parse: Taker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.parse = TvbRange.le_uint

-- Display: Taker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Sell flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Is Sell"
  end
  -- Is Is Liquidation flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Is Liquidation"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Taker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.bits = function(range, value, packet, parent)

  -- Is Sell: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_sell, range, value)

  -- Is Liquidation: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_liquidation, range, value)

  -- Reserved 3 To 32: 30 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reserved_3_to_32, range, value)
end

-- Dissect: Taker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.taker_flags, range, display)

  if show.structs then
    coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Block Trade Message

coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message = {}

-- Size: Block Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.match_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.index_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.size

-- Display: Block Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Id: int64
  index, match_id = coinbase_deribit_marketdataapi_sbe_v0_1.match_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Block Trade Id: int64
  index, block_trade_id = coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_id.dissect(buffer, index, packet, parent)

  -- Block Rfq Id: int64
  index, block_rfq_id = coinbase_deribit_marketdataapi_sbe_v0_1.block_rfq_id.dissect(buffer, index, packet, parent)

  -- Fill Qty Mantissa: QuantityMantissa
  index, fill_qty_mantissa = coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.dissect(buffer, index, packet, parent)

  -- Mark Price: Price9
  index, mark_price = coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.dissect(buffer, index, packet, parent)

  -- Index Price: Price9
  index, index_price = coinbase_deribit_marketdataapi_sbe_v0_1.index_price.dissect(buffer, index, packet, parent)

  -- Implied Volatility: double
  index, implied_volatility = coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.dissect(buffer, index, packet, parent)

  -- Taker Flags: Struct of 3 fields
  index, taker_flags = coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.dissect(buffer, index, packet, parent)

  -- Number Of Legs: uint16
  index, number_of_legs = coinbase_deribit_marketdataapi_sbe_v0_1.number_of_legs.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.block_trade_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Maker Flags: TradeFlags bit set

coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags = {}

-- Size: Maker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.size = 4

-- Parse: Maker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.parse = TvbRange.le_uint

-- Display: Maker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Sell flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Is Sell"
  end
  -- Is Is Liquidation flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Is Liquidation"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Maker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.bits = function(range, value, packet, parent)

  -- Is Sell: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_sell, range, value)

  -- Is Liquidation: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_liquidation, range, value)

  -- Reserved 3 To 32: 30 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reserved_3_to_32, range, value)
end

-- Dissect: Maker Flags
coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.maker_flags, range, display)

  if show.structs then
    coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message

coinbase_deribit_marketdataapi_sbe_v0_1.trade_message = {}

-- Size: Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.match_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.size

-- Display: Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Id: int64
  index, match_id = coinbase_deribit_marketdataapi_sbe_v0_1.match_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Maker Order Id: int64
  index, maker_order_id = coinbase_deribit_marketdataapi_sbe_v0_1.maker_order_id.dissect(buffer, index, packet, parent)

  -- Fill Qty Mantissa: QuantityMantissa
  index, fill_qty_mantissa = coinbase_deribit_marketdataapi_sbe_v0_1.fill_qty_mantissa.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_marketdataapi_sbe_v0_1.fill_price.dissect(buffer, index, packet, parent)

  -- Maker Flags: Struct of 3 fields
  index, maker_flags = coinbase_deribit_marketdataapi_sbe_v0_1.maker_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trade_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Summary Message

coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message = {}

-- Size: Trade Summary Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.index_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.size

-- Display: Trade Summary Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Summary Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Taker Order Id: int64
  index, taker_order_id = coinbase_deribit_marketdataapi_sbe_v0_1.taker_order_id.dissect(buffer, index, packet, parent)

  -- Total Filled Mantissa: QuantityMantissa
  index, total_filled_mantissa = coinbase_deribit_marketdataapi_sbe_v0_1.total_filled_mantissa.dissect(buffer, index, packet, parent)

  -- Deepest Price: Price9
  index, deepest_price = coinbase_deribit_marketdataapi_sbe_v0_1.deepest_price.dissect(buffer, index, packet, parent)

  -- Mark Price: Price9
  index, mark_price = coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.dissect(buffer, index, packet, parent)

  -- Index Price: Price9
  index, index_price = coinbase_deribit_marketdataapi_sbe_v0_1.index_price.dissect(buffer, index, packet, parent)

  -- Implied Volatility: double
  index, implied_volatility = coinbase_deribit_marketdataapi_sbe_v0_1.implied_volatility.dissect(buffer, index, packet, parent)

  -- Taker Flags: Struct of 3 fields
  index, taker_flags = coinbase_deribit_marketdataapi_sbe_v0_1.taker_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Summary Message
coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trade_summary_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ask Delete Message

coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message = {}

-- Size: Ask Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size

-- Display: Ask Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ask Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: int64
  index, order_id = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ask Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.ask_delete_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bid Delete Message

coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message = {}

-- Size: Bid Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size

-- Display: Bid Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: int64
  index, order_id = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid Delete Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.bid_delete_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ask Qty Reduced Message

coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message = {}

-- Size: Ask Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.size

-- Display: Ask Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ask Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: int64
  index, order_id = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Quantity Mantissa: QuantityMantissa
  index, quantity_mantissa = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ask Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.ask_qty_reduced_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bid Qty Reduced Message

coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message = {}

-- Size: Bid Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.size

-- Display: Bid Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: int64
  index, order_id = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Quantity Mantissa: QuantityMantissa
  index, quantity_mantissa = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid Qty Reduced Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.bid_qty_reduced_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ask Put Message

coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message = {}

-- Size: Ask Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.price.size

-- Display: Ask Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ask Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: int64
  index, order_id = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Quantity Mantissa: QuantityMantissa
  index, quantity_mantissa = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_marketdataapi_sbe_v0_1.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ask Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.ask_put_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bid Put Message

coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message = {}

-- Size: Bid Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.order_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.price.size

-- Display: Bid Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: int64
  index, order_id = coinbase_deribit_marketdataapi_sbe_v0_1.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Quantity Mantissa: QuantityMantissa
  index, quantity_mantissa = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_mantissa.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_marketdataapi_sbe_v0_1.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid Put Message
coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.bid_put_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Ref Message

coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message = {}

-- Size: Instrument Ref Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.size

-- Display: Instrument Ref Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Ref Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Current Funding: double
  index, current_funding = coinbase_deribit_marketdataapi_sbe_v0_1.current_funding.dissect(buffer, index, packet, parent)

  -- Funding 8h: double
  index, funding_8h = coinbase_deribit_marketdataapi_sbe_v0_1.funding_8h.dissect(buffer, index, packet, parent)

  -- Estimated Delivery Price: Price9
  index, estimated_delivery_price = coinbase_deribit_marketdataapi_sbe_v0_1.estimated_delivery_price.dissect(buffer, index, packet, parent)

  -- Delivery Price: Price9
  index, delivery_price = coinbase_deribit_marketdataapi_sbe_v0_1.delivery_price.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price9
  index, settlement_price = coinbase_deribit_marketdataapi_sbe_v0_1.settlement_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Ref Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_ref_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Info Message

coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message = {}

-- Size: Instrument Info Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.index_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.size

-- Display: Instrument Info Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Min Sell Price: Price9
  index, min_sell_price = coinbase_deribit_marketdataapi_sbe_v0_1.min_sell_price.dissect(buffer, index, packet, parent)

  -- Max Buy Price: Price9
  index, max_buy_price = coinbase_deribit_marketdataapi_sbe_v0_1.max_buy_price.dissect(buffer, index, packet, parent)

  -- Index Price: Price9
  index, index_price = coinbase_deribit_marketdataapi_sbe_v0_1.index_price.dissect(buffer, index, packet, parent)

  -- Mark Price: Price9
  index, mark_price = coinbase_deribit_marketdataapi_sbe_v0_1.mark_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_info_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Update Message

coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message = {}

-- Size: Trading Status Update Message
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.size

-- Display: Trading Status Update Message
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Update Message
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading Status: InstrumentStatus
  index, trading_status = coinbase_deribit_marketdataapi_sbe_v0_1.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Update Message
coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.trading_status_update_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flags: InstrumentFlags bit set

coinbase_deribit_marketdataapi_sbe_v0_1.flags = {}

-- Size: Flags
coinbase_deribit_marketdataapi_sbe_v0_1.flags.size = 4

-- Parse: Flags
coinbase_deribit_marketdataapi_sbe_v0_1.flags.parse = TvbRange.le_uint

-- Display: Flags
coinbase_deribit_marketdataapi_sbe_v0_1.flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Reversed flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Is Reversed"
  end
  -- Is Is Put Option flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Is Put Option"
  end
  -- Is Is Perpetual flag set?
  if bit.band(value, 0x00000004) ~= 0 then
    flags[#flags + 1] = "Is Perpetual"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags
coinbase_deribit_marketdataapi_sbe_v0_1.flags.bits = function(range, value, packet, parent)

  -- Is Reversed: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_reversed, range, value)

  -- Is Put Option: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_put_option, range, value)

  -- Is Perpetual: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.is_perpetual, range, value)

  -- Reserved 4 To 32: 29 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reserved_4_to_32, range, value)
end

-- Dissect: Flags
coinbase_deribit_marketdataapi_sbe_v0_1.flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_marketdataapi_sbe_v0_1.flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.flags.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.flags, range, display)

  if show.structs then
    coinbase_deribit_marketdataapi_sbe_v0_1.flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Logical Expiry: InstrumentMessage

coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry = {}

-- Size: Logical Expiry
coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.year.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.month.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.size

-- Display: Logical Expiry
coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.display = function(packet, parent, year, month, day, week)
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
coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: int16
  index, year = coinbase_deribit_marketdataapi_sbe_v0_1.year.dissect(buffer, index, packet, parent)

  -- Month: int16
  index, month = coinbase_deribit_marketdataapi_sbe_v0_1.month.dissect(buffer, index, packet, parent)

  -- Week Of Month: int16
  index, week_of_month = coinbase_deribit_marketdataapi_sbe_v0_1.week_of_month.dissect(buffer, index, packet, parent)

  -- Day Of Month: int16
  index, day_of_month = coinbase_deribit_marketdataapi_sbe_v0_1.day_of_month.dissect(buffer, index, packet, parent)

  return index, year, month, day_of_month, week_of_month
end

-- Dissect: Logical Expiry
coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.logical_expiry, buffer(offset, 0))
    local index, year, month, day, week = coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Message

coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message = {}

-- Size: Instrument Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.symbol.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.name.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.base_currency.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.creation_time.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.flags.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.type.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.status.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.size

-- Display: Instrument Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int64
  index, instrument_id = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_id.dissect(buffer, index, packet, parent)

  -- Symbol: char64
  index, symbol = coinbase_deribit_marketdataapi_sbe_v0_1.symbol.dissect(buffer, index, packet, parent)

  -- Name: char128
  index, name = coinbase_deribit_marketdataapi_sbe_v0_1.name.dissect(buffer, index, packet, parent)

  -- Base Currency: char8
  index, base_currency = coinbase_deribit_marketdataapi_sbe_v0_1.base_currency.dissect(buffer, index, packet, parent)

  -- Quote Currency: char8
  index, quote_currency = coinbase_deribit_marketdataapi_sbe_v0_1.quote_currency.dissect(buffer, index, packet, parent)

  -- Base Increment: Price9
  index, base_increment = coinbase_deribit_marketdataapi_sbe_v0_1.base_increment.dissect(buffer, index, packet, parent)

  -- Tick Size: Price9
  index, tick_size = coinbase_deribit_marketdataapi_sbe_v0_1.tick_size.dissect(buffer, index, packet, parent)

  -- Strike Price: Price9
  index, strike_price = coinbase_deribit_marketdataapi_sbe_v0_1.strike_price.dissect(buffer, index, packet, parent)

  -- Large Tick Size 0: Price9
  index, large_tick_size_0 = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_0.dissect(buffer, index, packet, parent)

  -- Large Tick Threshold 0: Price9
  index, large_tick_threshold_0 = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_0.dissect(buffer, index, packet, parent)

  -- Large Tick Size 1: Price9
  index, large_tick_size_1 = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_size_1.dissect(buffer, index, packet, parent)

  -- Large Tick Threshold 1: Price9
  index, large_tick_threshold_1 = coinbase_deribit_marketdataapi_sbe_v0_1.large_tick_threshold_1.dissect(buffer, index, packet, parent)

  -- Creation Time: TimestampNanos
  index, creation_time = coinbase_deribit_marketdataapi_sbe_v0_1.creation_time.dissect(buffer, index, packet, parent)

  -- Expiry Time: TimestampNanos
  index, expiry_time = coinbase_deribit_marketdataapi_sbe_v0_1.expiry_time.dissect(buffer, index, packet, parent)

  -- Logical Expiry: Struct of 4 fields
  index, logical_expiry = coinbase_deribit_marketdataapi_sbe_v0_1.logical_expiry.dissect(buffer, index, packet, parent)

  -- Flags: Struct of 4 fields
  index, flags = coinbase_deribit_marketdataapi_sbe_v0_1.flags.dissect(buffer, index, packet, parent)

  -- Type: InstrumentType
  index, type = coinbase_deribit_marketdataapi_sbe_v0_1.type.dissect(buffer, index, packet, parent)

  -- Status: InstrumentStatus
  index, status = coinbase_deribit_marketdataapi_sbe_v0_1.status.dissect(buffer, index, packet, parent)

  -- Quantity Exponent: int8
  index, quantity_exponent = coinbase_deribit_marketdataapi_sbe_v0_1.quantity_exponent.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Message
coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.instrument_message, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

coinbase_deribit_marketdataapi_sbe_v0_1.payload = {}

-- Dispatch: Payload
coinbase_deribit_marketdataapi_sbe_v0_1.payload.dispatch = {
  [10] = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_message.dissect,
  [12] = coinbase_deribit_marketdataapi_sbe_v0_1.trading_status_update_message.dissect,
  [13] = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_info_message.dissect,
  [14] = coinbase_deribit_marketdataapi_sbe_v0_1.instrument_ref_message.dissect,
  [20] = coinbase_deribit_marketdataapi_sbe_v0_1.bid_put_message.dissect,
  [21] = coinbase_deribit_marketdataapi_sbe_v0_1.ask_put_message.dissect,
  [22] = coinbase_deribit_marketdataapi_sbe_v0_1.bid_qty_reduced_message.dissect,
  [23] = coinbase_deribit_marketdataapi_sbe_v0_1.ask_qty_reduced_message.dissect,
  [24] = coinbase_deribit_marketdataapi_sbe_v0_1.bid_delete_message.dissect,
  [25] = coinbase_deribit_marketdataapi_sbe_v0_1.ask_delete_message.dissect,
  [30] = coinbase_deribit_marketdataapi_sbe_v0_1.trade_summary_message.dissect,
  [31] = coinbase_deribit_marketdataapi_sbe_v0_1.trade_message.dissect,
  [33] = coinbase_deribit_marketdataapi_sbe_v0_1.block_trade_message.dissect,
  [100] = coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_header_message.dissect,
  [101] = coinbase_deribit_marketdataapi_sbe_v0_1.snapshot_trailer_message.dissect,
  [119] = coinbase_deribit_marketdataapi_sbe_v0_1.end_of_cycle_message.dissect,
  [200] = coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_request_message.dissect,
  [202] = coinbase_deribit_marketdataapi_sbe_v0_1.retransmit_reject_message.dissect,
}

-- Dissect: Payload
coinbase_deribit_marketdataapi_sbe_v0_1.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = coinbase_deribit_marketdataapi_sbe_v0_1.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Flags: Uint16 bit set carrying transaction boundary indicators

coinbase_deribit_marketdataapi_sbe_v0_1.message_flags = {}

-- Size: Message Flags
coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.size = 2

-- Parse: Message Flags
coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.parse = TvbRange.le_uint

-- Display: Message Flags
coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Start Of Transaction flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Start Of Transaction"
  end
  -- Is End Of Transaction flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "End Of Transaction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Message Flags
coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.bits = function(range, value, packet, parent)

  -- Start Of Transaction: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.start_of_transaction, range, value)

  -- End Of Transaction: 1 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.end_of_transaction, range, value)

  -- Reserved Bits: 14 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.reserved_bits, range, value)
end

-- Dissect: Message Flags
coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.message_flags, range, display)

  if show.structs then
    coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Md Message Header: Coinbase Deribit Market Data per-message header

coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header = {}

-- Size: Md Message Header
coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.message_length.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.template_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.transact_time.size

-- Display: Md Message Header
coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Message Header
coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: uint16
  index, message_length = coinbase_deribit_marketdataapi_sbe_v0_1.message_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = coinbase_deribit_marketdataapi_sbe_v0_1.template_id.dissect(buffer, index, packet, parent)

  -- Schema Version: uint16
  index, schema_version = coinbase_deribit_marketdataapi_sbe_v0_1.schema_version.dissect(buffer, index, packet, parent)

  -- Message Flags: Struct of 3 fields
  index, message_flags = coinbase_deribit_marketdataapi_sbe_v0_1.message_flags.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = coinbase_deribit_marketdataapi_sbe_v0_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Message Header
coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.md_message_header, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Message: Coinbase Deribit Market Data per-message wrapper — Md Message Header plus payload

coinbase_deribit_marketdataapi_sbe_v0_1.md_message = {}

-- Read runtime size of: Md Message
coinbase_deribit_marketdataapi_sbe_v0_1.md_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):le_uint()

  return message_length
end

-- Display: Md Message
coinbase_deribit_marketdataapi_sbe_v0_1.md_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Message
coinbase_deribit_marketdataapi_sbe_v0_1.md_message.fields = function(buffer, offset, packet, parent, size_of_md_message, md_message_index)
  local index = offset

  -- Implicit Md Message Index
  if md_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.md_message_index, md_message_index)
    tree.set_generated(iteration)
  end

  -- Md Message Header: Struct of 5 fields
  index, md_message_header = coinbase_deribit_marketdataapi_sbe_v0_1.md_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 14, 2):le_uint()

  -- Payload: Runtime Type with 18 branches
  index = coinbase_deribit_marketdataapi_sbe_v0_1.payload.dissect(buffer, index, packet, parent, template_id)

  -- Runtime optional field: Padding
  local padding = nil

  local padding_exists = message_length - (index - offset) > 0

  if padding_exists then

    -- Runtime Size Of: Padding
    local size_of_padding = message_length - (index - offset)

    -- Padding: 0 Byte
    index, padding = coinbase_deribit_marketdataapi_sbe_v0_1.padding.dissect(buffer, index, packet, parent, size_of_padding)
  end

  return index
end

-- Dissect: Md Message
coinbase_deribit_marketdataapi_sbe_v0_1.md_message.dissect = function(buffer, offset, packet, parent, size_of_md_message, md_message_index)
  local size_of_md_message = coinbase_deribit_marketdataapi_sbe_v0_1.md_message.size(buffer, offset)
  local index = offset + size_of_md_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.md_message, buffer(offset, 0))
    local current = coinbase_deribit_marketdataapi_sbe_v0_1.md_message.fields(buffer, offset, packet, parent, size_of_md_message, md_message_index)
    tree.set_len(parent, size_of_md_message)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.md_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    coinbase_deribit_marketdataapi_sbe_v0_1.md_message.fields(buffer, offset, packet, parent, size_of_md_message, md_message_index)

    return index
  end
end

-- ***********************************************************************
-- Empty Packet: A packet header with no messages behind it, message count zero

coinbase_deribit_marketdataapi_sbe_v0_1.empty_packet = {}

-- Display: Empty Packet
coinbase_deribit_marketdataapi_sbe_v0_1.empty_packet.display = function(packet, parent, length)
  return "Empty Packet"
end


-- Dissect: Empty Packet
coinbase_deribit_marketdataapi_sbe_v0_1.empty_packet.dissect = function(buffer, offset, packet, parent)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.empty_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Md Messages: Branch

coinbase_deribit_marketdataapi_sbe_v0_1.md_messages = {}

-- Dispatch: Md Messages
coinbase_deribit_marketdataapi_sbe_v0_1.md_messages.dispatch = {
  [0] = coinbase_deribit_marketdataapi_sbe_v0_1.empty_packet.dissect,
}

-- Dissect: Md Messages
coinbase_deribit_marketdataapi_sbe_v0_1.md_messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = coinbase_deribit_marketdataapi_sbe_v0_1.md_messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Md Message
  for md_message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):le_uint()

    -- Md Message: Struct of 3 fields
    offset = coinbase_deribit_marketdataapi_sbe_v0_1.md_message.dissect(buffer, offset, packet, parent, size_of_md_message, md_message_index)
  end
end

-- ***********************************************************************
-- Packet Type: Uint16 bit set carrying the packet type (INCREMENTAL_UPDATE / SNAPSHOT / RETRANSMIT)

coinbase_deribit_marketdataapi_sbe_v0_1.packet_type = {}

-- Size: Packet Type
coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.size = 2

-- Parse: Packet Type
coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.parse = TvbRange.le_uint

-- Display: Packet Type
coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Incremental Update flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Incremental Update"
  end
  -- Is Snapshot flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Snapshot"
  end
  -- Is Retransmit flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Retransmit"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Type
coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.bits = function(range, value, packet, parent)

  -- Incremental Update: choice
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.incremental_update, range, value)

  -- Snapshot: choice
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.snapshot, range, value)

  -- Retransmit: choice
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.retransmit, range, value)

  -- Packet Reserved Bits: 13 Bit
  tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.packet_reserved_bits, range, value)
end

-- Dissect: Packet Type
coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.parse(range)
  local display = coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.packet_type, range, display)

  if show.structs then
    coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Packet Header: Coinbase Deribit Market Data packet header — 24 bytes, common to all multicast
-- channels

coinbase_deribit_marketdataapi_sbe_v0_1.packet_header = {}

-- Size: Packet Header
coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.size =
  coinbase_deribit_marketdataapi_sbe_v0_1.sending_time.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.size + 
  coinbase_deribit_marketdataapi_sbe_v0_1.message_count.size

-- Display: Packet Header
coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: int64
  index, sending_time = coinbase_deribit_marketdataapi_sbe_v0_1.sending_time.dissect(buffer, index, packet, parent)

  -- Seq Num: int64
  index, seq_num = coinbase_deribit_marketdataapi_sbe_v0_1.seq_num.dissect(buffer, index, packet, parent)

  -- Channel Id: int32
  index, channel_id = coinbase_deribit_marketdataapi_sbe_v0_1.channel_id.dissect(buffer, index, packet, parent)

  -- Packet Type: Struct of 4 fields
  index, packet_type = coinbase_deribit_marketdataapi_sbe_v0_1.packet_type.dissect(buffer, index, packet, parent)

  -- Message Count: uint16
  index, message_count = coinbase_deribit_marketdataapi_sbe_v0_1.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1.fields.packet_header, buffer(offset, 0))
    local index = coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Coinbase Deribit Market Data Udp Packet

coinbase_deribit_marketdataapi_sbe_v0_1.packet = {}

-- Verify required size of Udp packet
coinbase_deribit_marketdataapi_sbe_v0_1.packet.requiredsize = function(buffer)
  return buffer:len() >= coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.size
end

-- Dissect Packet
coinbase_deribit_marketdataapi_sbe_v0_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = coinbase_deribit_marketdataapi_sbe_v0_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):le_uint()

  -- Md Messages: Runtime Type with 2 branches
  index = coinbase_deribit_marketdataapi_sbe_v0_1.md_messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_coinbase_deribit_marketdataapi_sbe_v0_1.init()
end

-- Dissector for Coinbase Deribit MarketDataApi Sbe 0.1
function omi_coinbase_deribit_marketdataapi_sbe_v0_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_coinbase_deribit_marketdataapi_sbe_v0_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_coinbase_deribit_marketdataapi_sbe_v0_1, buffer(), omi_coinbase_deribit_marketdataapi_sbe_v0_1.description, "("..buffer:len().." Bytes)")
  return coinbase_deribit_marketdataapi_sbe_v0_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Coinbase Deribit MarketDataApi Sbe 0.1 (Udp)
local function omi_coinbase_deribit_marketdataapi_sbe_v0_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not coinbase_deribit_marketdataapi_sbe_v0_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_coinbase_deribit_marketdataapi_sbe_v0_1
  omi_coinbase_deribit_marketdataapi_sbe_v0_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Coinbase Deribit MarketDataApi Sbe 0.1
omi_coinbase_deribit_marketdataapi_sbe_v0_1:register_heuristic("udp", omi_coinbase_deribit_marketdataapi_sbe_v0_1_udp_heuristic)

-- Register Coinbase Deribit MarketDataApi Sbe 0.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_coinbase_deribit_marketdataapi_sbe_v0_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Coinbase
--   Version: 0.1
--   Date: Friday, September 5, 2025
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
