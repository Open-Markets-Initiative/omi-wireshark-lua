-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg Turquoise Level1Incremental Gtp 26.3 Protocol
local omi_lseg_turquoise_level1incremental_gtp_v26_3 = Proto("Omi.Lseg.Turquoise.Level1Incremental.Gtp.v26.3", "Lseg Turquoise Level1Incremental Gtp 26.3")

-- Protocol table
local lseg_turquoise_level1incremental_gtp_v26_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg Turquoise Level1Incremental Gtp 26.3 Fields
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.allowed_book_types = ProtoField.new("Allowed Book Types", "lseg.turquoise.level1incremental.gtp.v26.3.allowedbooktypes", ftypes.STRING, nil, nil, nil, "Allowed Book Types Flags")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.auction_info = ProtoField.new("Auction Info", "lseg.turquoise.level1incremental.gtp.v26.3.auctioninfo", ftypes.STRING, nil, nil, nil, "Populated if the Statistic Type is 1:")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.auction_type = ProtoField.new("Auction Type", "lseg.turquoise.level1incremental.gtp.v26.3.auctiontype", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.average_daily_turnover_adt = ProtoField.new("Average Daily Turnover Adt", "lseg.turquoise.level1incremental.gtp.v26.3.averagedailyturnoveradt", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_depth = ProtoField.new("Bid Depth", "lseg.turquoise.level1incremental.gtp.v26.3.biddepth", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_limit_price = ProtoField.new("Bid Limit Price", "lseg.turquoise.level1incremental.gtp.v26.3.bidlimitprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best buy limit order")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_limit_size = ProtoField.new("Bid Limit Size", "lseg.turquoise.level1incremental.gtp.v26.3.bidlimitsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all orders at the best buy limit price.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_market_size = ProtoField.new("Bid Market Size", "lseg.turquoise.level1incremental.gtp.v26.3.bidmarketsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all bid market orders. Value will be 0 if there are no market orders.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.cross_id = ProtoField.new("Cross Id", "lseg.turquoise.level1incremental.gtp.v26.3.crossid", ftypes.STRING, nil, nil, nil, "The unique ID of the BTF Order.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.cross_type = ProtoField.new("Cross Type", "lseg.turquoise.level1incremental.gtp.v26.3.crosstype", ftypes.UINT8, nil, nil, nil, "The type of the BTF Order:")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.currency = ProtoField.new("Currency", "lseg.turquoise.level1incremental.gtp.v26.3.currency", ftypes.STRING, nil, nil, nil, "Currency Code as per ISO 4217.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.dynamic_circuit_breaker_tolerances = ProtoField.new("Dynamic Circuit Breaker Tolerances", "lseg.turquoise.level1incremental.gtp.v26.3.dynamiccircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Dynamic Circuit Breaker Tolerance (%) of the instrument.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.electronic_order_book = ProtoField.new("Electronic Order Book", "lseg.turquoise.level1incremental.gtp.v26.3.electronicorderbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.event_code = ProtoField.new("Event Code", "lseg.turquoise.level1incremental.gtp.v26.3.eventcode", ftypes.STRING)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.executed_size = ProtoField.new("Executed Size", "lseg.turquoise.level1incremental.gtp.v26.3.executedsize", ftypes.DOUBLE, nil, nil, nil, "Total executed quantity.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.fourth_reserved_8 = ProtoField.new("Fourth Reserved 8", "lseg.turquoise.level1incremental.gtp.v26.3.fourthreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.hidden_execution_indicator = ProtoField.new("Hidden Execution Indicator", "lseg.turquoise.level1incremental.gtp.v26.3.hiddenexecutionindicator", ftypes.UINT8, nil, nil, nil, "For Turquoise Lit Order Book, 1[2] will be sent for execution of visible[hidden] quantities. For Turquoise Plato Order Book, it will always be set to 2 (Hidden).")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.imbalance_quantity = ProtoField.new("Imbalance Quantity", "lseg.turquoise.level1incremental.gtp.v26.3.imbalancequantity", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.instrument = ProtoField.new("Instrument", "lseg.turquoise.level1incremental.gtp.v26.3.instrument", ftypes.UINT64, nil, nil, nil, "GTP Instrument identifier.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.isin = ProtoField.new("Isin", "lseg.turquoise.level1incremental.gtp.v26.3.isin", ftypes.STRING, nil, nil, nil, "ISIN Code of an instrument.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.length = ProtoField.new("Length", "lseg.turquoise.level1incremental.gtp.v26.3.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.market_data_group = ProtoField.new("Market Data Group", "lseg.turquoise.level1incremental.gtp.v26.3.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the payload messages relate to")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_count = ProtoField.new("Message Count", "lseg.turquoise.level1incremental.gtp.v26.3.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that will follow the header")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_length = ProtoField.new("Message Length", "lseg.turquoise.level1incremental.gtp.v26.3.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message including this field")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_type = ProtoField.new("Message Type", "lseg.turquoise.level1incremental.gtp.v26.3.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.new_end_time = ProtoField.new("New End Time", "lseg.turquoise.level1incremental.gtp.v26.3.newendtime", ftypes.STRING, nil, nil, nil, "New time the session will end. The field will contain only spaces if Session Change Reason is \"0\" or the Session Change Reason is not present. New End Time will be in terms of the local time on the server (i.e., not UTC).")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.number_of_trades = ProtoField.new("Number Of Trades", "lseg.turquoise.level1incremental.gtp.v26.3.numberoftrades", ftypes.UINT32, nil, nil, nil, "Count of all trades for the day.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.number_of_trades_on_book_only = ProtoField.new("Number Of Trades On Book Only", "lseg.turquoise.level1incremental.gtp.v26.3.numberoftradesonbookonly", ftypes.UINT32, nil, nil, nil, "Count of trades for the day excluding off-book trades.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_depth = ProtoField.new("Offer Depth", "lseg.turquoise.level1incremental.gtp.v26.3.offerdepth", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_limit_price = ProtoField.new("Offer Limit Price", "lseg.turquoise.level1incremental.gtp.v26.3.offerlimitprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best sell limit order")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_limit_size = ProtoField.new("Offer Limit Size", "lseg.turquoise.level1incremental.gtp.v26.3.offerlimitsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all orders at the best sell limit price.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_market_size = ProtoField.new("Offer Market Size", "lseg.turquoise.level1incremental.gtp.v26.3.offermarketsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all offer market orders. Value will be 0 if there are no market orders.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.opening_closing_price_indicator = ProtoField.new("Opening Closing Price Indicator", "lseg.turquoise.level1incremental.gtp.v26.3.openingclosingpriceindicator", ftypes.STRING, nil, nil, nil, "Not Applicable to Turquoise")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.order_book_type = ProtoField.new("Order Book Type", "lseg.turquoise.level1incremental.gtp.v26.3.orderbooktype", ftypes.UINT8, nil, nil, nil, "Order book the status applies to.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.partition_id = ProtoField.new("Partition Id", "lseg.turquoise.level1incremental.gtp.v26.3.partitionid", ftypes.STRING, nil, nil, nil, "Trading System's partition in which the instrument is traded.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.price = ProtoField.new("Price", "lseg.turquoise.level1incremental.gtp.v26.3.price", ftypes.DOUBLE, nil, nil, nil, "Executed price")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_1 = ProtoField.new("Reserved 1", "lseg.turquoise.level1incremental.gtp.v26.3.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_12 = ProtoField.new("Reserved 12", "lseg.turquoise.level1incremental.gtp.v26.3.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_2 = ProtoField.new("Reserved 2", "lseg.turquoise.level1incremental.gtp.v26.3.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_4 = ProtoField.new("Reserved 4", "lseg.turquoise.level1incremental.gtp.v26.3.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_8 = ProtoField.new("Reserved 8", "lseg.turquoise.level1incremental.gtp.v26.3.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.retail_lp = ProtoField.new("Retail Lp", "lseg.turquoise.level1incremental.gtp.v26.3.retaillp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "lseg.turquoise.level1incremental.gtp.v26.3.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.security_exchange = ProtoField.new("Security Exchange", "lseg.turquoise.level1incremental.gtp.v26.3.securityexchange", ftypes.STRING, nil, nil, nil, "Market Identifier Code.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.segment = ProtoField.new("Segment", "lseg.turquoise.level1incremental.gtp.v26.3.segment", ftypes.STRING, nil, nil, nil, "Segment the instrument is assigned to.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.turquoise.level1incremental.gtp.v26.3.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the first payload message")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.session_change_reason = ProtoField.new("Session Change Reason", "lseg.turquoise.level1incremental.gtp.v26.3.sessionchangereason", ftypes.UINT8, nil, nil, nil, "Reason the trading session changed.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.source_venue = ProtoField.new("Source Venue", "lseg.turquoise.level1incremental.gtp.v26.3.sourcevenue", ftypes.UINT16, nil, nil, nil, "Venue from which market data is received for the instrument")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.static_circuit_breaker_tolerances = ProtoField.new("Static Circuit Breaker Tolerances", "lseg.turquoise.level1incremental.gtp.v26.3.staticcircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Static Circuit Breaker Tolerance (%) of the instrument.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistic_price = ProtoField.new("Statistic Price", "lseg.turquoise.level1incremental.gtp.v26.3.statisticprice", ftypes.DOUBLE, nil, nil, nil, "The value of price type statistics")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistic_size = ProtoField.new("Statistic Size", "lseg.turquoise.level1incremental.gtp.v26.3.statisticsize", ftypes.DOUBLE, nil, nil, nil, "The value of size type statistics.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistic_type = ProtoField.new("Statistic Type", "lseg.turquoise.level1incremental.gtp.v26.3.statistictype", ftypes.UINT16, nil, nil, nil, "The statistic that is disseminated with this message instance:")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "lseg.turquoise.level1incremental.gtp.v26.3.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.tick_id = ProtoField.new("Tick Id", "lseg.turquoise.level1incremental.gtp.v26.3.tickid", ftypes.STRING, nil, nil, nil, "The tick structure applicable for the instrument.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.timestamp_utc = ProtoField.new("Timestamp", "lseg.turquoise.level1incremental.gtp.v26.3.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.timestamp = ProtoField.new("Timestamp", "lseg.turquoise.level1incremental.gtp.v26.3.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.top_of_book_flags = ProtoField.new("Top Of Book Flags", "lseg.turquoise.level1incremental.gtp.v26.3.topofbookflags", ftypes.STRING)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_cancellation = ProtoField.new("Trade Cancellation", "lseg.turquoise.level1incremental.gtp.v26.3.tradecancellation", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_flags = ProtoField.new("Trade Flags", "lseg.turquoise.level1incremental.gtp.v26.3.tradeflags", ftypes.STRING)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_id = ProtoField.new("Trade Id", "lseg.turquoise.level1incremental.gtp.v26.3.tradeid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the trade.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_qualifier = ProtoField.new("Trade Qualifier", "lseg.turquoise.level1incremental.gtp.v26.3.tradequalifier", ftypes.STRING, nil, nil, nil, "Qualifier of the trade.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_type = ProtoField.new("Trade Type", "lseg.turquoise.level1incremental.gtp.v26.3.tradetype", ftypes.UINT8, nil, nil, nil, "Type of the trade.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trading_status = ProtoField.new("Trading Status", "lseg.turquoise.level1incremental.gtp.v26.3.tradingstatus", ftypes.STRING, nil, nil, nil, "Current trading status of the instrument.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.transaction_time_utc = ProtoField.new("Transaction Time", "lseg.turquoise.level1incremental.gtp.v26.3.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Execution timestamp as reported by the supported market.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.transaction_time = ProtoField.new("Transaction Time", "lseg.turquoise.level1incremental.gtp.v26.3.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Execution timestamp as reported by the supported market.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.turnover = ProtoField.new("Turnover", "lseg.turquoise.level1incremental.gtp.v26.3.turnover", ftypes.DOUBLE, nil, nil, nil, "Turnover of all trades for the day.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.turnover_on_book_only = ProtoField.new("Turnover On Book Only", "lseg.turquoise.level1incremental.gtp.v26.3.turnoveronbookonly", ftypes.DOUBLE, nil, nil, nil, "Turnover for the day excluding off-book trades.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_3 = ProtoField.new("Unused 3", "lseg.turquoise.level1incremental.gtp.v26.3.unused3", ftypes.UINT8, nil, base.DEC, 0x07, "Unused")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_4 = ProtoField.new("Unused 4", "lseg.turquoise.level1incremental.gtp.v26.3.unused4", ftypes.UINT8, nil, base.DEC, 0xF0, "Unused")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_5 = ProtoField.new("Unused 5", "lseg.turquoise.level1incremental.gtp.v26.3.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_7 = ProtoField.new("Unused 7", "lseg.turquoise.level1incremental.gtp.v26.3.unused7", ftypes.UINT8, nil, base.DEC, 0xFE, "Unused")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.venue_instrument_id = ProtoField.new("Venue Instrument Id", "lseg.turquoise.level1incremental.gtp.v26.3.venueinstrumentid", ftypes.STRING, nil, nil, nil, "MTF symbol used by the source venue. It will contain the suffixes as specified in the table below:")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.venue_of_execution = ProtoField.new("Venue Of Execution", "lseg.turquoise.level1incremental.gtp.v26.3.venueofexecution", ftypes.UINT8, nil, nil, nil, "Not Applicable to Turquoise.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.volume = ProtoField.new("Volume", "lseg.turquoise.level1incremental.gtp.v26.3.volume", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume of all trades for the trading day.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.volume_on_book_only = ProtoField.new("Volume On Book Only", "lseg.turquoise.level1incremental.gtp.v26.3.volumeonbookonly", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume for the trading day excluding off-book trades.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.vwap = ProtoField.new("Vwap", "lseg.turquoise.level1incremental.gtp.v26.3.vwap", ftypes.DOUBLE, nil, nil, nil, "Volume weighted average price for the day for all trades.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.vwap_on_book_only = ProtoField.new("Vwap On Book Only", "lseg.turquoise.level1incremental.gtp.v26.3.vwaponbookonly", ftypes.DOUBLE, nil, nil, nil, "Volume weighted average price for the day excluding off-book trades.")

-- Lseg Turquoise Level1Incremental Gtp 26.3 Framing
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message = ProtoField.new("Message", "lseg.turquoise.level1incremental.gtp.v26.3.message", ftypes.STRING)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_header = ProtoField.new("Message Header", "lseg.turquoise.level1incremental.gtp.v26.3.messageheader", ftypes.STRING, nil, nil, nil, "Gtp Udp Message Header")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.packet = ProtoField.new("Packet", "lseg.turquoise.level1incremental.gtp.v26.3.packet", ftypes.STRING, nil, nil, nil, "Gtp Udp Packet")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unit_header = ProtoField.new("Unit Header", "lseg.turquoise.level1incremental.gtp.v26.3.unitheader", ftypes.STRING)

-- Lseg Turquoise Level1Incremental 26.3 Application Messages
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.instrument_directory_message = ProtoField.new("Instrument Directory Message", "lseg.turquoise.level1incremental.gtp.v26.3.instrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "Used to disseminate a common and limited set of data for all configured instrument types, except strategy instruments, on the real-time channels")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.instrument_status_message = ProtoField.new("Instrument Status Message", "lseg.turquoise.level1incremental.gtp.v26.3.instrumentstatusmessage", ftypes.STRING, nil, nil, nil, "Used to communicate scheduled and unscheduled session changes")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "lseg.turquoise.level1incremental.gtp.v26.3.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to remove all orders from the order book for the specified instrument")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistics_message = ProtoField.new("Statistics Message", "lseg.turquoise.level1incremental.gtp.v26.3.statisticsmessage", ftypes.STRING, nil, nil, nil, "Contains a set of statistics that are updated frequently, usually as a result of executions")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistics_update_message = ProtoField.new("Statistics Update Message", "lseg.turquoise.level1incremental.gtp.v26.3.statisticsupdatemessage", ftypes.STRING, nil, nil, nil, "Contains a set of statistics that are not updated frequently")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.system_event_message = ProtoField.new("System Event Message", "lseg.turquoise.level1incremental.gtp.v26.3.systemeventmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate the start and end of the day.")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.top_of_book_message = ProtoField.new("Top Of Book Message", "lseg.turquoise.level1incremental.gtp.v26.3.topofbookmessage", ftypes.STRING, nil, nil, nil, "Used to update the level 1 service following any change to the consolidated Best Bid and Offer")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_cross_message = ProtoField.new("Trade Cross Message", "lseg.turquoise.level1incremental.gtp.v26.3.tradecrossmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate a cross trade execution")
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_message = ProtoField.new("Trade Message", "lseg.turquoise.level1incremental.gtp.v26.3.trademessage", ftypes.STRING, nil, nil, nil, "Sent to indicate trades executed on supported markets")

-- Lseg Turquoise Level1Incremental Gtp 26.3 Generated Fields
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_index = ProtoField.new("Message Index", "lseg.turquoise.level1incremental.gtp.v26.3.messageindex", ftypes.UINT16)
omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "lseg.turquoise.level1incremental.gtp.v26.3.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.undecoded = ProtoExpert.new("lseg.turquoise.level1incremental.gtp.v26.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.trailing_bytes = ProtoExpert.new("lseg.turquoise.level1incremental.gtp.v26.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.message_length_too_small = ProtoExpert.new("lseg.turquoise.level1incremental.gtp.v26.3.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.uncounted = ProtoExpert.new("lseg.turquoise.level1incremental.gtp.v26.3.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Lseg Turquoise Level1Incremental Gtp 26.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_turquoise_level1incremental_gtp_v26_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg Turquoise Level1Incremental Gtp 26.3 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Lseg Turquoise Level1Incremental Gtp 26.3 Show Options
omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_application_messages then
    show.application_messages = omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_headers then
    show.headers = omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_headers
  end
  if show.padding ~= omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_padding then
    show.padding = omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_padding
  end
  if show.structs ~= omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_structs then
    show.structs = omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_indexes then
    show.indexes = omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_indexes
  end
  if show.sequences ~= omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_sequences then
    show.sequences = omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.show_sequences
  end
  if lseg_turquoise_level1incremental_gtp_v26_3.timestamp_format ~= omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.timestamp_format then
    lseg_turquoise_level1incremental_gtp_v26_3.timestamp_format = omi_lseg_turquoise_level1incremental_gtp_v26_3.prefs.timestamp_format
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

-- an integer whose top bit is its sign and the rest its magnitude
sign_magnitude = function(range, little)
  if range:len() > 4 then
    local bits = little and range:le_uint64() or range:uint64()
    local high = bits:higher()
    local top = ({ 0x80, 0x8000, 0x800000, 0x80000000 })[range:len() - 4]
    local magnitude = Int64.new(bits:lower(), high % top)
    if high >= top then
      return -magnitude
    end
    return magnitude
  end

  local bits = little and range:le_uint() or range:uint()
  local top = ({ 0x80, 0x8000, 0x800000, 0x80000000 })[range:len()]
  if bits >= top then
    return -(bits - top)
  end
  return bits
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Lseg Turquoise Level1Incremental Gtp 26.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Info: Populated if the Statistic Type is 1:

lseg_turquoise_level1incremental_gtp_v26_3.auction_info = {}

-- Size: Auction Info
lseg_turquoise_level1incremental_gtp_v26_3.auction_info.size = 1

-- Display: Auction Info
lseg_turquoise_level1incremental_gtp_v26_3.auction_info.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Info: No Value"
  end

  if value == "M" then
    return "Auction Info: Call Market (M)"
  end

  return "Auction Info: Unknown("..value..")"
end

-- Dissect: Auction Info
lseg_turquoise_level1incremental_gtp_v26_3.auction_info.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.auction_info.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_level1incremental_gtp_v26_3.auction_info.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Auction Info: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.auction_info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Not Applicable to Turquoise

lseg_turquoise_level1incremental_gtp_v26_3.auction_type = {}

-- Size: Auction Type
lseg_turquoise_level1incremental_gtp_v26_3.auction_type.size = 1

-- Display: Auction Type
lseg_turquoise_level1incremental_gtp_v26_3.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "L" then
    return "Auction Type: Frequent Periodic Auctions (L)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
lseg_turquoise_level1incremental_gtp_v26_3.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_level1incremental_gtp_v26_3.auction_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Auction Type: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Average Daily Turnover Adt: Not Applicable to Turquoise.

lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt = {}

-- Size: Average Daily Turnover Adt
lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.size = 8

-- Display: Average Daily Turnover Adt
lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.display = function(value)
  return "Average Daily Turnover Adt: "..value
end

-- Translate: Average Daily Turnover Adt
lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Average Daily Turnover Adt
lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.average_daily_turnover_adt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Limit Price: Price of the best buy limit order

lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price = {}

-- Size: Bid Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.size = 8

-- Display: Bid Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.display = function(value)
  return "Bid Limit Price: "..value
end

-- Translate: Bid Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Limit Size: Aggregated size of all orders at the best buy limit price.

lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size = {}

-- Size: Bid Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.size = 8

-- Parse: Bid Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.parse = TvbRange.le_uint64

-- Display: Bid Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.display = function(value)
  return "Bid Limit Size: "..value
end

-- Translate: Bid Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_limit_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Market Size: Aggregated size of all bid market orders. Value will be 0 if there are no market
-- orders.

lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size = {}

-- Size: Bid Market Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.size = 8

-- Parse: Bid Market Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.parse = TvbRange.le_uint64

-- Display: Bid Market Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.display = function(value)
  return "Bid Market Size: "..value
end

-- Translate: Bid Market Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Market Size
lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id: The unique ID of the BTF Order.

lseg_turquoise_level1incremental_gtp_v26_3.cross_id = {}

-- Size: Cross Id
lseg_turquoise_level1incremental_gtp_v26_3.cross_id.size = 20

-- Display: Cross Id
lseg_turquoise_level1incremental_gtp_v26_3.cross_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cross Id: No Value"
  end

  return "Cross Id: "..value
end

-- Dissect: Cross Id
lseg_turquoise_level1incremental_gtp_v26_3.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.cross_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_level1incremental_gtp_v26_3.cross_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Cross Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: The type of the BTF Order:

lseg_turquoise_level1incremental_gtp_v26_3.cross_type = {}

-- Size: Cross Type
lseg_turquoise_level1incremental_gtp_v26_3.cross_type.size = 1

-- Parse: Cross Type
lseg_turquoise_level1incremental_gtp_v26_3.cross_type.parse = TvbRange.uint

-- Display: Cross Type
lseg_turquoise_level1incremental_gtp_v26_3.cross_type.labels = {
  [6] = "Cross Type: Internal Btf (6)",
  [8] = "Cross Type: Committed Btf (8)",
}

lseg_turquoise_level1incremental_gtp_v26_3.cross_type.display = function(value)
  return lseg_turquoise_level1incremental_gtp_v26_3.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
lseg_turquoise_level1incremental_gtp_v26_3.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.cross_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.cross_type.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency Code as per ISO 4217.

lseg_turquoise_level1incremental_gtp_v26_3.currency = {}

-- Size: Currency
lseg_turquoise_level1incremental_gtp_v26_3.currency.size = 3

-- Display: Currency
lseg_turquoise_level1incremental_gtp_v26_3.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
lseg_turquoise_level1incremental_gtp_v26_3.currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_level1incremental_gtp_v26_3.currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Currency: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dynamic Circuit Breaker Tolerances: Dynamic Circuit Breaker Tolerance (%) of the instrument.

lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances = {}

-- Size: Dynamic Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.size = 8

-- Display: Dynamic Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.display = function(value)
  return "Dynamic Circuit Breaker Tolerances: "..value
end

-- Translate: Dynamic Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dynamic Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.dynamic_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code

lseg_turquoise_level1incremental_gtp_v26_3.event_code = {}

-- Size: Event Code
lseg_turquoise_level1incremental_gtp_v26_3.event_code.size = 1

-- Display: Event Code
lseg_turquoise_level1incremental_gtp_v26_3.event_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Event Code: No Value"
  end

  if value == "C" then
    return "Event Code: End Of Day (C)"
  end
  if value == "O" then
    return "Event Code: Start Of Day (O)"
  end

  return "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
lseg_turquoise_level1incremental_gtp_v26_3.event_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.event_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_level1incremental_gtp_v26_3.event_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Event Code: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Size: Total executed quantity.

lseg_turquoise_level1incremental_gtp_v26_3.executed_size = {}

-- Size: Executed Size
lseg_turquoise_level1incremental_gtp_v26_3.executed_size.size = 8

-- Parse: Executed Size
lseg_turquoise_level1incremental_gtp_v26_3.executed_size.parse = TvbRange.le_uint64

-- Display: Executed Size
lseg_turquoise_level1incremental_gtp_v26_3.executed_size.display = function(value)
  return "Executed Size: "..value
end

-- Translate: Executed Size
lseg_turquoise_level1incremental_gtp_v26_3.executed_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Executed Size
lseg_turquoise_level1incremental_gtp_v26_3.executed_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.executed_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.executed_size.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.executed_size.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.executed_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.executed_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fourth Reserved 8: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8 = {}

-- Size: Fourth Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.size = 8

-- Parse: Fourth Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.parse = TvbRange.bytes

-- Display: Fourth Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.display = function(value)
  return "Fourth Reserved 8: "..value
end

-- Dissect: Fourth Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.fourth_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Hidden Execution Indicator: For Turquoise Lit Order Book, 1[2] will be sent for execution of
-- visible[hidden] quantities. For Turquoise Plato Order Book, it will always be set to 2 (Hidden).

lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator = {}

-- Size: Hidden Execution Indicator
lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.size = 1

-- Parse: Hidden Execution Indicator
lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.parse = TvbRange.uint

-- Display: Hidden Execution Indicator
lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.labels = {
  [0] = "Hidden Execution Indicator: Not Applicable (0)",
  [1] = "Hidden Execution Indicator: Visible (1)",
  [2] = "Hidden Execution Indicator: Hidden (2)",
}

lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.display = function(value)
  return lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.labels[value] or "Hidden Execution Indicator: Unknown("..value..")"
end

-- Dissect: Hidden Execution Indicator
lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.hidden_execution_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Quantity: Not Applicable to Turquoise

lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity = {}

-- Size: Imbalance Quantity
lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.size = 8

-- Parse: Imbalance Quantity
lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.parse = TvbRange.le_uint64

-- Display: Imbalance Quantity
lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.display = function(value)
  return "Imbalance Quantity: "..value
end

-- Translate: Imbalance Quantity
lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Imbalance Quantity
lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.imbalance_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument: GTP Instrument identifier.

lseg_turquoise_level1incremental_gtp_v26_3.instrument = {}

-- Size: Instrument
lseg_turquoise_level1incremental_gtp_v26_3.instrument.size = 8

-- Parse: Instrument
lseg_turquoise_level1incremental_gtp_v26_3.instrument.parse = TvbRange.le_uint64

-- Display: Instrument
lseg_turquoise_level1incremental_gtp_v26_3.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.instrument.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.instrument.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN Code of an instrument.

lseg_turquoise_level1incremental_gtp_v26_3.isin = {}

-- Size: Isin
lseg_turquoise_level1incremental_gtp_v26_3.isin.size = 12

-- Display: Isin
lseg_turquoise_level1incremental_gtp_v26_3.isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin: No Value"
  end

  return "Isin: "..value
end

-- Dissect: Isin
lseg_turquoise_level1incremental_gtp_v26_3.isin.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_level1incremental_gtp_v26_3.isin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of the message block including the header and all payload messages

lseg_turquoise_level1incremental_gtp_v26_3.length = {}

-- Size: Length
lseg_turquoise_level1incremental_gtp_v26_3.length.size = 2

-- Parse: Length
lseg_turquoise_level1incremental_gtp_v26_3.length.parse = TvbRange.le_uint

-- Display: Length
lseg_turquoise_level1incremental_gtp_v26_3.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
lseg_turquoise_level1incremental_gtp_v26_3.length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.length.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.length.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: Identity of the market data group the payload messages relate to

lseg_turquoise_level1incremental_gtp_v26_3.market_data_group = {}

-- Size: Market Data Group
lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.size = 1

-- Parse: Market Data Group
lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of payload messages that will follow the header

lseg_turquoise_level1incremental_gtp_v26_3.message_count = {}

-- Size: Message Count
lseg_turquoise_level1incremental_gtp_v26_3.message_count.size = 1

-- Parse: Message Count
lseg_turquoise_level1incremental_gtp_v26_3.message_count.parse = TvbRange.uint

-- Display: Message Count
lseg_turquoise_level1incremental_gtp_v26_3.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
lseg_turquoise_level1incremental_gtp_v26_3.message_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.message_count.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.message_count.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message including this field

lseg_turquoise_level1incremental_gtp_v26_3.message_length = {}

-- Size: Message Length
lseg_turquoise_level1incremental_gtp_v26_3.message_length.size = 2

-- Parse: Message Length
lseg_turquoise_level1incremental_gtp_v26_3.message_length.parse = TvbRange.le_uint

-- Display: Message Length
lseg_turquoise_level1incremental_gtp_v26_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_turquoise_level1incremental_gtp_v26_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.message_length.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.message_length.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

lseg_turquoise_level1incremental_gtp_v26_3.message_type = {}

-- Size: Message Type
lseg_turquoise_level1incremental_gtp_v26_3.message_type.size = 1

-- Parse: Message Type
lseg_turquoise_level1incremental_gtp_v26_3.message_type.parse = TvbRange.uint

-- Display: Message Type
lseg_turquoise_level1incremental_gtp_v26_3.message_type.display = function(value)
  if value == 0x53 then
    return "Message Type: System Event Message (0x53)"
  end
  if value == 0x70 then
    return "Message Type: Instrument Directory Message (0x70)"
  end
  if value == 0x48 then
    return "Message Type: Instrument Status Message (0x48)"
  end
  if value == 0x69 then
    return "Message Type: Top Of Book Message (0x69)"
  end
  if value == 0x79 then
    return "Message Type: Order Book Clear Message (0x79)"
  end
  if value == 0x50 then
    return "Message Type: Trade Message (0x50)"
  end
  if value == 0x71 then
    return "Message Type: Trade Cross Message (0x71)"
  end
  if value == 0x77 then
    return "Message Type: Statistics Message (0x77)"
  end
  if value == 0x6A then
    return "Message Type: Statistics Update Message (0x6A)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
lseg_turquoise_level1incremental_gtp_v26_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.message_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.message_type.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New End Time: New time the session will end. The field will contain only spaces if Session Change
-- Reason is "0" or the Session Change Reason is not present. New End Time will be in terms of the
-- local time on the server (i.e., not UTC).

lseg_turquoise_level1incremental_gtp_v26_3.new_end_time = {}

-- Size: New End Time
lseg_turquoise_level1incremental_gtp_v26_3.new_end_time.size = 6

-- Display: New End Time
lseg_turquoise_level1incremental_gtp_v26_3.new_end_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New End Time: No Value"
  end

  if #value < 6 then
    return "New End Time: "..value
  end

  return "New End Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: New End Time
lseg_turquoise_level1incremental_gtp_v26_3.new_end_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.new_end_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_turquoise_level1incremental_gtp_v26_3.new_end_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New End Time: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.new_end_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Trades: Count of all trades for the day.

lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades = {}

-- Size: Number Of Trades
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.size = 4

-- Parse: Number Of Trades
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.parse = TvbRange.le_uint

-- Display: Number Of Trades
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.number_of_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Trades On Book Only: Count of trades for the day excluding off-book trades.

lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only = {}

-- Size: Number Of Trades On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.size = 4

-- Parse: Number Of Trades On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.parse = TvbRange.le_uint

-- Display: Number Of Trades On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.display = function(value)
  return "Number Of Trades On Book Only: "..value
end

-- Dissect: Number Of Trades On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.number_of_trades_on_book_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Limit Price: Price of the best sell limit order

lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price = {}

-- Size: Offer Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.size = 8

-- Display: Offer Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.display = function(value)
  return "Offer Limit Price: "..value
end

-- Translate: Offer Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Limit Price
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Limit Size: Aggregated size of all orders at the best sell limit price.

lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size = {}

-- Size: Offer Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.size = 8

-- Parse: Offer Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.parse = TvbRange.le_uint64

-- Display: Offer Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.display = function(value)
  return "Offer Limit Size: "..value
end

-- Translate: Offer Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Limit Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_limit_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Market Size: Aggregated size of all offer market orders. Value will be 0 if there are no
-- market orders.

lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size = {}

-- Size: Offer Market Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.size = 8

-- Parse: Offer Market Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.parse = TvbRange.le_uint64

-- Display: Offer Market Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.display = function(value)
  return "Offer Market Size: "..value
end

-- Translate: Offer Market Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Market Size
lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_market_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Closing Price Indicator: Not Applicable to Turquoise

lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator = {}

-- Size: Opening Closing Price Indicator
lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator.size = 1

-- Display: Opening Closing Price Indicator
lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Opening Closing Price Indicator: No Value"
  end

  return "Opening Closing Price Indicator: "..value
end

-- Dissect: Opening Closing Price Indicator
lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Opening Closing Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.opening_closing_price_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Type: Order book the status applies to.

lseg_turquoise_level1incremental_gtp_v26_3.order_book_type = {}

-- Size: Order Book Type
lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.size = 1

-- Parse: Order Book Type
lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.parse = TvbRange.uint

-- Display: Order Book Type
lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.labels = {
  [3] = "Order Book Type: Electronic (3)",
}

lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.display = function(value)
  return lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.labels[value] or "Order Book Type: Unknown("..value..")"
end

-- Dissect: Order Book Type
lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.order_book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Partition Id: Trading System's partition in which the instrument is traded.

lseg_turquoise_level1incremental_gtp_v26_3.partition_id = {}

-- Size: Partition Id
lseg_turquoise_level1incremental_gtp_v26_3.partition_id.size = 1

-- Display: Partition Id
lseg_turquoise_level1incremental_gtp_v26_3.partition_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Partition Id: No Value"
  end

  return "Partition Id: "..value
end

-- Dissect: Partition Id
lseg_turquoise_level1incremental_gtp_v26_3.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.partition_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_level1incremental_gtp_v26_3.partition_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Partition Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.partition_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Executed price

lseg_turquoise_level1incremental_gtp_v26_3.price = {}

-- Size: Price
lseg_turquoise_level1incremental_gtp_v26_3.price.size = 8

-- Display: Price
lseg_turquoise_level1incremental_gtp_v26_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
lseg_turquoise_level1incremental_gtp_v26_3.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
lseg_turquoise_level1incremental_gtp_v26_3.price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.price.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.reserved_1 = {}

-- Size: Reserved 1
lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.size = 1

-- Parse: Reserved 1
lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 12: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.reserved_12 = {}

-- Size: Reserved 12
lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.size = 12

-- Parse: Reserved 12
lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.reserved_2 = {}

-- Size: Reserved 2
lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.size = 2

-- Parse: Reserved 2
lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.reserved_4 = {}

-- Size: Reserved 4
lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.size = 4

-- Parse: Reserved 4
lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.reserved_8 = {}

-- Size: Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size = 8

-- Parse: Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 8: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8 = {}

-- Size: Second Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.size = 8

-- Parse: Second Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange: Market Identifier Code.

lseg_turquoise_level1incremental_gtp_v26_3.security_exchange = {}

-- Size: Security Exchange
lseg_turquoise_level1incremental_gtp_v26_3.security_exchange.size = 11

-- Display: Security Exchange
lseg_turquoise_level1incremental_gtp_v26_3.security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange: No Value"
  end

  return "Security Exchange: "..value
end

-- Dissect: Security Exchange
lseg_turquoise_level1incremental_gtp_v26_3.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.security_exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_level1incremental_gtp_v26_3.security_exchange.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Exchange: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Segment: Segment the instrument is assigned to.

lseg_turquoise_level1incremental_gtp_v26_3.segment = {}

-- Size: Segment
lseg_turquoise_level1incremental_gtp_v26_3.segment.size = 6

-- Display: Segment
lseg_turquoise_level1incremental_gtp_v26_3.segment.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Segment: No Value"
  end

  return "Segment: "..value
end

-- Dissect: Segment
lseg_turquoise_level1incremental_gtp_v26_3.segment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_level1incremental_gtp_v26_3.segment.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Segment: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first payload message

lseg_turquoise_level1incremental_gtp_v26_3.sequence_number = {}

-- Size: Sequence Number
lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.size = 4

-- Parse: Sequence Number
lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Change Reason: Reason the trading session changed.

lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason = {}

-- Size: Session Change Reason
lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.size = 1

-- Parse: Session Change Reason
lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.parse = TvbRange.uint

-- Display: Session Change Reason
lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.labels = {
  [0] = "Session Change Reason: Scheduled Transition (0)",
  [1] = "Session Change Reason: Extended By Market Ops (1)",
  [2] = "Session Change Reason: Shortened By Market Ops (2)",
  [3] = "Session Change Reason: Market Order Imbalance (3)",
  [4] = "Session Change Reason: Price Outside Range (4)",
  [5] = "Session Change Reason: Aesp Circuit Breaker Tripped (5)",
  [9] = "Session Change Reason: Unavailable (9)",
}

lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.display = function(value)
  return lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.labels[value] or "Session Change Reason: Unknown("..value..")"
end

-- Dissect: Session Change Reason
lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.session_change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Venue: Venue from which market data is received for the instrument

lseg_turquoise_level1incremental_gtp_v26_3.source_venue = {}

-- Size: Source Venue
lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size = 2

-- Parse: Source Venue
lseg_turquoise_level1incremental_gtp_v26_3.source_venue.parse = TvbRange.le_uint

-- Display: Source Venue
lseg_turquoise_level1incremental_gtp_v26_3.source_venue.labels = {
  [5] = "Source Venue: Turquoise Lit Order Book TGHL (5)",
  [6] = "Source Venue: Turquoise Dark Order Book TGHL (6)",
  [12] = "Source Venue: Turquoise Periodic Auctions Order Book TGHL (12)",
  [14] = "Source Venue: Turquoise Lit Order Book TGHE (14)",
  [15] = "Source Venue: Turquoise Dark Order Book TGHE (15)",
  [16] = "Source Venue: Turquoise Periodic Auctions Order Book TGHE (16)",
}

lseg_turquoise_level1incremental_gtp_v26_3.source_venue.display = function(value)
  return lseg_turquoise_level1incremental_gtp_v26_3.source_venue.labels[value] or "Source Venue: Unknown("..value..")"
end

-- Dissect: Source Venue
lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.source_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Static Circuit Breaker Tolerances: Static Circuit Breaker Tolerance (%) of the instrument.

lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances = {}

-- Size: Static Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.size = 8

-- Display: Static Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.display = function(value)
  return "Static Circuit Breaker Tolerances: "..value
end

-- Translate: Static Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Static Circuit Breaker Tolerances
lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.static_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Price: The value of price type statistics

lseg_turquoise_level1incremental_gtp_v26_3.statistic_price = {}

-- Size: Statistic Price
lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.size = 8

-- Display: Statistic Price
lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.display = function(value)
  return "Statistic Price: "..value
end

-- Translate: Statistic Price
lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Statistic Price
lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistic_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Size: The value of size type statistics.

lseg_turquoise_level1incremental_gtp_v26_3.statistic_size = {}

-- Size: Statistic Size
lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.size = 8

-- Parse: Statistic Size
lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.parse = TvbRange.le_uint64

-- Display: Statistic Size
lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.display = function(value)
  return "Statistic Size: "..value
end

-- Translate: Statistic Size
lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Statistic Size
lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistic_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Type: The statistic that is disseminated with this message instance:

lseg_turquoise_level1incremental_gtp_v26_3.statistic_type = {}

-- Size: Statistic Type
lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.size = 2

-- Parse: Statistic Type
lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.parse = TvbRange.le_uint

-- Display: Statistic Type
lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.labels = {
  [1] = "Statistic Type: Indicative Auction Uncrossing Data (1)",
  [4] = "Statistic Type: Trade High On Book (4)",
  [5] = "Statistic Type: Trade Low On Book (5)",
  [6] = "Statistic Type: Trade High All Trades (6)",
  [7] = "Statistic Type: Trade Low All Trades (7)",
  [8] = "Statistic Type: Fifty Two Week Trade High All Trades (8)",
  [9] = "Statistic Type: Fifty Two Week Trade Low All Trades (9)",
}

lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.display = function(value)
  return lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.labels[value] or "Statistic Type: Unknown("..value..")"
end

-- Dissect: Statistic Type
lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistic_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 8: Reserved for future use.

lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8 = {}

-- Size: Third Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.size = 8

-- Parse: Third Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Id: The tick structure applicable for the instrument.

lseg_turquoise_level1incremental_gtp_v26_3.tick_id = {}

-- Size: Tick Id
lseg_turquoise_level1incremental_gtp_v26_3.tick_id.size = 2

-- Display: Tick Id
lseg_turquoise_level1incremental_gtp_v26_3.tick_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Tick Id: No Value"
  end

  return "Tick Id: "..value
end

-- Dissect: Tick Id
lseg_turquoise_level1incremental_gtp_v26_3.tick_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.tick_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_level1incremental_gtp_v26_3.tick_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Tick Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.tick_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time the message was generated.

lseg_turquoise_level1incremental_gtp_v26_3.timestamp = {}

-- Size: Timestamp
lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size = 8

-- Parse: Timestamp
lseg_turquoise_level1incremental_gtp_v26_3.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.timestamp
  if lseg_turquoise_level1incremental_gtp_v26_3.timestamp_format == 3 then field = omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique identifier of the trade.

lseg_turquoise_level1incremental_gtp_v26_3.trade_id = {}

-- Size: Trade Id
lseg_turquoise_level1incremental_gtp_v26_3.trade_id.size = 8

-- Parse: Trade Id
lseg_turquoise_level1incremental_gtp_v26_3.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
lseg_turquoise_level1incremental_gtp_v26_3.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
lseg_turquoise_level1incremental_gtp_v26_3.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.trade_id.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.trade_id.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Qualifier: Qualifier of the trade.

lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier = {}

-- Size: Trade Qualifier
lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier.size = 1

-- Display: Trade Qualifier
lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Qualifier: No Value"
  end

  if value == " " then
    return "Trade Qualifier: Not Applicable (<whitespace>)"
  end
  if value == "T" then
    return "Trade Qualifier: Trade At Last (T)"
  end

  return "Trade Qualifier: Unknown("..value..")"
end

-- Dissect: Trade Qualifier
lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Trade Qualifier: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Type of the trade.

lseg_turquoise_level1incremental_gtp_v26_3.trade_type = {}

-- Size: Trade Type
lseg_turquoise_level1incremental_gtp_v26_3.trade_type.size = 1

-- Parse: Trade Type
lseg_turquoise_level1incremental_gtp_v26_3.trade_type.parse = TvbRange.uint

-- Display: Trade Type
lseg_turquoise_level1incremental_gtp_v26_3.trade_type.labels = {
  [0] = "Trade Type: Regular (0)",
  [2] = "Trade Type: Auction Trade (2)",
  [9] = "Trade Type: Trade Cancellation (9)",
}

lseg_turquoise_level1incremental_gtp_v26_3.trade_type.display = function(value)
  return lseg_turquoise_level1incremental_gtp_v26_3.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
lseg_turquoise_level1incremental_gtp_v26_3.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.trade_type.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.trade_type.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Current trading status of the instrument.

lseg_turquoise_level1incremental_gtp_v26_3.trading_status = {}

-- Size: Trading Status
lseg_turquoise_level1incremental_gtp_v26_3.trading_status.size = 1

-- Display: Trading Status
lseg_turquoise_level1incremental_gtp_v26_3.trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Status: No Value"
  end

  if value == "H" then
    return "Trading Status: Halted (H)"
  end
  if value == "J" then
    return "Trading Status: Halted Matching Partition Suspended (J)"
  end
  if value == "K" then
    return "Trading Status: Halted System Suspended (K)"
  end
  if value == "P" then
    return "Trading Status: Halted Regulatory Halt (P)"
  end
  if value == "T" then
    return "Trading Status: Regular Trading (T)"
  end
  if value == "t" then
    return "Trading Status: End Of Regular Trading (t)"
  end
  if value == "c" then
    return "Trading Status: Closed (c)"
  end
  if value == "2" then
    return "Trading Status: Suspended (2)"
  end
  if value == "w" then
    return "Trading Status: No Active Session (w)"
  end

  return "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
lseg_turquoise_level1incremental_gtp_v26_3.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_turquoise_level1incremental_gtp_v26_3.trading_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Status: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Time: Execution timestamp as reported by the supported market.

lseg_turquoise_level1incremental_gtp_v26_3.transaction_time = {}

-- Size: Transaction Time
lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.size = 8

-- Parse: Transaction Time
lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.transaction_time
  if lseg_turquoise_level1incremental_gtp_v26_3.timestamp_format == 3 then field = omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Turnover: Turnover of all trades for the day.

lseg_turquoise_level1incremental_gtp_v26_3.turnover = {}

-- Size: Turnover
lseg_turquoise_level1incremental_gtp_v26_3.turnover.size = 8

-- Display: Turnover
lseg_turquoise_level1incremental_gtp_v26_3.turnover.display = function(value)
  return "Turnover: "..value
end

-- Translate: Turnover
lseg_turquoise_level1incremental_gtp_v26_3.turnover.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover
lseg_turquoise_level1incremental_gtp_v26_3.turnover.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.turnover.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.turnover.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.turnover, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Turnover On Book Only: Turnover for the day excluding off-book trades.

lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only = {}

-- Size: Turnover On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.size = 8

-- Display: Turnover On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.display = function(value)
  return "Turnover On Book Only: "..value
end

-- Translate: Turnover On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.turnover_on_book_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Instrument Id: MTF symbol used by the source venue. It will contain the suffixes as
-- specified in the table below:

lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id = {}

-- Size: Venue Instrument Id
lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id.size = 11

-- Display: Venue Instrument Id
lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Instrument Id: No Value"
  end

  return "Venue Instrument Id: "..value
end

-- Dissect: Venue Instrument Id
lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Instrument Id: No Value"
  end

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.venue_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Of Execution: Not Applicable to Turquoise.

lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution = {}

-- Size: Venue Of Execution
lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.size = 1

-- Parse: Venue Of Execution
lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.parse = TvbRange.uint

-- Display: Venue Of Execution
lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.display = function(value)
  return "Venue Of Execution: "..value
end

-- Dissect: Venue Of Execution
lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.size
  local range = buffer(offset, length)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.venue_of_execution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Cumulative volume of all trades for the trading day.

lseg_turquoise_level1incremental_gtp_v26_3.volume = {}

-- Size: Volume
lseg_turquoise_level1incremental_gtp_v26_3.volume.size = 8

-- Parse: Volume
lseg_turquoise_level1incremental_gtp_v26_3.volume.parse = TvbRange.le_uint64

-- Display: Volume
lseg_turquoise_level1incremental_gtp_v26_3.volume.display = function(value)
  return "Volume: "..value
end

-- Translate: Volume
lseg_turquoise_level1incremental_gtp_v26_3.volume.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume
lseg_turquoise_level1incremental_gtp_v26_3.volume.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.volume.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.volume.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.volume.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume On Book Only: Cumulative volume for the trading day excluding off-book trades.

lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only = {}

-- Size: Volume On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.size = 8

-- Parse: Volume On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.parse = TvbRange.le_uint64

-- Display: Volume On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.display = function(value)
  return "Volume On Book Only: "..value
end

-- Translate: Volume On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.size
  local range = buffer(offset, length)
  local raw = lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.parse(range)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.volume_on_book_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap: Volume weighted average price for the day for all trades.

lseg_turquoise_level1incremental_gtp_v26_3.vwap = {}

-- Size: Vwap
lseg_turquoise_level1incremental_gtp_v26_3.vwap.size = 8

-- Display: Vwap
lseg_turquoise_level1incremental_gtp_v26_3.vwap.display = function(value)
  return "Vwap: "..value
end

-- Translate: Vwap
lseg_turquoise_level1incremental_gtp_v26_3.vwap.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap
lseg_turquoise_level1incremental_gtp_v26_3.vwap.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.vwap.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.vwap.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.vwap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap On Book Only: Volume weighted average price for the day excluding off-book trades.

lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only = {}

-- Size: Vwap On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.size = 8

-- Display: Vwap On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.display = function(value)
  return "Vwap On Book Only: "..value
end

-- Translate: Vwap On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap On Book Only
lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.translate(raw)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.vwap_on_book_only, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg Turquoise Level1Incremental Gtp 26.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Statistics Update Message: Contains a set of statistics that are not updated frequently

lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message = {}

-- Size: Statistics Update Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.auction_type.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.auction_info.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator.size

-- Display: Statistics Update Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Update Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Statistic Type: UInt16
  index, statistic_type = lseg_turquoise_level1incremental_gtp_v26_3.statistic_type.dissect(buffer, index, packet, parent)

  -- Statistic Price: Price
  index, statistic_price = lseg_turquoise_level1incremental_gtp_v26_3.statistic_price.dissect(buffer, index, packet, parent)

  -- Statistic Size: Size
  index, statistic_size = lseg_turquoise_level1incremental_gtp_v26_3.statistic_size.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_turquoise_level1incremental_gtp_v26_3.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Quantity: Size
  index, imbalance_quantity = lseg_turquoise_level1incremental_gtp_v26_3.imbalance_quantity.dissect(buffer, index, packet, parent)

  -- Auction Info: Byte
  index, auction_info = lseg_turquoise_level1incremental_gtp_v26_3.auction_info.dissect(buffer, index, packet, parent)

  -- Opening Closing Price Indicator: Byte
  index, opening_closing_price_indicator = lseg_turquoise_level1incremental_gtp_v26_3.opening_closing_price_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Update Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistics_update_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Message: Contains a set of statistics that are updated frequently, usually as a result
-- of executions

lseg_turquoise_level1incremental_gtp_v26_3.statistics_message = {}

-- Size: Statistics Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.volume.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.vwap.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.turnover.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.size

-- Display: Statistics Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Volume: Size4
  index, volume = lseg_turquoise_level1incremental_gtp_v26_3.volume.dissect(buffer, index, packet, parent)

  -- Volume On Book Only: Size4
  index, volume_on_book_only = lseg_turquoise_level1incremental_gtp_v26_3.volume_on_book_only.dissect(buffer, index, packet, parent)

  -- Vwap: Price4
  index, vwap = lseg_turquoise_level1incremental_gtp_v26_3.vwap.dissect(buffer, index, packet, parent)

  -- Vwap On Book Only: Price4
  index, vwap_on_book_only = lseg_turquoise_level1incremental_gtp_v26_3.vwap_on_book_only.dissect(buffer, index, packet, parent)

  -- Number Of Trades: UInt32
  index, number_of_trades = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades.dissect(buffer, index, packet, parent)

  -- Number Of Trades On Book Only: UInt32
  index, number_of_trades_on_book_only = lseg_turquoise_level1incremental_gtp_v26_3.number_of_trades_on_book_only.dissect(buffer, index, packet, parent)

  -- Turnover: Price4
  index, turnover = lseg_turquoise_level1incremental_gtp_v26_3.turnover.dissect(buffer, index, packet, parent)

  -- Turnover On Book Only: Price4
  index, turnover_on_book_only = lseg_turquoise_level1incremental_gtp_v26_3.turnover_on_book_only.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.statistics_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags

lseg_turquoise_level1incremental_gtp_v26_3.trade_flags = {}

-- Size: Trade Flags
lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.size = 1

-- Parse: Trade Flags
lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trade Cancellation flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Trade Cancellation"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.bits = function(range, value, packet, parent)

  -- Trade Cancellation: 1 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_cancellation, range, value)

  -- Unused 7: 7 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_7, range, value)
end

-- Dissect: Trade Flags
lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.size
  local range = buffer(offset, size)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_flags, range, display)

  if show.structs then
    lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Cross Message: Sent to indicate a cross trade execution

lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message = {}

-- Size: Trade Cross Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.executed_size.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.price.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.trade_id.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.cross_id.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.cross_type.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.size

-- Display: Trade Cross Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cross Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Executed Size: Size
  index, executed_size = lseg_turquoise_level1incremental_gtp_v26_3.executed_size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_turquoise_level1incremental_gtp_v26_3.price.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size
  end

  -- Trade Id: UInt64
  index, trade_id = lseg_turquoise_level1incremental_gtp_v26_3.trade_id.dissect(buffer, index, packet, parent)

  -- Cross Id: Alpha
  index, cross_id = lseg_turquoise_level1incremental_gtp_v26_3.cross_id.dissect(buffer, index, packet, parent)

  -- Cross Type: UInt8
  index, cross_type = lseg_turquoise_level1incremental_gtp_v26_3.cross_type.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 2 fields
  index, trade_flags = lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cross Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_cross_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: Sent to indicate trades executed on supported markets

lseg_turquoise_level1incremental_gtp_v26_3.trade_message = {}

-- Size: Trade Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.executed_size.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.price.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.trade_id.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.trade_type.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.auction_type.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier.size

-- Display: Trade Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_turquoise_level1incremental_gtp_v26_3.transaction_time.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Executed Size: Size
  index, executed_size = lseg_turquoise_level1incremental_gtp_v26_3.executed_size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_turquoise_level1incremental_gtp_v26_3.price.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: UInt8
  index, venue_of_execution = lseg_turquoise_level1incremental_gtp_v26_3.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Reserved 1: UInt8
  if show.padding then
    index, reserved_1 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.size
  end

  -- Reserved 2: UInt16
  if show.padding then
    index, reserved_2 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_2.size
  end

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.size
  end

  -- Trade Id: UInt64
  index, trade_id = lseg_turquoise_level1incremental_gtp_v26_3.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Type: UInt8
  index, trade_type = lseg_turquoise_level1incremental_gtp_v26_3.trade_type.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_turquoise_level1incremental_gtp_v26_3.auction_type.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 2 fields
  index, trade_flags = lseg_turquoise_level1incremental_gtp_v26_3.trade_flags.dissect(buffer, index, packet, parent)

  -- Hidden Execution Indicator: UInt8
  index, hidden_execution_indicator = lseg_turquoise_level1incremental_gtp_v26_3.hidden_execution_indicator.dissect(buffer, index, packet, parent)

  -- Trade Qualifier: Byte
  index, trade_qualifier = lseg_turquoise_level1incremental_gtp_v26_3.trade_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
lseg_turquoise_level1incremental_gtp_v26_3.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.trade_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Clear Message: Sent to instruct recipients to remove all orders from the order book
-- for the specified instrument

lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message = {}

-- Size: Order Book Clear Message
lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.size

-- Display: Order Book Clear Message
lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.order_book_clear_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Book Flags

lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags = {}

-- Size: Top Of Book Flags
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.size = 1

-- Parse: Top Of Book Flags
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.parse = TvbRange.le_uint

-- Display: Top Of Book Flags
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Bid Depth flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Bid Depth"
  end
  -- Is Offer Depth flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Offer Depth"
  end
  -- Is Retail Lp flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Retail Lp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Top Of Book Flags
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.bits = function(range, value, packet, parent)

  -- Bid Depth: 1 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.bid_depth, range, value)

  -- Offer Depth: 1 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.offer_depth, range, value)

  -- Retail Lp: 1 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.retail_lp, range, value)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_5, range, value)
end

-- Dissect: Top Of Book Flags
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.size
  local range = buffer(offset, size)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.top_of_book_flags, range, display)

  if show.structs then
    lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Top Of Book Message: Used to update the level 1 service following any change to the consolidated
-- Best Bid and Offer

lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message = {}

-- Size: Top Of Book Message
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.size

-- Display: Top Of Book Message
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book Message
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Bid Market Size: Size
  index, bid_market_size = lseg_turquoise_level1incremental_gtp_v26_3.bid_market_size.dissect(buffer, index, packet, parent)

  -- Bid Limit Price: Price
  index, bid_limit_price = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_price.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size
  end

  -- Bid Limit Size: Size
  index, bid_limit_size = lseg_turquoise_level1incremental_gtp_v26_3.bid_limit_size.dissect(buffer, index, packet, parent)

  -- Offer Market Size: Size
  index, offer_market_size = lseg_turquoise_level1incremental_gtp_v26_3.offer_market_size.dissect(buffer, index, packet, parent)

  -- Offer Limit Price: Price
  index, offer_limit_price = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_price.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: Price
  if show.padding then
    index, second_reserved_8 = lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.size
  end

  -- Offer Limit Size: Size
  index, offer_limit_size = lseg_turquoise_level1incremental_gtp_v26_3.offer_limit_size.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.dissect(buffer, index, packet, parent)

  -- Top Of Book Flags: Struct of 4 fields
  index, top_of_book_flags = lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Book Message
lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.top_of_book_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Status Message: Used to communicate scheduled and unscheduled session changes

lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message = {}

-- Size: Instrument Status Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.trading_status.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.new_end_time.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.size

-- Display: Instrument Status Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Status Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_turquoise_level1incremental_gtp_v26_3.trading_status.dissect(buffer, index, packet, parent)

  -- Session Change Reason: UInt8
  index, session_change_reason = lseg_turquoise_level1incremental_gtp_v26_3.session_change_reason.dissect(buffer, index, packet, parent)

  -- New End Time: Time
  index, new_end_time = lseg_turquoise_level1incremental_gtp_v26_3.new_end_time.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_turquoise_level1incremental_gtp_v26_3.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Status Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.instrument_status_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Allowed Book Types: Allowed Book Types Flags

lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types = {}

-- Size: Allowed Book Types
lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.size = 1

-- Parse: Allowed Book Types
lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.parse = TvbRange.le_uint

-- Display: Allowed Book Types
lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Electronic Order Book flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Electronic Order Book"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Allowed Book Types
lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.bits = function(range, value, packet, parent)

  -- Unused 3: 3 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_3, range, value)

  -- Electronic Order Book: 1 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.electronic_order_book, range, value)

  -- Unused 4: 4 Bit
  tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unused_4, range, value)
end

-- Dissect: Allowed Book Types
lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.dissect = function(buffer, offset, packet, parent)
  local size = lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.size
  local range = buffer(offset, size)
  local value = lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.parse(range)
  local display = lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.allowed_book_types, range, display)

  if show.structs then
    lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Instrument Directory Message: Used to disseminate a common and limited set of data for all
-- configured instrument types, except strategy instruments, on the real-time channels

lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message = {}

-- Size: Instrument Directory Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.instrument.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.isin.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.tick_id.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.segment.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.security_exchange.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.currency.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.partition_id.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.size

-- Display: Instrument Directory Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_turquoise_level1incremental_gtp_v26_3.instrument.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = lseg_turquoise_level1incremental_gtp_v26_3.isin.dissect(buffer, index, packet, parent)

  -- Allowed Book Types: Struct of 3 fields
  index, allowed_book_types = lseg_turquoise_level1incremental_gtp_v26_3.allowed_book_types.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  -- Venue Instrument Id: Alpha
  index, venue_instrument_id = lseg_turquoise_level1incremental_gtp_v26_3.venue_instrument_id.dissect(buffer, index, packet, parent)

  -- Tick Id: Alpha
  index, tick_id = lseg_turquoise_level1incremental_gtp_v26_3.tick_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_8.size
  end

  -- Dynamic Circuit Breaker Tolerances: Price
  index, dynamic_circuit_breaker_tolerances = lseg_turquoise_level1incremental_gtp_v26_3.dynamic_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Static Circuit Breaker Tolerances: Price
  index, static_circuit_breaker_tolerances = lseg_turquoise_level1incremental_gtp_v26_3.static_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = lseg_turquoise_level1incremental_gtp_v26_3.segment.dissect(buffer, index, packet, parent)

  -- Reserved 12: Alpha
  if show.padding then
    index, reserved_12 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_12.size
  end

  -- Security Exchange: Alpha
  index, security_exchange = lseg_turquoise_level1incremental_gtp_v26_3.security_exchange.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = lseg_turquoise_level1incremental_gtp_v26_3.currency.dissect(buffer, index, packet, parent)

  -- Partition Id: Byte
  index, partition_id = lseg_turquoise_level1incremental_gtp_v26_3.partition_id.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_4.size
  end

  -- Average Daily Turnover Adt: Price4
  index, average_daily_turnover_adt = lseg_turquoise_level1incremental_gtp_v26_3.average_daily_turnover_adt.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: Price
  if show.padding then
    index, second_reserved_8 = lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.second_reserved_8.size
  end

  -- Reserved 1: UInt8
  if show.padding then
    index, reserved_1 = lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.reserved_1.size
  end

  -- Third Reserved 8: Price
  if show.padding then
    index, third_reserved_8 = lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.third_reserved_8.size
  end

  -- Fourth Reserved 8: Price
  if show.padding then
    index, fourth_reserved_8 = lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_turquoise_level1incremental_gtp_v26_3.fourth_reserved_8.size
  end

  return index
end

-- Dissect: Instrument Directory Message
lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.instrument_directory_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Sent to indicate the start and end of the day.

lseg_turquoise_level1incremental_gtp_v26_3.system_event_message = {}

-- Size: System Event Message
lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.size =
  lseg_turquoise_level1incremental_gtp_v26_3.timestamp.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.event_code.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.source_venue.size

-- Display: System Event Message
lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_turquoise_level1incremental_gtp_v26_3.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Byte
  index, event_code = lseg_turquoise_level1incremental_gtp_v26_3.event_code.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_turquoise_level1incremental_gtp_v26_3.source_venue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.system_event_message, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

lseg_turquoise_level1incremental_gtp_v26_3.payload = {}

-- Dissect: Payload
lseg_turquoise_level1incremental_gtp_v26_3.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect System Event Message
  if message_type == 0x53 then
    return lseg_turquoise_level1incremental_gtp_v26_3.system_event_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Directory Message
  if message_type == 0x70 then
    return lseg_turquoise_level1incremental_gtp_v26_3.instrument_directory_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Status Message
  if message_type == 0x48 then
    return lseg_turquoise_level1incremental_gtp_v26_3.instrument_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Of Book Message
  if message_type == 0x69 then
    return lseg_turquoise_level1incremental_gtp_v26_3.top_of_book_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x79 then
    return lseg_turquoise_level1incremental_gtp_v26_3.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Message
  if message_type == 0x50 then
    return lseg_turquoise_level1incremental_gtp_v26_3.trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Cross Message
  if message_type == 0x71 then
    return lseg_turquoise_level1incremental_gtp_v26_3.trade_cross_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x77 then
    return lseg_turquoise_level1incremental_gtp_v26_3.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Update Message
  if message_type == 0x6A then
    return lseg_turquoise_level1incremental_gtp_v26_3.statistics_update_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Gtp Udp Message Header

lseg_turquoise_level1incremental_gtp_v26_3.message_header = {}

-- Size: Message Header
lseg_turquoise_level1incremental_gtp_v26_3.message_header.size =
  lseg_turquoise_level1incremental_gtp_v26_3.message_length.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.message_type.size

-- Display: Message Header
lseg_turquoise_level1incremental_gtp_v26_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_turquoise_level1incremental_gtp_v26_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = lseg_turquoise_level1incremental_gtp_v26_3.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 9 values
  index, message_type = lseg_turquoise_level1incremental_gtp_v26_3.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_turquoise_level1incremental_gtp_v26_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_header, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

lseg_turquoise_level1incremental_gtp_v26_3.message = {}

-- Display: Message
lseg_turquoise_level1incremental_gtp_v26_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_turquoise_level1incremental_gtp_v26_3.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and lseg_turquoise_level1incremental_gtp_v26_3.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message_sequence_number, UInt64.new(lseg_turquoise_level1incremental_gtp_v26_3.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lseg_turquoise_level1incremental_gtp_v26_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 9 branches
  index = lseg_turquoise_level1incremental_gtp_v26_3.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
lseg_turquoise_level1incremental_gtp_v26_3.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_turquoise_level1incremental_gtp_v26_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_turquoise_level1incremental_gtp_v26_3.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Unit Header

lseg_turquoise_level1incremental_gtp_v26_3.unit_header = {}

-- Size: Unit Header
lseg_turquoise_level1incremental_gtp_v26_3.unit_header.size =
  lseg_turquoise_level1incremental_gtp_v26_3.length.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.message_count.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.size + 
  lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.size

-- Display: Unit Header
lseg_turquoise_level1incremental_gtp_v26_3.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
lseg_turquoise_level1incremental_gtp_v26_3.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = lseg_turquoise_level1incremental_gtp_v26_3.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = lseg_turquoise_level1incremental_gtp_v26_3.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: 1 Byte Ascii String
  index, market_data_group = lseg_turquoise_level1incremental_gtp_v26_3.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = lseg_turquoise_level1incremental_gtp_v26_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  lseg_turquoise_level1incremental_gtp_v26_3.packet_sequence = sequence_number

  return index
end

-- Dissect: Unit Header
lseg_turquoise_level1incremental_gtp_v26_3.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3.fields.unit_header, buffer(offset, 0))
    local index = lseg_turquoise_level1incremental_gtp_v26_3.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_turquoise_level1incremental_gtp_v26_3.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_turquoise_level1incremental_gtp_v26_3.unit_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Gtp Udp Packet

lseg_turquoise_level1incremental_gtp_v26_3.packet = {}

-- Verify required size of Udp packet
lseg_turquoise_level1incremental_gtp_v26_3.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_turquoise_level1incremental_gtp_v26_3.unit_header.size
end

-- Dissect Packet
lseg_turquoise_level1incremental_gtp_v26_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Unit Header: Struct of 4 fields
  index, unit_header = lseg_turquoise_level1incremental_gtp_v26_3.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 3 then
      parent:add_proto_expert_info(omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_turquoise_level1incremental_gtp_v26_3.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_lseg_turquoise_level1incremental_gtp_v26_3.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_lseg_turquoise_level1incremental_gtp_v26_3.init()
end

-- Dissector for Lseg Turquoise Level1Incremental Gtp 26.3
function omi_lseg_turquoise_level1incremental_gtp_v26_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_turquoise_level1incremental_gtp_v26_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_turquoise_level1incremental_gtp_v26_3, buffer(), omi_lseg_turquoise_level1incremental_gtp_v26_3.description, "("..buffer:len().." Bytes)")
  return lseg_turquoise_level1incremental_gtp_v26_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_turquoise_level1incremental_gtp_v26_3.packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local message_type = buffer(10, 1):uint()

  -- System Event Message
  if message_type == 0x53 then
    return true
  end

  -- Instrument Directory Message
  if message_type == 0x70 then
    return true
  end

  -- Instrument Status Message
  if message_type == 0x48 then
    return true
  end

  -- Top Of Book Message
  if message_type == 0x69 then
    return true
  end

  -- Order Book Clear Message
  if message_type == 0x79 then
    return true
  end

  -- Trade Message
  if message_type == 0x50 then
    return true
  end

  -- Trade Cross Message
  if message_type == 0x71 then
    return true
  end

  -- Statistics Message
  if message_type == 0x77 then
    return true
  end

  -- Statistics Update Message
  if message_type == 0x6A then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg Turquoise Level1Incremental Gtp 26.3 (Udp)
local function omi_lseg_turquoise_level1incremental_gtp_v26_3_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_turquoise_level1incremental_gtp_v26_3.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not lseg_turquoise_level1incremental_gtp_v26_3.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_turquoise_level1incremental_gtp_v26_3
  omi_lseg_turquoise_level1incremental_gtp_v26_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg Turquoise Level1Incremental Gtp 26.3
omi_lseg_turquoise_level1incremental_gtp_v26_3:register_heuristic("udp", omi_lseg_turquoise_level1incremental_gtp_v26_3_udp_heuristic)

-- Register Lseg Turquoise Level1Incremental Gtp 26.3 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_lseg_turquoise_level1incremental_gtp_v26_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 26.3
--   Date: Tuesday, March 3, 2026
--   Specification: gtp-002-technical-guide-turquoise-issue-26-3.pdf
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
