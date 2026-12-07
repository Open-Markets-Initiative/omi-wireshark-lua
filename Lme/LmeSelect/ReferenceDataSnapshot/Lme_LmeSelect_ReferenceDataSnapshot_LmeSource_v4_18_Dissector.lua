-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Protocol
local omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18 = Proto("Omi.Lme.LmeSelect.ReferenceDataSnapshot.LmeSource.v4.18", "Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18")

-- Protocol table
local lme_lmeselect_referencedatasnapshot_lmesource_v4_18 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Fields
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.cfi_code = ProtoField.new("Cfi Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.cficode", ftypes.STRING, nil, nil, nil, "The instrument classification code.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.closing_price = ProtoField.new("Closing Price", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.closingprice", ftypes.DOUBLE, nil, nil, nil, "Closing, final, trade price for the current day, in implicit six decimal place format.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_code = ProtoField.new("Contract Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.contractcode", ftypes.STRING, nil, nil, nil, "A unique code to identify the contract.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_price_type = ProtoField.new("Contract Price Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.contractpricetype", ftypes.STRING, nil, nil, nil, "Price for futures, premium or volatility for options. The specification names this field PriceType; it is qualified here because the Reference Price message gives a PriceType of its own carrying a different set of values.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_type = ProtoField.new("Contract Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.contracttype", ftypes.STRING, nil, nil, nil, "Constant contract type.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.exercise_style = ProtoField.new("Exercise Style", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.exercisestyle", ftypes.INT8, nil, nil, nil, "Exercise Style. Null for futures.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.expiry_date = ProtoField.new("Expiry Date", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.expirydate", ftypes.UINT32, nil, nil, nil, "The expiry date for this tradable instrument, as YYYYMMDD.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.filler = ProtoField.new("Filler", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.filler", ftypes.STRING, nil, nil, nil, "Filler aligning the sequence number to a four byte boundary")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.first_trading_date = ProtoField.new("First Trading Date", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.firsttradingdate", ftypes.UINT32, nil, nil, nil, "First Trading Date, as YYYYMMDD.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.isin = ProtoField.new("Isin", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.isin", ftypes.STRING, nil, nil, nil, "ISIN Code. Space if not applicable.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.last_seq_num = ProtoField.new("Last Seq Num", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.lastseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number in the real-time channel with which the refresh is synchronised.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.last_trading_date = ProtoField.new("Last Trading Date", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.lasttradingdate", ftypes.UINT32, nil, nil, nil, "Last Trading Date, as YYYYMMDD.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_buy_sell = ProtoField.new("Leg Buy Sell", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.legbuysell", ftypes.STRING, nil, nil, nil, "Leg direction.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_delta_hedge_price = ProtoField.new("Leg Delta Hedge Price", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.legdeltahedgeprice", ftypes.DOUBLE, nil, nil, nil, "Underlying price for a futures leg in a delta hedge custom strategy, null otherwise. Implicit six decimal place format.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_number = ProtoField.new("Leg Number", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.legnumber", ftypes.UINT32, nil, nil, nil, "An identifier for each leg in the strategy, starting from one and incrementing by one for each leg.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_ratio = ProtoField.new("Leg Ratio", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.legratio", ftypes.DOUBLE, nil, nil, nil, "Leg ratio of the strategy leg, in implicit three decimal place format. Where the strategy type code is nine it represents the delta value for each delta hedge leg.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_tradable_instrument_id = ProtoField.new("Leg Tradable Instrument Id", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.legtradableinstrumentid", ftypes.UINT64, nil, nil, nil, "TradableInstrumentID of the strategy leg.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.linked_tradable_instrument_id = ProtoField.new("Linked Tradable Instrument Id", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.linkedtradableinstrumentid", ftypes.UINT64, nil, nil, nil, "The TradableInstrumentID of the linked tradable instrument.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lot_size = ProtoField.new("Lot Size", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.lotsize", ftypes.UINT64, nil, nil, nil, "The lot size for this tradable instrument.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lot_size_type = ProtoField.new("Lot Size Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.lotsizetype", ftypes.STRING, nil, nil, nil, "Lot Size Type.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lot_unit = ProtoField.new("Lot Unit", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.lotunit", ftypes.STRING, nil, nil, nil, "Lot Unit.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lower_price_limit = ProtoField.new("Lower Price Limit", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.lowerpricelimit", ftypes.DOUBLE, nil, nil, nil, "Lower price limit for the outright tradable instrument for the current trading day, in implicit six decimal place format.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.market_code = ProtoField.new("Market Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.marketcode", ftypes.STRING, nil, nil, nil, "Market Code.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.market_segment_code = ProtoField.new("Market Segment Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.marketsegmentcode", ftypes.STRING, nil, nil, nil, "A string identifier for the individual market segment to which the outright belongs.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.merged_tradable_instrument_id = ProtoField.new("Merged Tradable Instrument Id", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.mergedtradableinstrumentid", ftypes.UINT64, nil, nil, nil, "The TradableInstrumentID of the merged tradable instrument. Null means no merged tradable instrument.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.msg_count = ProtoField.new("Msg Count", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.msgcount", ftypes.UINT8, nil, nil, nil, "Number of messages included in the packet")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.msg_size = ProtoField.new("Msg Size", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.msgsize", ftypes.UINT16, nil, nil, nil, "Message length, including this field")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.msg_type = ProtoField.new("Msg Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.msgtype", ftypes.UINT16, nil, nil, nil, "Type of message, selecting the payload that follows the message header")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.name = ProtoField.new("Name", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.name", ftypes.STRING, nil, nil, nil, "Name of the contract.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.new_seq_no = ProtoField.new("New Seq No", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.newseqno", ftypes.UINT32, nil, nil, nil, "New sequence number. Always set to 1.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.open_price = ProtoField.new("Open Price", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.openprice", ftypes.DOUBLE, nil, nil, nil, "Opening trade price for the current day, in implicit six decimal place format.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.option_type = ProtoField.new("Option Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.optiontype", ftypes.STRING, nil, nil, nil, "For option tradable instruments, the type of option.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.pkt_size = ProtoField.new("Pkt Size", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.pktsize", ftypes.UINT16, nil, nil, nil, "Size of the packet, including this field")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.price_code = ProtoField.new("Price Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.pricecode", ftypes.STRING, nil, nil, nil, "A code to represent the Trade at Reference or Trade at Settlement price code.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.product_code = ProtoField.new("Product Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.productcode", ftypes.STRING, nil, nil, nil, "Product code.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.prompt_date_label = ProtoField.new("Prompt Date Label", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.promptdatelabel", ftypes.STRING, nil, nil, nil, "Prompt Date Label.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.prompt_type = ProtoField.new("Prompt Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.prompttype", ftypes.STRING, nil, nil, nil, "Identifies whether the prompt is single or a range.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.send_time_utc = ProtoField.new("Send Time", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC timestamp for the time this packet was sent, in nanoseconds since epoch, provided to the nearest microsecond")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.send_time = ProtoField.new("Send Time", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC timestamp for the time this packet was sent, in nanoseconds since epoch, provided to the nearest microsecond")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.seq_num = ProtoField.new("Seq Num", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.seqnum", ftypes.UINT32, nil, nil, nil, "Sequence number of the first message in the packet")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.settlement_pricing_method = ProtoField.new("Settlement Pricing Method", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.settlementpricingmethod", ftypes.STRING, nil, nil, nil, "Settlement Pricing Method.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.settlement_type = ProtoField.new("Settlement Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.settlementtype", ftypes.STRING, nil, nil, nil, "Settlement Type.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_leg_count = ProtoField.new("Strategy Leg Count", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.strategylegcount", ftypes.UINT32, nil, nil, nil, "Number of legs of this strategy instrument.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_legs = ProtoField.new("Strategy Legs", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.strategylegs", ftypes.STRING, nil, nil, nil, "One leg of a strategy tradable instrument definition")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_type_code = ProtoField.new("Strategy Type Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.strategytypecode", ftypes.UINT32, nil, nil, nil, "Strategy Type.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strike_price = ProtoField.new("Strike Price", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.strikeprice", ftypes.DOUBLE, nil, nil, nil, "The strike price for this tradable instrument, in implicit six decimal place format. Null for futures.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.tick_size_id = ProtoField.new("Tick Size Id", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.ticksizeid", ftypes.UINT32, nil, nil, nil, "Tick Size ID.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.time_of_event_utc = ProtoField.new("Time Of Event", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.timeofevent.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time LMEselect computed or derived the designated price.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.time_of_event = ProtoField.new("Time Of Event", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.timeofevent", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time LMEselect computed or derived the designated price.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.tradable_instrument_id = ProtoField.new("Tradable Instrument Id", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.tradableinstrumentid", ftypes.UINT64, nil, nil, nil, "The id of the security for which trades in this tradable instrument are held.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trade_high = ProtoField.new("Trade High", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.tradehigh", ftypes.DOUBLE, nil, nil, nil, "Highest trade price for the current day, in implicit six decimal place format.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trade_low = ProtoField.new("Trade Low", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.tradelow", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price for the current day, in implicit six decimal place format.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trading_currency = ProtoField.new("Trading Currency", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.tradingcurrency", ftypes.STRING, nil, nil, nil, "The currency code according to ISO 4217.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trading_venue = ProtoField.new("Trading Venue", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.tradingvenue", ftypes.STRING, nil, nil, nil, "Trading venue.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.transaction_time_utc = ProtoField.new("Transaction Time", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time at which the price limits were created.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.transaction_time = ProtoField.new("Transaction Time", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time at which the price limits were created.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.underlying_contract_code = ProtoField.new("Underlying Contract Code", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.underlyingcontractcode", ftypes.STRING, nil, nil, nil, "Reference to the underlying contract.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.underlying_type = ProtoField.new("Underlying Type", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.underlyingtype", ftypes.STRING, nil, nil, nil, "Underlying Type.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.upper_price_limit = ProtoField.new("Upper Price Limit", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.upperpricelimit", ftypes.DOUBLE, nil, nil, nil, "Upper price limit for the outright tradable instrument for the current trading day, in implicit six decimal place format.")

-- Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Framing
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.message = ProtoField.new("Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.message", ftypes.STRING, nil, nil, nil, "LMEsource application messages carried by this packet; a message is never fragmented across packets")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.message_header = ProtoField.new("Message Header", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.messageheader", ftypes.STRING, nil, nil, nil, "LMEsource message header, giving the size of the message and its type")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.packet = ProtoField.new("Packet", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.packet", ftypes.STRING, nil, nil, nil, "LMEsource multicast packet, a packet header followed by Msg Count complete messages")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.packet_header = ProtoField.new("Packet Header", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.packetheader", ftypes.STRING, nil, nil, nil, "LMEsource packet header, giving the packet size, the number of messages it carries, the sequence number of the first of them and the time the packet was sent")

-- Lme LmeSelect ReferenceDataSnapshot 4.18 Application Messages
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_definition_message = ProtoField.new("Contract Definition Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.contractdefinitionmessage", ftypes.STRING, nil, nil, nil, "Published for a new contract prior to its first trading date, to enable participants to configure risk management parameters before the contract becomes tradable.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.outright_definition_message = ProtoField.new("Outright Definition Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.outrightdefinitionmessage", ftypes.STRING, nil, nil, nil, "Describes individual outright tradable instruments available from LMEsource.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.price_limits_message = ProtoField.new("Price Limits Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.pricelimitsmessage", ftypes.STRING, nil, nil, nil, "Describes the upper and lower price limits for an outright tradable instrument. Where Daily Price Limits are enabled for a contract they are published for electronic tradable instruments, and the same limits also apply to non-electronic tradable instruments.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.refresh_complete_message = ProtoField.new("Refresh Complete Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.refreshcompletemessage", ftypes.STRING, nil, nil, nil, "Published to mark the end of a refresh cycle.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.sequence_reset_message = ProtoField.new("Sequence Reset Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.sequenceresetmessage", ftypes.STRING, nil, nil, nil, "Sent on each multicast channel at start of day, and intraday in case of a disaster recovery. The client must ignore the sequence number of the Sequence Reset message itself and set the next expected sequence number to NewSeqNo, clear all cached data for all instruments and subscribe to the refresh channels to receive the current state of the market.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_definition_message = ProtoField.new("Strategy Definition Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.strategydefinitionmessage", ftypes.STRING, nil, nil, nil, "Describes individual strategy tradable instruments available from LMEsource.")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trade_statistics_end_of_day_message = ProtoField.new("Trade Statistics End Of Day Message", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.tradestatisticsendofdaymessage", ftypes.STRING, nil, nil, nil, "Generated when the market moves to the Post-Trade session for instruments that have traded. LMEsource publishes the LMEselect Opening and Closing Prices, LMEselect Trading High and LMEselect Trading Low for all contracts that have traded during the day. Off book trades resulting from Cross Order execution are not used in the calculation.")

-- Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Generated Fields
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.message_index = ProtoField.new("Message Index", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.messageindex", ftypes.UINT16)
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_legs_index = ProtoField.new("Strategy Legs Index", "lme.lmeselect.referencedatasnapshot.lmesource.v4.18.strategylegsindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.indexes = true

-- Register Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Show Options
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_application_messages then
    show.application_messages = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_application_messages
  end
  if show.headers ~= omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_headers then
    show.headers = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_headers
  end
  if show.repeating_groups ~= omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_repeating_groups then
    show.repeating_groups = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_repeating_groups
  end
  if show.structs ~= omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_structs then
    show.structs = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_structs
  end
  if show.indexes ~= omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_indexes then
    show.indexes = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.show_indexes
  end
  if lme_lmeselect_referencedatasnapshot_lmesource_v4_18.timestamp_format ~= omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.timestamp_format then
    lme_lmeselect_referencedatasnapshot_lmesource_v4_18.timestamp_format = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prefs.timestamp_format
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


-----------------------------------------------------------------------
-- Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Cfi Code: The instrument classification code.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code = {}

-- Size: Cfi Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code.size = 6

-- Display: Cfi Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Code: No Value"
  end

  return "Cfi Code: "..value
end

-- Dissect: Cfi Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Cfi Code: No Value"
  end

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.cfi_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price: Closing, final, trade price for the current day, in implicit six decimal place
-- format.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price = {}

-- Size: Closing Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.size = 8

-- Parse: Closing Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.parse = TvbRange.le_int64

-- Display: Closing Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Closing Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Code: A unique code to identify the contract.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code = {}

-- Size: Contract Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.size = 12

-- Display: Contract Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.display = function(value)
  return "Contract Code: "..value
end

-- Dissect: Contract Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Price Type: Price for futures, premium or volatility for options. The specification
-- names this field PriceType; it is qualified here because the Reference Price message gives a
-- PriceType of its own carrying a different set of values.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type = {}

-- Size: Contract Price Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.size = 1

-- Parse: Contract Price Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.parse = TvbRange.string

-- Display: Contract Price Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.display = function(value)
  if value == "P" then
    return "Contract Price Type: Premium (P)"
  end
  if value == "V" then
    return "Contract Price Type: Volatility (V)"
  end
  if value == " " then
    return "Contract Price Type: Futures (<whitespace>)"
  end

  return "Contract Price Type: Unknown("..value..")"
end

-- Dissect: Contract Price Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Type: Constant contract type.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type = {}

-- Size: Contract Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.size = 1

-- Parse: Contract Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.parse = TvbRange.string

-- Display: Contract Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.labels = {
  ["F"] = "Contract Type: Future (F)",
  ["O"] = "Contract Type: Option (O)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.labels[value] or "Contract Type: Unknown("..value..")"
end

-- Dissect: Contract Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Style: Exercise Style. Null for futures.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style = {}

-- Size: Exercise Style
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.size = 1

-- Parse: Exercise Style
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.parse = TvbRange.int

-- Display: Exercise Style
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.display = function(value)
  if value == 0 then
    return "Exercise Style: European (0)"
  end
  if value == 1 then
    return "Exercise Style: American (1)"
  end
  if value == 2 then
    return "Exercise Style: Asian (2)"
  end
  if value == -128 then
    return "Exercise Style: No Value"
  end

  return "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Date: The expiry date for this tradable instrument, as YYYYMMDD.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date = {}

-- Size: Expiry Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.size = 4

-- Parse: Expiry Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.parse = TvbRange.le_uint

-- Display: Expiry Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Expiry Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiry Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiry Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.expiry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler: Filler aligning the sequence number to a four byte boundary

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler = {}

-- Size: Filler
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.size = 1

-- Parse: Filler
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.parse = TvbRange.string

-- Display: Filler
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Trading Date: First Trading Date, as YYYYMMDD.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date = {}

-- Size: First Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.size = 4

-- Parse: First Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.parse = TvbRange.le_uint

-- Display: First Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("First Trading Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: First Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.first_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN Code. Space if not applicable.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin = {}

-- Size: Isin
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin.size = 12

-- Display: Isin
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin: No Value"
  end

  return "Isin: "..value
end

-- Dissect: Isin
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin: No Value"
  end

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Seq Num: Sequence number in the real-time channel with which the refresh is synchronised.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num = {}

-- Size: Last Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.size = 4

-- Parse: Last Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trading Date: Last Trading Date, as YYYYMMDD.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date = {}

-- Size: Last Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.size = 4

-- Parse: Last Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.parse = TvbRange.le_uint

-- Display: Last Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Last Trading Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Last Trading Date
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.last_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Buy Sell: Leg direction.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell = {}

-- Size: Leg Buy Sell
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.size = 1

-- Parse: Leg Buy Sell
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.parse = TvbRange.string

-- Display: Leg Buy Sell
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.labels = {
  ["B"] = "Leg Buy Sell: Buy (B)",
  ["S"] = "Leg Buy Sell: Sell (S)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.labels[value] or "Leg Buy Sell: Unknown("..value..")"
end

-- Dissect: Leg Buy Sell
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_buy_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Delta Hedge Price: Underlying price for a futures leg in a delta hedge custom strategy, null
-- otherwise. Implicit six decimal place format.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price = {}

-- Size: Leg Delta Hedge Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.size = 8

-- Parse: Leg Delta Hedge Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.parse = TvbRange.le_int64

-- Display: Leg Delta Hedge Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Leg Delta Hedge Price: No Value"
  end

  return "Leg Delta Hedge Price: "..value
end

-- Translate: Leg Delta Hedge Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Leg Delta Hedge Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_delta_hedge_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Number: An identifier for each leg in the strategy, starting from one and incrementing by one
-- for each leg.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number = {}

-- Size: Leg Number
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.size = 4

-- Parse: Leg Number
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.parse = TvbRange.le_uint

-- Display: Leg Number
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.display = function(value)
  return "Leg Number: "..value
end

-- Dissect: Leg Number
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Leg ratio of the strategy leg, in implicit three decimal place format. Where the
-- strategy type code is nine it represents the delta value for each delta hedge leg.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio = {}

-- Size: Leg Ratio
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.size = 8

-- Parse: Leg Ratio
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.parse = TvbRange.le_uint64

-- Display: Leg Ratio
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Translate: Leg Ratio
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.translate = function(raw)
  return raw:tonumber()/1000
end

-- Dissect: Leg Ratio
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Tradable Instrument Id: TradableInstrumentID of the strategy leg.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id = {}

-- Size: Leg Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.size = 8

-- Parse: Leg Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.parse = TvbRange.le_uint64

-- Display: Leg Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.display = function(value)
  return "Leg Tradable Instrument Id: "..value
end

-- Dissect: Leg Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.leg_tradable_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Linked Tradable Instrument Id: The TradableInstrumentID of the linked tradable instrument.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id = {}

-- Size: Linked Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.size = 8

-- Parse: Linked Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.parse = TvbRange.le_uint64

-- Display: Linked Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.display = function(value)
  return "Linked Tradable Instrument Id: "..value
end

-- Dissect: Linked Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.linked_tradable_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: The lot size for this tradable instrument.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size = {}

-- Size: Lot Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.size = 8

-- Parse: Lot Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.parse = TvbRange.le_uint64

-- Display: Lot Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size Type: Lot Size Type.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type = {}

-- Size: Lot Size Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.size = 1

-- Parse: Lot Size Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.parse = TvbRange.string

-- Display: Lot Size Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.labels = {
  ["S"] = "Lot Size Type: Standard (S)",
  ["M"] = "Lot Size Type: Mini (M)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.labels[value] or "Lot Size Type: Unknown("..value..")"
end

-- Dissect: Lot Size Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lot_size_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Unit: Lot Unit.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit = {}

-- Size: Lot Unit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit.size = 20

-- Display: Lot Unit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit.display = function(value)
  return "Lot Unit: "..value
end

-- Dissect: Lot Unit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lot_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Limit: Lower price limit for the outright tradable instrument for the current trading
-- day, in implicit six decimal place format.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit = {}

-- Size: Lower Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.size = 8

-- Parse: Lower Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.parse = TvbRange.le_int64

-- Display: Lower Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.display = function(value)
  return "Lower Price Limit: "..value
end

-- Translate: Lower Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Lower Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.lower_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Code: Market Code.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code = {}

-- Size: Market Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.size = 4

-- Display: Market Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.labels = {
  ["LME"] = "Market Code: The Base Metals Market (LME)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.labels[value] or "Market Code: Unknown("..value..")"
end

-- Dissect: Market Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Code: A string identifier for the individual market segment to which the outright
-- belongs.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code = {}

-- Size: Market Segment Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.size = 12

-- Display: Market Segment Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.display = function(value)
  return "Market Segment Code: "..value
end

-- Dissect: Market Segment Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.market_segment_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Merged Tradable Instrument Id: The TradableInstrumentID of the merged tradable instrument. Null
-- means no merged tradable instrument.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id = {}

-- Size: Merged Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.size = 8

-- Parse: Merged Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.parse = TvbRange.le_uint64

-- Display: Merged Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Merged Tradable Instrument Id: No Value"
  end

  return "Merged Tradable Instrument Id: "..value
end

-- Dissect: Merged Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.merged_tradable_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Count: Number of messages included in the packet

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count = {}

-- Size: Msg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.size = 1

-- Parse: Msg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.parse = TvbRange.uint

-- Display: Msg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.display = function(value)
  return "Msg Count: "..value
end

-- Dissect: Msg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.msg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Size: Message length, including this field

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size = {}

-- Size: Msg Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.size = 2

-- Parse: Msg Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.parse = TvbRange.le_uint

-- Display: Msg Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.display = function(value)
  return "Msg Size: "..value
end

-- Dissect: Msg Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.msg_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Type: Type of message, selecting the payload that follows the message header

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type = {}

-- Size: Msg Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.size = 2

-- Parse: Msg Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.parse = TvbRange.le_uint

-- Display: Msg Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.labels = {
  [100] = "Msg Type: Sequence Reset Message (100)",
  [300] = "Msg Type: Contract Definition Message (300)",
  [301] = "Msg Type: Outright Definition Message (301)",
  [302] = "Msg Type: Strategy Definition Message (302)",
  [305] = "Msg Type: Price Limits Message (305)",
  [351] = "Msg Type: Trade Statistics End Of Day Message (351)",
  [203] = "Msg Type: Refresh Complete Message (203)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Name: Name of the contract.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name = {}

-- Size: Name
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name.size = 64

-- Display: Name
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Seq No: New sequence number. Always set to 1.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no = {}

-- Size: New Seq No
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.size = 4

-- Parse: New Seq No
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.parse = TvbRange.le_uint

-- Display: New Seq No
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.display = function(value)
  return "New Seq No: "..value
end

-- Dissect: New Seq No
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.new_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: Opening trade price for the current day, in implicit six decimal place format.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price = {}

-- Size: Open Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.size = 8

-- Parse: Open Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.parse = TvbRange.le_int64

-- Display: Open Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Open Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: For option tradable instruments, the type of option.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type = {}

-- Size: Option Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.size = 1

-- Display: Option Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.labels = {
  ["C"] = "Option Type: Call (C)",
  ["P"] = "Option Type: Put (P)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Option Type: No Value"
  end

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pkt Size: Size of the packet, including this field

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size = {}

-- Size: Pkt Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.size = 2

-- Parse: Pkt Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.pkt_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Code: A code to represent the Trade at Reference or Trade at Settlement price code.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code = {}

-- Size: Price Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.size = 2

-- Display: Price Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Price Code: No Value"
  end

  return "Price Code: "..value
end

-- Dissect: Price Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Price Code: No Value"
  end

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.price_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Code: Product code.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code = {}

-- Size: Product Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.size = 2

-- Display: Product Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.display = function(value)
  return "Product Code: "..value
end

-- Dissect: Product Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.product_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prompt Date Label: Prompt Date Label.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label = {}

-- Size: Prompt Date Label
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label.size = 6

-- Display: Prompt Date Label
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Prompt Date Label: No Value"
  end

  return "Prompt Date Label: "..value
end

-- Dissect: Prompt Date Label
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Prompt Date Label: No Value"
  end

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.prompt_date_label, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prompt Type: Identifies whether the prompt is single or a range.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type = {}

-- Size: Prompt Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.size = 1

-- Display: Prompt Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.labels = {
  ["S"] = "Prompt Type: Single (S)",
  ["R"] = "Prompt Type: Rolling (R)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.labels[value] or "Prompt Type: Unknown("..value..")"
end

-- Dissect: Prompt Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Prompt Type: No Value"
  end

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.prompt_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time: UTC timestamp for the time this packet was sent, in nanoseconds since epoch, provided
-- to the nearest microsecond

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time = {}

-- Size: Send Time
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time.size = 8

-- Parse: Send Time
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.send_time
  if lme_lmeselect_referencedatasnapshot_lmesource_v4_18.timestamp_format == 3 then field = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: Sequence number of the first message in the packet

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num = {}

-- Size: Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.size = 4

-- Parse: Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Pricing Method: Settlement Pricing Method.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method = {}

-- Size: Settlement Pricing Method
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.size = 1

-- Parse: Settlement Pricing Method
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.parse = TvbRange.string

-- Display: Settlement Pricing Method
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.labels = {
  ["D"] = "Settlement Pricing Method: Daily (D)",
  ["M"] = "Settlement Pricing Method: Monthly Average (M)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.labels[value] or "Settlement Pricing Method: Unknown("..value..")"
end

-- Dissect: Settlement Pricing Method
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.settlement_pricing_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Settlement Type.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type = {}

-- Size: Settlement Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.size = 1

-- Parse: Settlement Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.parse = TvbRange.string

-- Display: Settlement Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.labels = {
  ["C"] = "Settlement Type: Cash (C)",
  ["P"] = "Settlement Type: Physical (P)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Leg Count: Number of legs of this strategy instrument.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count = {}

-- Size: Strategy Leg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.size = 4

-- Parse: Strategy Leg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.parse = TvbRange.le_uint

-- Display: Strategy Leg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.display = function(value)
  return "Strategy Leg Count: "..value
end

-- Dissect: Strategy Leg Count
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_leg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Type Code: Strategy Type.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code = {}

-- Size: Strategy Type Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.size = 4

-- Parse: Strategy Type Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.parse = TvbRange.le_uint

-- Display: Strategy Type Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Strategy Type Code: No Value"
  end

  return "Strategy Type Code: "..value
end

-- Dissect: Strategy Type Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_type_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: The strike price for this tradable instrument, in implicit six decimal place
-- format. Null for futures.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price = {}

-- Size: Strike Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.size = 8

-- Parse: Strike Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Strike Price
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size Id: Tick Size ID.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id = {}

-- Size: Tick Size Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.size = 4

-- Parse: Tick Size Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.parse = TvbRange.le_uint

-- Display: Tick Size Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.display = function(value)
  return "Tick Size Id: "..value
end

-- Dissect: Tick Size Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.tick_size_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Of Event: The time LMEselect computed or derived the designated price.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event = {}

-- Size: Time Of Event
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event.size = 8

-- Parse: Time Of Event
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event.parse = TvbRange.le_uint64

-- Dissect: Time Of Event
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.time_of_event
  if lme_lmeselect_referencedatasnapshot_lmesource_v4_18.timestamp_format == 3 then field = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.time_of_event_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Tradable Instrument Id: The id of the security for which trades in this tradable instrument are
-- held.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id = {}

-- Size: Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.size = 8

-- Parse: Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.parse = TvbRange.le_uint64

-- Display: Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.display = function(value)
  return "Tradable Instrument Id: "..value
end

-- Dissect: Tradable Instrument Id
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.tradable_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade High: Highest trade price for the current day, in implicit six decimal place format.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high = {}

-- Size: Trade High
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.size = 8

-- Parse: Trade High
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.parse = TvbRange.le_int64

-- Display: Trade High
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.display = function(value)
  return "Trade High: "..value
end

-- Translate: Trade High
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade High
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trade_high, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Low: Lowest trade price for the current day, in implicit six decimal place format.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low = {}

-- Size: Trade Low
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.size = 8

-- Parse: Trade Low
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.parse = TvbRange.le_int64

-- Display: Trade Low
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.display = function(value)
  return "Trade Low: "..value
end

-- Translate: Trade Low
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Low
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trade_low, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency: The currency code according to ISO 4217.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency = {}

-- Size: Trading Currency
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.size = 3

-- Display: Trading Currency
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Venue: Trading venue.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue = {}

-- Size: Trading Venue
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.size = 2

-- Display: Trading Venue
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.labels = {
  ["EL"] = "Trading Venue: Electronic (EL)",
  ["RK"] = "Trading Venue: Ring (RK)",
  ["IO"] = "Trading Venue: Inter Office (IO)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.labels[value] or "Trading Venue: Unknown("..value..")"
end

-- Dissect: Trading Venue
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trading_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Time: The time at which the price limits were created.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time = {}

-- Size: Transaction Time
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time.size = 8

-- Parse: Transaction Time
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.transaction_time
  if lme_lmeselect_referencedatasnapshot_lmesource_v4_18.timestamp_format == 3 then field = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Contract Code: Reference to the underlying contract.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code = {}

-- Size: Underlying Contract Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code.size = 12

-- Display: Underlying Contract Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code.display = function(value)
  return "Underlying Contract Code: "..value
end

-- Dissect: Underlying Contract Code
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.underlying_contract_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Type: Underlying Type.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type = {}

-- Size: Underlying Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.size = 1

-- Parse: Underlying Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.parse = TvbRange.string

-- Display: Underlying Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.labels = {
  ["C"] = "Underlying Type: Commodity (C)",
  ["F"] = "Underlying Type: Future (F)",
}

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.display = function(value)
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.labels[value] or "Underlying Type: Unknown("..value..")"
end

-- Dissect: Underlying Type
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.size
  local range = buffer(offset, length)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.parse(range)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.underlying_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Limit: Upper price limit for the outright tradable instrument for the current trading
-- day, in implicit six decimal place format.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit = {}

-- Size: Upper Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.size = 8

-- Parse: Upper Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.parse = TvbRange.le_int64

-- Display: Upper Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.display = function(value)
  return "Upper Price Limit: "..value
end

-- Translate: Upper Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Upper Price Limit
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.size
  local range = buffer(offset, length)
  local raw = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.parse(range)
  local value = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.translate(raw)
  local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.upper_price_limit, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18
-----------------------------------------------------------------------

-- ***********************************************************************
-- Refresh Complete Message: Published to mark the end of a refresh cycle.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message = {}

-- Size: Refresh Complete Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.size

-- Display: Refresh Complete Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Complete Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Uint32
  index, last_seq_num = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Complete Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.refresh_complete_message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Statistics End Of Day Message: Generated when the market moves to the Post-Trade session
-- for instruments that have traded. LMEsource publishes the LMEselect Opening and Closing Prices,
-- LMEselect Trading High and LMEselect Trading Low for all contracts that have traded during the
-- day. Off book trades resulting from Cross Order execution are not used in the calculation.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message = {}

-- Size: Trade Statistics End Of Day Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.size

-- Display: Trade Statistics End Of Day Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Statistics End Of Day Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Venue: String
  index, trading_venue = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.dissect(buffer, index, packet, parent)

  -- Time Of Event: Uint64
  index, time_of_event = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.time_of_event.dissect(buffer, index, packet, parent)

  -- Tradable Instrument Id: Uint64
  index, tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.dissect(buffer, index, packet, parent)

  -- Open Price: Int64
  index, open_price = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.open_price.dissect(buffer, index, packet, parent)

  -- Trade High: Int64
  index, trade_high = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_high.dissect(buffer, index, packet, parent)

  -- Trade Low: Int64
  index, trade_low = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_low.dissect(buffer, index, packet, parent)

  -- Closing Price: Int64
  index, closing_price = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.closing_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Statistics End Of Day Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.trade_statistics_end_of_day_message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Limits Message: Describes the upper and lower price limits for an outright tradable
-- instrument. Where Daily Price Limits are enabled for a contract they are published for electronic
-- tradable instruments, and the same limits also apply to non-electronic tradable instruments.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message = {}

-- Size: Price Limits Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time.size

-- Display: Price Limits Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Limits Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tradable Instrument Id: Uint64
  index, tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.dissect(buffer, index, packet, parent)

  -- Upper Price Limit: Int64
  index, upper_price_limit = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.upper_price_limit.dissect(buffer, index, packet, parent)

  -- Lower Price Limit: Int64
  index, lower_price_limit = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lower_price_limit.dissect(buffer, index, packet, parent)

  -- Transaction Time: Uint64
  index, transaction_time = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.transaction_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Limits Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.price_limits_message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Legs: One leg of a strategy tradable instrument definition

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs = {}

-- Size: Strategy Legs
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.size

-- Display: Strategy Legs
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Legs
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.fields = function(buffer, offset, packet, parent, strategy_legs_index)
  local index = offset

  -- Implicit Strategy Legs Index
  if strategy_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_legs_index, strategy_legs_index)
    tree.set_generated(iteration)
  end

  -- Leg Number: Uint32
  index, leg_number = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_number.dissect(buffer, index, packet, parent)

  -- Leg Buy Sell: String
  index, leg_buy_sell = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_buy_sell.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Uint64
  index, leg_ratio = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Delta Hedge Price: Int64
  index, leg_delta_hedge_price = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_delta_hedge_price.dissect(buffer, index, packet, parent)

  -- Leg Tradable Instrument Id: Uint64
  index, leg_tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.leg_tradable_instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Legs
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.dissect = function(buffer, offset, packet, parent, strategy_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_legs, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.fields(buffer, offset, packet, parent, strategy_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.fields(buffer, offset, packet, parent, strategy_legs_index)
  end
end

-- ***********************************************************************
-- Strategy Definition Message: Describes individual strategy tradable instruments available from
-- LMEsource.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message = {}

-- Calculate size of: Strategy Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.size

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.size

  -- Calculate field size from count
  local strategy_legs_count = buffer(offset + index - 4, 4):le_uint()
  index = index + strategy_legs_count * 29

  return index
end

-- Display: Strategy Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Venue: String
  index, trading_venue = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.dissect(buffer, index, packet, parent)

  -- Tradable Instrument Id: Uint64
  index, tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.dissect(buffer, index, packet, parent)

  -- Merged Tradable Instrument Id: Uint64
  index, merged_tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.dissect(buffer, index, packet, parent)

  -- Product Code: String
  index, product_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.dissect(buffer, index, packet, parent)

  -- Contract Type: String
  index, contract_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.dissect(buffer, index, packet, parent)

  -- Trading Currency: String
  index, trading_currency = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.dissect(buffer, index, packet, parent)

  -- Strategy Type Code: Uint32
  index, strategy_type_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_type_code.dissect(buffer, index, packet, parent)

  -- Contract Code: String
  index, contract_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.dissect(buffer, index, packet, parent)

  -- Exercise Style: Int8
  index, exercise_style = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.dissect(buffer, index, packet, parent)

  -- Price Code: String
  index, price_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.dissect(buffer, index, packet, parent)

  -- Market Code: String
  index, market_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.dissect(buffer, index, packet, parent)

  -- Market Segment Code: String
  index, market_segment_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.dissect(buffer, index, packet, parent)

  -- Tick Size Id: Uint32
  index, tick_size_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.dissect(buffer, index, packet, parent)

  -- Lot Size: Uint64
  index, lot_size = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.dissect(buffer, index, packet, parent)

  -- Lot Size Type: String
  index, lot_size_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.dissect(buffer, index, packet, parent)

  -- Last Trading Date: Uint32
  index, last_trading_date = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.dissect(buffer, index, packet, parent)

  -- Settlement Type: String
  index, settlement_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.dissect(buffer, index, packet, parent)

  -- Settlement Pricing Method: String
  index, settlement_pricing_method = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.dissect(buffer, index, packet, parent)

  -- Underlying Type: String
  index, underlying_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.dissect(buffer, index, packet, parent)

  -- Strategy Leg Count: Uint32
  index, strategy_leg_count = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_leg_count.dissect(buffer, index, packet, parent)

  -- Repeating: Strategy Legs
  for strategy_legs_index = 1, strategy_leg_count do
    index, strategy_legs = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_legs.dissect(buffer, index, packet, parent, strategy_legs_index)
  end

  return index
end

-- Dissect: Strategy Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.strategy_definition_message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Outright Definition Message: Describes individual outright tradable instruments available from
-- LMEsource.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message = {}

-- Size: Outright Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.size

-- Display: Outright Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Venue: String
  index, trading_venue = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.dissect(buffer, index, packet, parent)

  -- Tradable Instrument Id: Uint64
  index, tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tradable_instrument_id.dissect(buffer, index, packet, parent)

  -- Merged Tradable Instrument Id: Uint64
  index, merged_tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.merged_tradable_instrument_id.dissect(buffer, index, packet, parent)

  -- Linked Tradable Instrument Id: Uint64
  index, linked_tradable_instrument_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.linked_tradable_instrument_id.dissect(buffer, index, packet, parent)

  -- Product Code: String
  index, product_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.dissect(buffer, index, packet, parent)

  -- Contract Type: String
  index, contract_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.dissect(buffer, index, packet, parent)

  -- Trading Currency: String
  index, trading_currency = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.dissect(buffer, index, packet, parent)

  -- Contract Code: String
  index, contract_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.dissect(buffer, index, packet, parent)

  -- Expiry Date: Uint32
  index, expiry_date = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.expiry_date.dissect(buffer, index, packet, parent)

  -- Prompt Type: String
  index, prompt_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_type.dissect(buffer, index, packet, parent)

  -- Strike Price: Int64
  index, strike_price = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: String
  index, option_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.option_type.dissect(buffer, index, packet, parent)

  -- Exercise Style: Int8
  index, exercise_style = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.dissect(buffer, index, packet, parent)

  -- Prompt Date Label: String
  index, prompt_date_label = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.prompt_date_label.dissect(buffer, index, packet, parent)

  -- Price Code: String
  index, price_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_code.dissect(buffer, index, packet, parent)

  -- Isin: String
  index, isin = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.isin.dissect(buffer, index, packet, parent)

  -- Cfi Code: String
  index, cfi_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.cfi_code.dissect(buffer, index, packet, parent)

  -- Market Code: String
  index, market_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_code.dissect(buffer, index, packet, parent)

  -- Market Segment Code: String
  index, market_segment_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.market_segment_code.dissect(buffer, index, packet, parent)

  -- Tick Size Id: Uint32
  index, tick_size_id = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.tick_size_id.dissect(buffer, index, packet, parent)

  -- Lot Size: Uint64
  index, lot_size = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.dissect(buffer, index, packet, parent)

  -- Lot Size Type: String
  index, lot_size_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.dissect(buffer, index, packet, parent)

  -- Last Trading Date: Uint32
  index, last_trading_date = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.last_trading_date.dissect(buffer, index, packet, parent)

  -- Settlement Type: String
  index, settlement_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.dissect(buffer, index, packet, parent)

  -- Settlement Pricing Method: String
  index, settlement_pricing_method = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.dissect(buffer, index, packet, parent)

  -- Underlying Type: String
  index, underlying_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.outright_definition_message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Contract Definition Message: Published for a new contract prior to its first trading date, to
-- enable participants to configure risk management parameters before the contract becomes tradable.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message = {}

-- Size: Contract Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.size

-- Display: Contract Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Venue: String
  index, trading_venue = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_venue.dissect(buffer, index, packet, parent)

  -- Contract Code: String
  index, contract_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_code.dissect(buffer, index, packet, parent)

  -- Name: String
  index, name = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name.dissect(buffer, index, packet, parent)

  -- Contract Type: String
  index, contract_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_type.dissect(buffer, index, packet, parent)

  -- Product Code: String
  index, product_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.product_code.dissect(buffer, index, packet, parent)

  -- Underlying Type: String
  index, underlying_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_type.dissect(buffer, index, packet, parent)

  -- Underlying Contract Code: String
  index, underlying_contract_code = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.underlying_contract_code.dissect(buffer, index, packet, parent)

  -- Trading Currency: String
  index, trading_currency = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trading_currency.dissect(buffer, index, packet, parent)

  -- Settlement Type: String
  index, settlement_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_type.dissect(buffer, index, packet, parent)

  -- Settlement Pricing Method: String
  index, settlement_pricing_method = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.settlement_pricing_method.dissect(buffer, index, packet, parent)

  -- Exercise Style: Int8
  index, exercise_style = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.exercise_style.dissect(buffer, index, packet, parent)

  -- Lot Unit: String
  index, lot_unit = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_unit.dissect(buffer, index, packet, parent)

  -- Lot Size: Uint64
  index, lot_size = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size.dissect(buffer, index, packet, parent)

  -- Lot Size Type: String
  index, lot_size_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.lot_size_type.dissect(buffer, index, packet, parent)

  -- Contract Price Type: String
  index, contract_price_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_price_type.dissect(buffer, index, packet, parent)

  -- First Trading Date: Uint32
  index, first_trading_date = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.first_trading_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Definition Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.contract_definition_message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Reset Message: Sent on each multicast channel at start of day, and intraday in case of a
-- disaster recovery. The client must ignore the sequence number of the Sequence Reset message
-- itself and set the next expected sequence number to NewSeqNo, clear all cached data for all
-- instruments and subscribe to the refresh channels to receive the current state of the market.

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message = {}

-- Size: Sequence Reset Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.size

-- Display: Sequence Reset Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Reset Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Seq No: Uint32
  index, new_seq_no = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.new_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Reset Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.sequence_reset_message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.payload = {}

-- Dispatch: Payload
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.payload.dispatch = {
  [100] = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.sequence_reset_message.dissect,
  [300] = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.contract_definition_message.dissect,
  [301] = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.outright_definition_message.dissect,
  [302] = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.strategy_definition_message.dissect,
  [305] = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.price_limits_message.dissect,
  [351] = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.trade_statistics_end_of_day_message.dissect,
  [203] = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.refresh_complete_message.dissect,
}

-- Dissect: Payload
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.payload.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.payload.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: LMEsource message header, giving the size of the message and its type

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header = {}

-- Size: Message Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.size

-- Display: Message Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Size: Uint16
  index, msg_size = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_size.dissect(buffer, index, packet, parent)

  -- Msg Type: Uint16
  index, msg_type = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.message_header, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: LMEsource application messages carried by this packet; a message is never fragmented
-- across packets

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message = {}

-- Calculate size of: Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.size = function(buffer, offset)
  local index = 0

  index = index + lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.size

  -- Parse runtime size of: Payload
  local msg_size = buffer(offset + index - 4, 2):le_uint()
  index = index + msg_size - 4

  return index
end

-- Display: Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.fields = function(buffer, offset, packet, parent, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 7 branches
  index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.payload.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Message
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.dissect = function(buffer, offset, packet, parent, message_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.message, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.fields(buffer, offset, packet, parent, message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.fields(buffer, offset, packet, parent, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: LMEsource packet header, giving the packet size, the number of messages it
-- carries, the sequence number of the first of them and the time the packet was sent

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header = {}

-- Size: Packet Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.size =
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.size + 
  lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time.size

-- Display: Packet Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: Uint16
  index, pkt_size = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.pkt_size.dissect(buffer, index, packet, parent)

  -- Msg Count: Uint8
  index, msg_count = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.msg_count.dissect(buffer, index, packet, parent)

  -- Filler: String
  index, filler = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.filler.dissect(buffer, index, packet, parent)

  -- Seq Num: Uint32
  index, seq_num = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: Uint64
  index, send_time = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.fields.packet_header, buffer(offset, 0))
    local index = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: LMEsource multicast packet, a packet header followed by Msg Count complete messages

lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet = {}

-- Verify required size of Udp packet
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet.requiredsize = function(buffer)
  return buffer:len() >= lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.size
end

-- Dissect Packet
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Count
  local msg_count = buffer(index - 14, 1):uint()

  -- Repeating: Message
  for message_index = 1, msg_count do
    index, message = lme_lmeselect_referencedatasnapshot_lmesource_v4_18.message.dissect(buffer, index, packet, parent, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.init()
end

-- Dissector for Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18
function omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18, buffer(), omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.description, "("..buffer:len().." Bytes)")
  return lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local msg_type = buffer(18, 2):le_uint()

  -- Sequence Reset Message
  if msg_type == 100 then
    return true
  end

  -- Contract Definition Message
  if msg_type == 300 then
    return true
  end

  -- Outright Definition Message
  if msg_type == 301 then
    return true
  end

  -- Strategy Definition Message
  if msg_type == 302 then
    return true
  end

  -- Price Limits Message
  if msg_type == 305 then
    return true
  end

  -- Trade Statistics End Of Day Message
  if msg_type == 351 then
    return true
  end

  -- Refresh Complete Message
  if msg_type == 203 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 (Udp)
local function omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not lme_lmeselect_referencedatasnapshot_lmesource_v4_18.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18
  omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18
omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18:register_heuristic("udp", omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18_udp_heuristic)

-- Register Lme LmeSelect ReferenceDataSnapshot LmeSource 4.18 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_lme_lmeselect_referencedatasnapshot_lmesource_v4_18)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The London Metal Exchange
--   Version: 4.18
--   Date: Tuesday, August 18, 2026
--   Specification: lmesource-client-interface-specification-v4-18.pdf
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
