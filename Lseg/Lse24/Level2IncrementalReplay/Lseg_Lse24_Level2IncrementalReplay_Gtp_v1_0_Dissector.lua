-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Protocol
local omi_lseg_lse24_level2incrementalreplay_gtp_v1_0 = Proto("Omi.Lseg.Lse24.Level2IncrementalReplay.Gtp.v1.0", "Lseg Lse24 Level2IncrementalReplay Gtp 1.0")

-- Protocol table
local lseg_lse24_level2incrementalreplay_gtp_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Fields
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.allowed_book_types = ProtoField.new("Allowed Book Types", "lseg.lse24.level2incrementalreplay.gtp.v1.0.allowedbooktypes", ftypes.STRING, nil, nil, nil, "Defines the order-book types that are allowed for the instrument")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.auction_info = ProtoField.new("Auction Info", "lseg.lse24.level2incrementalreplay.gtp.v1.0.auctioninfo", ftypes.STRING, nil, nil, nil, "Populated if the Statistic Type is 1.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.auction_type = ProtoField.new("Auction Type", "lseg.lse24.level2incrementalreplay.gtp.v1.0.auctiontype", ftypes.STRING, nil, nil, nil, "The value in this field is only relevant when Trade Type is 1.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.average_daily_turnover_adt = ProtoField.new("Average Daily Turnover Adt", "lseg.lse24.level2incrementalreplay.gtp.v1.0.averagedailyturnoveradt", ftypes.DOUBLE, nil, nil, nil, "Not Applicable to LSE.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_bid_price = ProtoField.new("Best Bid Price", "lseg.lse24.level2incrementalreplay.gtp.v1.0.bestbidprice", ftypes.DOUBLE, nil, nil, nil, "Price of best visible bid available on the book at execution completion. Value will be set to -1 if top of the book is not disclosed. Value will be set to 0 in case of market order is on top of the book.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_bid_size = ProtoField.new("Best Bid Size", "lseg.lse24.level2incrementalreplay.gtp.v1.0.bestbidsize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all orders at the best buy price available on the book at execution completion. Value will be set to -1 if top of the book is not disclosed.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_offer_price = ProtoField.new("Best Offer Price", "lseg.lse24.level2incrementalreplay.gtp.v1.0.bestofferprice", ftypes.DOUBLE, nil, nil, nil, "Price of best visible offer available on the book at execution completion. Value will be set to -1 if top of the book is not disclosed. Value will be set to 0 in case of market order is on top of the book.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_offer_size = ProtoField.new("Best Offer Size", "lseg.lse24.level2incrementalreplay.gtp.v1.0.bestoffersize", ftypes.DOUBLE, nil, nil, nil, "Aggregated size of all orders at the best sell price available on the book at execution completion. Value will be set to -1 if top of the book is not disclosed.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.count = ProtoField.new("Count", "lseg.lse24.level2incrementalreplay.gtp.v1.0.count", ftypes.UINT32, nil, nil, nil, "Number of messages to be resent.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.currency = ProtoField.new("Currency", "lseg.lse24.level2incrementalreplay.gtp.v1.0.currency", ftypes.STRING, nil, nil, nil, "Currency Code as per ISO 4217.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.deleted_order_quantity = ProtoField.new("Deleted Order Quantity", "lseg.lse24.level2incrementalreplay.gtp.v1.0.deletedorderquantity", ftypes.DOUBLE, nil, nil, nil, "Order Quantity deleted due to Self Execution Prevention (SEP) during an execution.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.dynamic_circuit_breaker_tolerances = ProtoField.new("Dynamic Circuit Breaker Tolerances", "lseg.lse24.level2incrementalreplay.gtp.v1.0.dynamiccircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Dynamic Circuit Breaker Tolerance (%) of the instrument.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.electronic_order_book = ProtoField.new("Electronic Order Book", "lseg.lse24.level2incrementalreplay.gtp.v1.0.electronicorderbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.event_code = ProtoField.new("Event Code", "lseg.lse24.level2incrementalreplay.gtp.v1.0.eventcode", ftypes.STRING, nil, nil, nil, "Start or end of day event code.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.executed_size = ProtoField.new("Executed Size", "lseg.lse24.level2incrementalreplay.gtp.v1.0.executedsize", ftypes.DOUBLE, nil, nil, nil, "Total executed quantity.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.far_price = ProtoField.new("Far Price", "lseg.lse24.level2incrementalreplay.gtp.v1.0.farprice", ftypes.DOUBLE, nil, nil, nil, "Far price is the highest price at which volume is depleted as part of the Matching Engine event in case of an aggressing buy order, or the lowest price at which volume is depleted in case of an aggressing sell order. Determined by considering all trades in one Matching Engine event.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.first_message = ProtoField.new("First Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.firstmessage", ftypes.UINT32, nil, nil, nil, "Sequence number of the first message in range to be retransmitted.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.fourth_reserved_8 = ProtoField.new("Fourth Reserved 8", "lseg.lse24.level2incrementalreplay.gtp.v1.0.fourthreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.hidden_execution_indicator = ProtoField.new("Hidden Execution Indicator", "lseg.lse24.level2incrementalreplay.gtp.v1.0.hiddenexecutionindicator", ftypes.UINT8, nil, nil, nil, "For London Stock Exchange, during continuous trading and CPX session, 1[2] will be sent for execution of visible[hidden] quantities. For London Stock Exchange Auction Trades, 0 will be sent indicating 'Not Applicable' (N/A).")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.imbalance_quantity = ProtoField.new("Imbalance Quantity", "lseg.lse24.level2incrementalreplay.gtp.v1.0.imbalancequantity", ftypes.DOUBLE, nil, nil, nil, "Quantity that is eligible to be matched at the indicative price but will not be matched.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.indicative_non_executable_quote_book = ProtoField.new("Indicative Non Executable Quote Book", "lseg.lse24.level2incrementalreplay.gtp.v1.0.indicativenonexecutablequotebook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Firm Quote Book")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.instrument = ProtoField.new("Instrument", "lseg.lse24.level2incrementalreplay.gtp.v1.0.instrument", ftypes.UINT64, nil, nil, nil, "GTP Instrument identifier.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.isin = ProtoField.new("Isin", "lseg.lse24.level2incrementalreplay.gtp.v1.0.isin", ftypes.STRING, nil, nil, nil, "ISIN Code of an instrument.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.length = ProtoField.new("Length", "lseg.lse24.level2incrementalreplay.gtp.v1.0.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.login_status = ProtoField.new("Login Status", "lseg.lse24.level2incrementalreplay.gtp.v1.0.loginstatus", ftypes.STRING, nil, nil, nil, "Status of the login request.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.market_data_group = ProtoField.new("Market Data Group", "lseg.lse24.level2incrementalreplay.gtp.v1.0.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the payload messages relate to")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_count = ProtoField.new("Message Count", "lseg.lse24.level2incrementalreplay.gtp.v1.0.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that will follow the header")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_length = ProtoField.new("Message Length", "lseg.lse24.level2incrementalreplay.gtp.v1.0.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message including this field")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_type = ProtoField.new("Message Type", "lseg.lse24.level2incrementalreplay.gtp.v1.0.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.new_end_time = ProtoField.new("New End Time", "lseg.lse24.level2incrementalreplay.gtp.v1.0.newendtime", ftypes.STRING, nil, nil, nil, "New time the session will end. The field will contain only spaces if Session Change Reason is '0' or the Session Change Reason is not present. New End Time will be in terms of the local time on the server (i.e., not UTC).")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.new_price = ProtoField.new("New Price", "lseg.lse24.level2incrementalreplay.gtp.v1.0.newprice", ftypes.DOUBLE, nil, nil, nil, "New price of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.new_quantity = ProtoField.new("New Quantity", "lseg.lse24.level2incrementalreplay.gtp.v1.0.newquantity", ftypes.DOUBLE, nil, nil, nil, "New displayed quantity of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.number_of_trades = ProtoField.new("Number Of Trades", "lseg.lse24.level2incrementalreplay.gtp.v1.0.numberoftrades", ftypes.UINT32, nil, nil, nil, "Count of all trades for the day.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.number_of_trades_on_book_only = ProtoField.new("Number Of Trades On Book Only", "lseg.lse24.level2incrementalreplay.gtp.v1.0.numberoftradesonbookonly", ftypes.UINT32, nil, nil, nil, "Count of trades for the day excluding off-book trades.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.off_book = ProtoField.new("Off Book", "lseg.lse24.level2incrementalreplay.gtp.v1.0.offbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Off-book")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.opening_closing_price_indicator = ProtoField.new("Opening Closing Price Indicator", "lseg.lse24.level2incrementalreplay.gtp.v1.0.openingclosingpriceindicator", ftypes.STRING, nil, nil, nil, "Populated if the Statistic Type is 2 or 3.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_book_type = ProtoField.new("Order Book Type", "lseg.lse24.level2incrementalreplay.gtp.v1.0.orderbooktype", ftypes.UINT8, nil, nil, nil, "Order book the status applies to.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_id = ProtoField.new("Order Id", "lseg.lse24.level2incrementalreplay.gtp.v1.0.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_modify_flags = ProtoField.new("Order Modify Flags", "lseg.lse24.level2incrementalreplay.gtp.v1.0.ordermodifyflags", ftypes.STRING)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_type = ProtoField.new("Order Type", "lseg.lse24.level2incrementalreplay.gtp.v1.0.ordertype", ftypes.UINT8, nil, nil, nil, "Type of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.participant = ProtoField.new("Participant", "lseg.lse24.level2incrementalreplay.gtp.v1.0.participant", ftypes.STRING, nil, nil, nil, "Identity of trading participant that submitted the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.partition_id = ProtoField.new("Partition Id", "lseg.lse24.level2incrementalreplay.gtp.v1.0.partitionid", ftypes.STRING, nil, nil, nil, "Trading System's partition in which the instrument is traded.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.previous_price = ProtoField.new("Previous Price", "lseg.lse24.level2incrementalreplay.gtp.v1.0.previousprice", ftypes.DOUBLE, nil, nil, nil, "Previous price of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.previous_quantity = ProtoField.new("Previous Quantity", "lseg.lse24.level2incrementalreplay.gtp.v1.0.previousquantity", ftypes.DOUBLE, nil, nil, nil, "Previous displayed quantity of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.price = ProtoField.new("Price", "lseg.lse24.level2incrementalreplay.gtp.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "Limit price of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.priority_flag = ProtoField.new("Priority Flag", "lseg.lse24.level2incrementalreplay.gtp.v1.0.priorityflag", ftypes.UINT8, {[0]="Priority Lost", [1]="Priority Retained"}, base.DEC, 0x01)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.private_rfq = ProtoField.new("Private Rfq", "lseg.lse24.level2incrementalreplay.gtp.v1.0.privaterfq", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_status = ProtoField.new("Replay Status", "lseg.lse24.level2incrementalreplay.gtp.v1.0.replaystatus", ftypes.STRING, nil, nil, nil, "Status of the replay request.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.request_id = ProtoField.new("Request Id", "lseg.lse24.level2incrementalreplay.gtp.v1.0.requestid", ftypes.UINT32, nil, nil, nil, "The value set in this will be echoed back in the corresponding Replay Response. The system will not validate uniqueness of the set value.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_1 = ProtoField.new("Reserved 1", "lseg.lse24.level2incrementalreplay.gtp.v1.0.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_12 = ProtoField.new("Reserved 12", "lseg.lse24.level2incrementalreplay.gtp.v1.0.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_4 = ProtoField.new("Reserved 4", "lseg.lse24.level2incrementalreplay.gtp.v1.0.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_7 = ProtoField.new("Reserved 7", "lseg.lse24.level2incrementalreplay.gtp.v1.0.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_8 = ProtoField.new("Reserved 8", "lseg.lse24.level2incrementalreplay.gtp.v1.0.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.rfq_id = ProtoField.new("Rfq Id", "lseg.lse24.level2incrementalreplay.gtp.v1.0.rfqid", ftypes.STRING, nil, nil, nil, "Unique ID assigned to a particular RFQ by the system. Only relevant when Order Book Type is 4 = Private RFQ.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "lseg.lse24.level2incrementalreplay.gtp.v1.0.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.security_exchange = ProtoField.new("Security Exchange", "lseg.lse24.level2incrementalreplay.gtp.v1.0.securityexchange", ftypes.STRING, nil, nil, nil, "Not Applicable to LSE")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.segment = ProtoField.new("Segment", "lseg.lse24.level2incrementalreplay.gtp.v1.0.segment", ftypes.STRING, nil, nil, nil, "Segment the instrument is assigned to.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.lse24.level2incrementalreplay.gtp.v1.0.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the first payload message")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.session_change_reason = ProtoField.new("Session Change Reason", "lseg.lse24.level2incrementalreplay.gtp.v1.0.sessionchangereason", ftypes.UINT8, nil, nil, nil, "Reason the trading session changed.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.side = ProtoField.new("Side", "lseg.lse24.level2incrementalreplay.gtp.v1.0.side", ftypes.STRING, nil, nil, nil, "Side of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.size = ProtoField.new("Size", "lseg.lse24.level2incrementalreplay.gtp.v1.0.size", ftypes.DOUBLE, nil, nil, nil, "Displayed Size of the order.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.source_venue = ProtoField.new("Source Venue", "lseg.lse24.level2incrementalreplay.gtp.v1.0.sourcevenue", ftypes.UINT16, nil, nil, nil, "Venue from which market data is received for the instrument.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.static_circuit_breaker_tolerances = ProtoField.new("Static Circuit Breaker Tolerances", "lseg.lse24.level2incrementalreplay.gtp.v1.0.staticcircuitbreakertolerances", ftypes.DOUBLE, nil, nil, nil, "Static Circuit Breaker Tolerance (%) of the instrument.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistic_price = ProtoField.new("Statistic Price", "lseg.lse24.level2incrementalreplay.gtp.v1.0.statisticprice", ftypes.DOUBLE, nil, nil, nil, "The value of price type statistics. If the Opening or Closing Price is cleared manually by the venue, '-1' will be stamped.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistic_size = ProtoField.new("Statistic Size", "lseg.lse24.level2incrementalreplay.gtp.v1.0.statisticsize", ftypes.DOUBLE, nil, nil, nil, "The value of size type statistics.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistic_type = ProtoField.new("Statistic Type", "lseg.lse24.level2incrementalreplay.gtp.v1.0.statistictype", ftypes.UINT16, nil, nil, nil, "The statistic that is disseminated with this message instance.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.tcp_unit = ProtoField.new("Tcp Unit", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tcpunit", ftypes.STRING, nil, nil, nil, "One unit on the tcp stream: the unit header and its payload messages")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "lseg.lse24.level2incrementalreplay.gtp.v1.0.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.tick_id = ProtoField.new("Tick Id", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tickid", ftypes.STRING, nil, nil, nil, "The tick structure applicable for the instrument.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.timestamp_utc = ProtoField.new("Timestamp", "lseg.lse24.level2incrementalreplay.gtp.v1.0.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.timestamp = ProtoField.new("Timestamp", "lseg.lse24.level2incrementalreplay.gtp.v1.0.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.total_executed_quantity = ProtoField.new("Total Executed Quantity", "lseg.lse24.level2incrementalreplay.gtp.v1.0.totalexecutedquantity", ftypes.DOUBLE, nil, nil, nil, "Total quantity executed (visible & hidden quantity).")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.total_hidden_executed_quantity = ProtoField.new("Total Hidden Executed Quantity", "lseg.lse24.level2incrementalreplay.gtp.v1.0.totalhiddenexecutedquantity", ftypes.DOUBLE, nil, nil, nil, "Total hidden order quantity executed (hidden quantity).")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_cancellation = ProtoField.new("Trade Cancellation", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradecancellation", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_correction = ProtoField.new("Trade Correction", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradecorrection", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_flags = ProtoField.new("Trade Flags", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradeflags", ftypes.STRING)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_id = ProtoField.new("Trade Id", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradeid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the trade.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_qualifier = ProtoField.new("Trade Qualifier", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradequalifier", ftypes.STRING, nil, nil, nil, "Qualifier of the trade.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_summary_side = ProtoField.new("Trade Summary Side", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradesummaryside", ftypes.STRING, nil, nil, nil, "The side of the visible passive order(s) that triggered the trade summary.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_type = ProtoField.new("Trade Type", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradetype", ftypes.UINT8, nil, nil, nil, "Type of the trade.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trading_status = ProtoField.new("Trading Status", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradingstatus", ftypes.STRING, nil, nil, nil, "Current Trading status of the Instrument. Populated only when the message is sent at the end of individual order book snapshots during a trading session.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.transaction_time_utc = ProtoField.new("Transaction Time", "lseg.lse24.level2incrementalreplay.gtp.v1.0.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction execution timestamp as reported by the upstream system.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.transaction_time = ProtoField.new("Transaction Time", "lseg.lse24.level2incrementalreplay.gtp.v1.0.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction execution timestamp as reported by the upstream system.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.turnover = ProtoField.new("Turnover", "lseg.lse24.level2incrementalreplay.gtp.v1.0.turnover", ftypes.DOUBLE, nil, nil, nil, "Turnover of all trades for the day.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.turnover_on_book_only = ProtoField.new("Turnover On Book Only", "lseg.lse24.level2incrementalreplay.gtp.v1.0.turnoveronbookonly", ftypes.DOUBLE, nil, nil, nil, "Turnover for the day excluding off-book trades.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_1 = ProtoField.new("Unused 1", "lseg.lse24.level2incrementalreplay.gtp.v1.0.unused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Reserved")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_3 = ProtoField.new("Unused 3", "lseg.lse24.level2incrementalreplay.gtp.v1.0.unused3", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_6 = ProtoField.new("Unused 6", "lseg.lse24.level2incrementalreplay.gtp.v1.0.unused6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_7 = ProtoField.new("Unused 7", "lseg.lse24.level2incrementalreplay.gtp.v1.0.unused7", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.username = ProtoField.new("Username", "lseg.lse24.level2incrementalreplay.gtp.v1.0.username", ftypes.STRING, nil, nil, nil, "CompID assigned to the client.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.venue_instrument_id = ProtoField.new("Venue Instrument Id", "lseg.lse24.level2incrementalreplay.gtp.v1.0.venueinstrumentid", ftypes.STRING, nil, nil, nil, "Instrument identifier used by the source venue.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.venue_of_execution = ProtoField.new("Venue Of Execution", "lseg.lse24.level2incrementalreplay.gtp.v1.0.venueofexecution", ftypes.UINT8, nil, nil, nil, "Market Identification Code (MIC) of the venue where the transaction was executed")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.volume = ProtoField.new("Volume", "lseg.lse24.level2incrementalreplay.gtp.v1.0.volume", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume of all trades for the trading day.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.volume_on_book_only = ProtoField.new("Volume On Book Only", "lseg.lse24.level2incrementalreplay.gtp.v1.0.volumeonbookonly", ftypes.DOUBLE, nil, nil, nil, "Cumulative volume for the trading day excluding off-book trades.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.vwap = ProtoField.new("Vwap", "lseg.lse24.level2incrementalreplay.gtp.v1.0.vwap", ftypes.DOUBLE, nil, nil, nil, "Volume weighted average price for the day for all trades.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.vwap_on_book_only = ProtoField.new("Vwap On Book Only", "lseg.lse24.level2incrementalreplay.gtp.v1.0.vwaponbookonly", ftypes.DOUBLE, nil, nil, nil, "Volume weighted average price for the day excluding off-book trades.")

-- Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Framing
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message = ProtoField.new("Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.message", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_header = ProtoField.new("Message Header", "lseg.lse24.level2incrementalreplay.gtp.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Message Header")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.packet = ProtoField.new("Packet", "lseg.lse24.level2incrementalreplay.gtp.v1.0.packet", ftypes.STRING, nil, nil, nil, "Gtp Tcp Packet")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unit_header = ProtoField.new("Unit Header", "lseg.lse24.level2incrementalreplay.gtp.v1.0.unitheader", ftypes.STRING, nil, nil, nil, "Gtp Tcp Unit Header")

-- Lseg Lse24 Level2IncrementalReplay 1.0 Application Messages
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.add_order_incremental_message = ProtoField.new("Add Order Incremental Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.addorderincrementalmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to add a new displayable order to the retrospective order book.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.instrument_directory_message = ProtoField.new("Instrument Directory Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.instrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "Used to disseminate a common and limited set of data for all configured instrument types, except strategy instruments, on the real-time channels.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.instrument_status_message = ProtoField.new("Instrument Status Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.instrumentstatusmessage", ftypes.STRING, nil, nil, nil, "Used to communicate scheduled and unscheduled session changes. When sent in the recovery channel, used to indicate the current trading status of an instrument.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.login_request_message = ProtoField.new("Login Request Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to log in to the replay or recovery channel.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.login_response_message = ProtoField.new("Login Response Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to accept or reject a login request to the replay or recovery channel.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to remove all orders from the order book for the specified instrument.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_delete_message = ProtoField.new("Order Delete Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.orderdeletemessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to delete an order from the retrospective order book.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_modify_message = ProtoField.new("Order Modify Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.ordermodifymessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to update an order's price and/or size on the retrospective order book.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_and_recovery_complete_message = ProtoField.new("Replay And Recovery Complete Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.replayandrecoverycompletemessage", ftypes.STRING, nil, nil, nil, "Used by the server to indicate the successful completion of servicing a message replay or a recovery request.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_request_message = ProtoField.new("Replay Request Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.replayrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to request a retransmission of messages on the replay channel.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_response_message = ProtoField.new("Replay Response Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.replayresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to respond to a retransmission request on the replay channel.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistics_message = ProtoField.new("Statistics Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.statisticsmessage", ftypes.STRING, nil, nil, nil, "Contains a set of statistics that are updated frequently, usually as a result of executions.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistics_update_message = ProtoField.new("Statistics Update Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.statisticsupdatemessage", ftypes.STRING, nil, nil, nil, "Contains a set of statistics that are not updated frequently.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.system_event_message = ProtoField.new("System Event Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate the start and end of the day.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_message = ProtoField.new("Trade Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.trademessage", ftypes.STRING, nil, nil, nil, "Sent to indicate trades executed on supported markets.")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_summary_message = ProtoField.new("Trade Summary Message", "lseg.lse24.level2incrementalreplay.gtp.v1.0.tradesummarymessage", ftypes.STRING, nil, nil, nil, "Trade Summary message is used to disseminate results of multi- and single-fill trade events.")

-- Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Generated Fields
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_index = ProtoField.new("Message Index", "lseg.lse24.level2incrementalreplay.gtp.v1.0.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.undecoded = ProtoExpert.new("lseg.lse24.level2incrementalreplay.gtp.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.trailing_bytes = ProtoExpert.new("lseg.lse24.level2incrementalreplay.gtp.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.length_too_small = ProtoExpert.new("lseg.lse24.level2incrementalreplay.gtp.v1.0.lengthtoosmall", "Length too small to reach the end of its Unit Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.message_length_too_small = ProtoExpert.new("lseg.lse24.level2incrementalreplay.gtp.v1.0.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.uncounted = ProtoExpert.new("lseg.lse24.level2incrementalreplay.gtp.v1.0.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Show Options
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_application_messages then
    show.application_messages = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_headers then
    show.headers = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_headers
  end
  if show.padding ~= omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_padding then
    show.padding = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_padding
  end
  if show.structs ~= omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_structs then
    show.structs = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_indexes then
    show.indexes = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.show_indexes
  end
  if lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp_format ~= omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.timestamp_format then
    lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp_format = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.prefs.timestamp_format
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
-- Lseg Lse24 Level2IncrementalReplay Gtp 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Info: Populated if the Statistic Type is 1.

lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info = {}

-- Size: Auction Info
lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info.size = 1

-- Display: Auction Info
lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Info: No Value"
  end

  if value == "0" then
    return "Auction Info: Not Applicable (0)"
  end
  if value == "B" then
    return "Auction Info: Buy Imbalance (B)"
  end
  if value == "N" then
    return "Auction Info: No Imbalance (N)"
  end
  if value == "O" then
    return "Auction Info: Insufficient Orders For Auction (O)"
  end
  if value == "S" then
    return "Auction Info: Sell Imbalance (S)"
  end

  return "Auction Info: Unknown("..value..")"
end

-- Dissect: Auction Info
lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Auction Info: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.auction_info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: The value in this field is only relevant when Trade Type is 1.

lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type = {}

-- Size: Auction Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.size = 1

-- Display: Auction Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "C" then
    return "Auction Type: Closing Auction (C)"
  end
  if value == "O" then
    return "Auction Type: Opening Auction (O)"
  end
  if value == "A" then
    return "Auction Type: Aesp (A)"
  end
  if value == "B" then
    return "Auction Type: Edsp (B)"
  end
  if value == "E" then
    return "Auction Type: Resume Auction (E)"
  end
  if value == "F" then
    return "Auction Type: Periodic Auction (F)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Auction Type: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Average Daily Turnover Adt: Not Applicable to LSE.

lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt = {}

-- Size: Average Daily Turnover Adt
lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.size = 8

-- Display: Average Daily Turnover Adt
lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.display = function(value)
  return "Average Daily Turnover Adt: "..value
end

-- Translate: Average Daily Turnover Adt
lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Average Daily Turnover Adt
lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.average_daily_turnover_adt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price: Price of best visible bid available on the book at execution completion. Value
-- will be set to -1 if top of the book is not disclosed. Value will be set to 0 in case of market
-- order is on top of the book.

lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price = {}

-- Size: Best Bid Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.size = 8

-- Display: Best Bid Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.display = function(value)
  return "Best Bid Price: "..value
end

-- Translate: Best Bid Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Bid Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size: Aggregated size of all orders at the best buy price available on the book at
-- execution completion. Value will be set to -1 if top of the book is not disclosed.

lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size = {}

-- Size: Best Bid Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.size = 8

-- Display: Best Bid Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.display = function(value)
  return "Best Bid Size: "..value
end

-- Translate: Best Bid Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Bid Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price: Price of best visible offer available on the book at execution completion.
-- Value will be set to -1 if top of the book is not disclosed. Value will be set to 0 in case of
-- market order is on top of the book.

lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price = {}

-- Size: Best Offer Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.size = 8

-- Display: Best Offer Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.display = function(value)
  return "Best Offer Price: "..value
end

-- Translate: Best Offer Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Offer Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size: Aggregated size of all orders at the best sell price available on the book at
-- execution completion. Value will be set to -1 if top of the book is not disclosed.

lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size = {}

-- Size: Best Offer Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.size = 8

-- Display: Best Offer Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.display = function(value)
  return "Best Offer Size: "..value
end

-- Translate: Best Offer Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Offer Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count: Number of messages to be resent.

lseg_lse24_level2incrementalreplay_gtp_v1_0.count = {}

-- Size: Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.count.size = 4

-- Parse: Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.count.parse = TvbRange.le_uint

-- Display: Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.count.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.count.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency Code as per ISO 4217.

lseg_lse24_level2incrementalreplay_gtp_v1_0.currency = {}

-- Size: Currency
lseg_lse24_level2incrementalreplay_gtp_v1_0.currency.size = 3

-- Display: Currency
lseg_lse24_level2incrementalreplay_gtp_v1_0.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
lseg_lse24_level2incrementalreplay_gtp_v1_0.currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Currency: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deleted Order Quantity: Order Quantity deleted due to Self Execution Prevention (SEP) during an
-- execution.

lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity = {}

-- Size: Deleted Order Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.size = 8

-- Parse: Deleted Order Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.parse = TvbRange.le_uint64

-- Display: Deleted Order Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.display = function(value)
  return "Deleted Order Quantity: "..value
end

-- Translate: Deleted Order Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Deleted Order Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.deleted_order_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dynamic Circuit Breaker Tolerances: Dynamic Circuit Breaker Tolerance (%) of the instrument.

lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances = {}

-- Size: Dynamic Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.size = 8

-- Display: Dynamic Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.display = function(value)
  return "Dynamic Circuit Breaker Tolerances: "..value
end

-- Translate: Dynamic Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dynamic Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.dynamic_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Start or end of day event code.

lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code = {}

-- Size: Event Code
lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code.size = 1

-- Display: Event Code
lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code.display = function(value)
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
lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Event Code: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Size: Total executed quantity.

lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size = {}

-- Size: Executed Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.size = 8

-- Parse: Executed Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.parse = TvbRange.le_uint64

-- Display: Executed Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.display = function(value)
  return "Executed Size: "..value
end

-- Translate: Executed Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Executed Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.executed_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Far Price: Far price is the highest price at which volume is depleted as part of the Matching
-- Engine event in case of an aggressing buy order, or the lowest price at which volume is depleted
-- in case of an aggressing sell order. Determined by considering all trades in one Matching Engine
-- event.

lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price = {}

-- Size: Far Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.size = 8

-- Display: Far Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.display = function(value)
  return "Far Price: "..value
end

-- Translate: Far Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Far Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.far_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Message: Sequence number of the first message in range to be retransmitted.

lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message = {}

-- Size: First Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.size = 4

-- Parse: First Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.parse = TvbRange.le_uint

-- Display: First Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.display = function(value)
  return "First Message: "..value
end

-- Dissect: First Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.first_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fourth Reserved 8: Reserved for future use.

lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8 = {}

-- Size: Fourth Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.size = 8

-- Parse: Fourth Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.parse = TvbRange.bytes

-- Display: Fourth Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.display = function(value)
  return "Fourth Reserved 8: "..value
end

-- Dissect: Fourth Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.fourth_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Hidden Execution Indicator: For London Stock Exchange, during continuous trading and CPX session,
-- 1[2] will be sent for execution of visible[hidden] quantities. For London Stock Exchange Auction
-- Trades, 0 will be sent indicating 'Not Applicable' (N/A).

lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator = {}

-- Size: Hidden Execution Indicator
lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.size = 1

-- Parse: Hidden Execution Indicator
lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.parse = TvbRange.uint

-- Display: Hidden Execution Indicator
lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.labels = {
  [0] = "Hidden Execution Indicator: Na (0)",
  [1] = "Hidden Execution Indicator: Visible (1)",
  [2] = "Hidden Execution Indicator: Hidden (2)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.labels[value] or "Hidden Execution Indicator: Unknown("..value..")"
end

-- Dissect: Hidden Execution Indicator
lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.hidden_execution_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Quantity: Quantity that is eligible to be matched at the indicative price but will not
-- be matched.

lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity = {}

-- Size: Imbalance Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.size = 8

-- Parse: Imbalance Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.parse = TvbRange.le_uint64

-- Display: Imbalance Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.display = function(value)
  return "Imbalance Quantity: "..value
end

-- Translate: Imbalance Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Imbalance Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.imbalance_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument: GTP Instrument identifier.

lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument = {}

-- Size: Instrument
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size = 8

-- Parse: Instrument
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.parse = TvbRange.le_uint64

-- Display: Instrument
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN Code of an instrument.

lseg_lse24_level2incrementalreplay_gtp_v1_0.isin = {}

-- Size: Isin
lseg_lse24_level2incrementalreplay_gtp_v1_0.isin.size = 12

-- Display: Isin
lseg_lse24_level2incrementalreplay_gtp_v1_0.isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin: No Value"
  end

  return "Isin: "..value
end

-- Dissect: Isin
lseg_lse24_level2incrementalreplay_gtp_v1_0.isin.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.isin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of the message block including the header and all payload messages

lseg_lse24_level2incrementalreplay_gtp_v1_0.length = {}

-- Size: Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.length.size = 2

-- Parse: Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.length.parse = TvbRange.le_uint

-- Display: Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.length.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.length.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Status: Status of the login request.

lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status = {}

-- Size: Login Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status.size = 1

-- Display: Login Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Login Status: No Value"
  end

  if value == "A" then
    return "Login Status: Login Accepted (A)"
  end
  if value == "a" then
    return "Login Status: Comp Id Inactive Suspended (a)"
  end
  if value == "b" then
    return "Login Status: Login Limit Reached (b)"
  end
  if value == "c" then
    return "Login Status: Service Unavailable (c)"
  end
  if value == "d" then
    return "Login Status: Maximum Connections Limit Reached (d)"
  end
  if value == "e" then
    return "Login Status: Failed Other (e)"
  end
  if value == "f" then
    return "Login Status: Invalid Comp Id Or Ip Address (f)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Status: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: Identity of the market data group the payload messages relate to

lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group = {}

-- Size: Market Data Group
lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.size = 1

-- Parse: Market Data Group
lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of payload messages that will follow the header

lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count = {}

-- Size: Message Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.size = 1

-- Parse: Message Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.parse = TvbRange.uint

-- Display: Message Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message including this field

lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length = {}

-- Size: Message Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.size = 2

-- Parse: Message Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.parse = TvbRange.le_uint

-- Display: Message Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type = {}

-- Size: Message Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.size = 1

-- Parse: Message Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.parse = TvbRange.uint

-- Display: Message Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Request Message (0x01)"
  end
  if value == 0x03 then
    return "Message Type: Replay Request Message (0x03)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x04 then
    return "Message Type: Replay Response Message (0x04)"
  end
  if value == 0x83 then
    return "Message Type: Replay And Recovery Complete Message (0x83)"
  end
  if value == 0x53 then
    return "Message Type: System Event Message (0x53)"
  end
  if value == 0x70 then
    return "Message Type: Instrument Directory Message (0x70)"
  end
  if value == 0x48 then
    return "Message Type: Instrument Status Message (0x48)"
  end
  if value == 0x46 then
    return "Message Type: Add Order Incremental Message (0x46)"
  end
  if value == 0x55 then
    return "Message Type: Order Modify Message (0x55)"
  end
  if value == 0x44 then
    return "Message Type: Order Delete Message (0x44)"
  end
  if value == 0x79 then
    return "Message Type: Order Book Clear Message (0x79)"
  end
  if value == 0x50 then
    return "Message Type: Trade Message (0x50)"
  end
  if value == 0x77 then
    return "Message Type: Statistics Message (0x77)"
  end
  if value == 0x6A then
    return "Message Type: Statistics Update Message (0x6A)"
  end
  if value == 0x57 then
    return "Message Type: Trade Summary Message (0x57)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New End Time: New time the session will end. The field will contain only spaces if Session Change
-- Reason is '0' or the Session Change Reason is not present. New End Time will be in terms of the
-- local time on the server (i.e., not UTC).

lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time = {}

-- Size: New End Time
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time.size = 6

-- Display: New End Time
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time.display = function(value)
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
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New End Time: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.new_end_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Price: New price of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price = {}

-- Size: New Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.size = 8

-- Display: New Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.display = function(value)
  return "New Price: "..value
end

-- Translate: New Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: New Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.new_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Quantity: New displayed quantity of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity = {}

-- Size: New Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.size = 8

-- Parse: New Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.parse = TvbRange.le_uint64

-- Display: New Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.display = function(value)
  return "New Quantity: "..value
end

-- Translate: New Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: New Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.new_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Trades: Count of all trades for the day.

lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades = {}

-- Size: Number Of Trades
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.size = 4

-- Parse: Number Of Trades
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.parse = TvbRange.le_uint

-- Display: Number Of Trades
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.number_of_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Trades On Book Only: Count of trades for the day excluding off-book trades.

lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only = {}

-- Size: Number Of Trades On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.size = 4

-- Parse: Number Of Trades On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.parse = TvbRange.le_uint

-- Display: Number Of Trades On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.display = function(value)
  return "Number Of Trades On Book Only: "..value
end

-- Dissect: Number Of Trades On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.number_of_trades_on_book_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Closing Price Indicator: Populated if the Statistic Type is 2 or 3.

lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator = {}

-- Size: Opening Closing Price Indicator
lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator.size = 1

-- Display: Opening Closing Price Indicator
lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Opening Closing Price Indicator: No Value"
  end

  if value == "A" then
    return "Opening Closing Price Indicator: Ut (A)"
  end
  if value == "B" then
    return "Opening Closing Price Indicator: At (B)"
  end
  if value == "C" then
    return "Opening Closing Price Indicator: Mid Of Bbo (C)"
  end
  if value == "D" then
    return "Opening Closing Price Indicator: Last At (D)"
  end
  if value == "E" then
    return "Opening Closing Price Indicator: Last Ut (E)"
  end
  if value == "F" then
    return "Opening Closing Price Indicator: Manual (F)"
  end
  if value == "I" then
    return "Opening Closing Price Indicator: Previous Close (I)"
  end

  return "Opening Closing Price Indicator: Unknown("..value..")"
end

-- Dissect: Opening Closing Price Indicator
lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Opening Closing Price Indicator: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.opening_closing_price_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Type: Order book the status applies to.

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type = {}

-- Size: Order Book Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.size = 1

-- Parse: Order Book Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.parse = TvbRange.uint

-- Display: Order Book Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.labels = {
  [1] = "Order Book Type: Indicative Non Executable Quote Book (1)",
  [2] = "Order Book Type: Off Book (2)",
  [3] = "Order Book Type: Electronic Order Book (3)",
  [4] = "Order Book Type: Private Rfq (4)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.labels[value] or "Order Book Type: Unknown("..value..")"
end

-- Dissect: Order Book Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Unique identifier of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id = {}

-- Size: Order Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.size = 8

-- Parse: Order Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Type of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type = {}

-- Size: Order Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.size = 1

-- Parse: Order Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.parse = TvbRange.uint

-- Display: Order Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.labels = {
  [0] = "Order Type: Limit Order Indicative Non Executable Quote (0)",
  [1] = "Order Type: Market Order (1)",
  [3] = "Order Type: Named Limit (3)",
  [4] = "Order Type: Named Market (4)",
  [5] = "Order Type: Executable Quotes (5)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant: Identity of trading participant that submitted the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.participant = {}

-- Size: Participant
lseg_lse24_level2incrementalreplay_gtp_v1_0.participant.size = 11

-- Display: Participant
lseg_lse24_level2incrementalreplay_gtp_v1_0.participant.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant: No Value"
  end

  return "Participant: "..value
end

-- Dissect: Participant
lseg_lse24_level2incrementalreplay_gtp_v1_0.participant.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.participant.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Partition Id: Trading System's partition in which the instrument is traded.

lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id = {}

-- Size: Partition Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id.size = 1

-- Display: Partition Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Partition Id: No Value"
  end

  return "Partition Id: "..value
end

-- Dissect: Partition Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Partition Id: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.partition_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Price: Previous price of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price = {}

-- Size: Previous Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.size = 8

-- Display: Previous Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.display = function(value)
  return "Previous Price: "..value
end

-- Translate: Previous Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Previous Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.previous_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Quantity: Previous displayed quantity of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity = {}

-- Size: Previous Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.size = 8

-- Parse: Previous Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.parse = TvbRange.le_uint64

-- Display: Previous Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.display = function(value)
  return "Previous Quantity: "..value
end

-- Translate: Previous Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Previous Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.previous_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.price = {}

-- Size: Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.price.size = 8

-- Display: Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.price.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replay Status: Status of the replay request.

lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status = {}

-- Size: Replay Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status.size = 1

-- Display: Replay Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Replay Status: No Value"
  end

  if value == "A" then
    return "Replay Status: Request Accepted (A)"
  end
  if value == "D" then
    return "Replay Status: Request Limit Reached (D)"
  end
  if value == "O" then
    return "Replay Status: Out Of Range (O)"
  end
  if value == "U" then
    return "Replay Status: Replay Unavailable (U)"
  end
  if value == "c" then
    return "Replay Status: Concurrent Limit Reached (c)"
  end
  if value == "e" then
    return "Replay Status: Failed Other (e)"
  end

  return "Replay Status: Unknown("..value..")"
end

-- Dissect: Replay Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Replay Status: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Id: The value set in this will be echoed back in the corresponding Replay Response. The
-- system will not validate uniqueness of the set value.

lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id = {}

-- Size: Request Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.size = 4

-- Parse: Request Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.parse = TvbRange.le_uint

-- Display: Request Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use.

lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1 = {}

-- Size: Reserved 1
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.size = 1

-- Parse: Reserved 1
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 12: Reserved for future use.

lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12 = {}

-- Size: Reserved 12
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.size = 12

-- Parse: Reserved 12
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use.

lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4 = {}

-- Size: Reserved 4
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.size = 4

-- Parse: Reserved 4
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 7: Reserved for future use

lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7 = {}

-- Size: Reserved 7
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.size = 7

-- Parse: Reserved 7
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use.

lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8 = {}

-- Size: Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.size = 8

-- Parse: Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfq Id: Unique ID assigned to a particular RFQ by the system. Only relevant when Order Book Type
-- is 4 = Private RFQ.

lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id = {}

-- Size: Rfq Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id.size = 10

-- Display: Rfq Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rfq Id: No Value"
  end

  return "Rfq Id: "..value
end

-- Dissect: Rfq Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Rfq Id: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.rfq_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 8: Reserved for future use.

lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8 = {}

-- Size: Second Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.size = 8

-- Parse: Second Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange: Not Applicable to LSE

lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange = {}

-- Size: Security Exchange
lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange.size = 11

-- Display: Security Exchange
lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange: No Value"
  end

  return "Security Exchange: "..value
end

-- Dissect: Security Exchange
lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Exchange: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Segment: Segment the instrument is assigned to.

lseg_lse24_level2incrementalreplay_gtp_v1_0.segment = {}

-- Size: Segment
lseg_lse24_level2incrementalreplay_gtp_v1_0.segment.size = 6

-- Display: Segment
lseg_lse24_level2incrementalreplay_gtp_v1_0.segment.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Segment: No Value"
  end

  return "Segment: "..value
end

-- Dissect: Segment
lseg_lse24_level2incrementalreplay_gtp_v1_0.segment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.segment.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Segment: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first payload message

lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number = {}

-- Size: Sequence Number
lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.size = 4

-- Parse: Sequence Number
lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Change Reason: Reason the trading session changed.

lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason = {}

-- Size: Session Change Reason
lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.size = 1

-- Parse: Session Change Reason
lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.parse = TvbRange.uint

-- Display: Session Change Reason
lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.labels = {
  [0] = "Session Change Reason: Scheduled Transition (0)",
  [1] = "Session Change Reason: Extended By Market Ops (1)",
  [2] = "Session Change Reason: Shortened By Market Ops (2)",
  [3] = "Session Change Reason: Market Order Imbalance (3)",
  [4] = "Session Change Reason: Price Outside Range (4)",
  [5] = "Session Change Reason: Aesp Circuit Breaker Tripped (5)",
  [9] = "Session Change Reason: Unavailable (9)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.labels[value] or "Session Change Reason: Unknown("..value..")"
end

-- Dissect: Session Change Reason
lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.session_change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.side = {}

-- Size: Side
lseg_lse24_level2incrementalreplay_gtp_v1_0.side.size = 1

-- Display: Side
lseg_lse24_level2incrementalreplay_gtp_v1_0.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "B" then
    return "Side: Buy Order (B)"
  end
  if value == "S" then
    return "Side: Sell Order (S)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
lseg_lse24_level2incrementalreplay_gtp_v1_0.side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Displayed Size of the order.

lseg_lse24_level2incrementalreplay_gtp_v1_0.size = {}

-- Size: Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.size.size = 8

-- Parse: Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.size.parse = TvbRange.le_uint64

-- Display: Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.size.display = function(value)
  return "Size: "..value
end

-- Translate: Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.size.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.size.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.size.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Venue: Venue from which market data is received for the instrument.

lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue = {}

-- Size: Source Venue
lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size = 2

-- Parse: Source Venue
lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.parse = TvbRange.le_uint

-- Display: Source Venue
lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.labels = {
  [1] = "Source Venue: London Stock Exchange (1)",
  [17] = "Source Venue: London Stock Exchange 24 (17)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.labels[value] or "Source Venue: Unknown("..value..")"
end

-- Dissect: Source Venue
lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.source_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Static Circuit Breaker Tolerances: Static Circuit Breaker Tolerance (%) of the instrument.

lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances = {}

-- Size: Static Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.size = 8

-- Display: Static Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.display = function(value)
  return "Static Circuit Breaker Tolerances: "..value
end

-- Translate: Static Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Static Circuit Breaker Tolerances
lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.static_circuit_breaker_tolerances, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Price: The value of price type statistics. If the Opening or Closing Price is cleared
-- manually by the venue, '-1' will be stamped.

lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price = {}

-- Size: Statistic Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.size = 8

-- Display: Statistic Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.display = function(value)
  return "Statistic Price: "..value
end

-- Translate: Statistic Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Statistic Price
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistic_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Size: The value of size type statistics.

lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size = {}

-- Size: Statistic Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.size = 8

-- Parse: Statistic Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.parse = TvbRange.le_uint64

-- Display: Statistic Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.display = function(value)
  return "Statistic Size: "..value
end

-- Translate: Statistic Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Statistic Size
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistic_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Type: The statistic that is disseminated with this message instance.

lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type = {}

-- Size: Statistic Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.size = 2

-- Parse: Statistic Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.parse = TvbRange.le_uint

-- Display: Statistic Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.labels = {
  [1] = "Statistic Type: Indicative Auction Uncrossing Data (1)",
  [2] = "Statistic Type: Official Opening Price (2)",
  [3] = "Statistic Type: Official Closing Price (3)",
  [4] = "Statistic Type: Trade High On Book (4)",
  [5] = "Statistic Type: Trade Low On Book (5)",
  [6] = "Statistic Type: Trade High All Trades (6)",
  [7] = "Statistic Type: Trade Low All Trades (7)",
  [8] = "Statistic Type: Fifty Two Week Trade High All Trades (8)",
  [9] = "Statistic Type: Fifty Two Week Trade Low All Trades (9)",
  [10] = "Statistic Type: Best Closing Bid (10)",
  [11] = "Statistic Type: Best Closing Ask (11)",
  [16] = "Statistic Type: Static Reference Price (16)",
  [17] = "Statistic Type: Dynamic Reference Price (17)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.labels[value] or "Statistic Type: Unknown("..value..")"
end

-- Dissect: Statistic Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistic_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 8: Reserved for future use.

lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8 = {}

-- Size: Third Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.size = 8

-- Parse: Third Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Id: The tick structure applicable for the instrument.

lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id = {}

-- Size: Tick Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id.size = 2

-- Display: Tick Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Tick Id: No Value"
  end

  return "Tick Id: "..value
end

-- Dissect: Tick Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Tick Id: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.tick_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time the message was generated.

lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp = {}

-- Size: Timestamp
lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size = 8

-- Parse: Timestamp
lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.timestamp
  if lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp_format == 3 then field = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Executed Quantity: Total quantity executed (visible & hidden quantity).

lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity = {}

-- Size: Total Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.size = 8

-- Parse: Total Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.parse = TvbRange.le_uint64

-- Display: Total Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.display = function(value)
  return "Total Executed Quantity: "..value
end

-- Translate: Total Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Total Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.total_executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Hidden Executed Quantity: Total hidden order quantity executed (hidden quantity).

lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity = {}

-- Size: Total Hidden Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.size = 8

-- Parse: Total Hidden Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.parse = TvbRange.le_uint64

-- Display: Total Hidden Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.display = function(value)
  return "Total Hidden Executed Quantity: "..value
end

-- Translate: Total Hidden Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Total Hidden Executed Quantity
lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.total_hidden_executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique identifier of the trade.

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id = {}

-- Size: Trade Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.size = 8

-- Parse: Trade Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Qualifier: Qualifier of the trade.

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier = {}

-- Size: Trade Qualifier
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier.size = 1

-- Display: Trade Qualifier
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Qualifier: No Value"
  end

  if value == " " then
    return "Trade Qualifier: Na (<whitespace>)"
  end
  if value == "C" then
    return "Trade Qualifier: Closing Price Cross Cpx (C)"
  end
  if value == "A" then
    return "Trade Qualifier: Auction Volume Discovery Avd (A)"
  end

  return "Trade Qualifier: Unknown("..value..")"
end

-- Dissect: Trade Qualifier
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Trade Qualifier: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Summary Side: The side of the visible passive order(s) that triggered the trade summary.

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side = {}

-- Size: Trade Summary Side
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side.size = 1

-- Display: Trade Summary Side
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Summary Side: No Value"
  end

  if value == " " then
    return "Trade Summary Side: No Side Only Hidden Quantity Executed (<whitespace>)"
  end
  if value == "B" then
    return "Trade Summary Side: Buy Side (B)"
  end
  if value == "S" then
    return "Trade Summary Side: Sell Side (S)"
  end

  return "Trade Summary Side: Unknown("..value..")"
end

-- Dissect: Trade Summary Side
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Trade Summary Side: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_summary_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Type of the trade.

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type = {}

-- Size: Trade Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.size = 1

-- Parse: Trade Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.parse = TvbRange.uint

-- Display: Trade Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.labels = {
  [0] = "Trade Type: Regular Or Continuous Trade (0)",
  [1] = "Trade Type: Auction Trade Bulk (1)",
  [2] = "Trade Type: Auction Trade Individual (2)",
  [9] = "Trade Type: On Book Trade Cancellation (9)",
  [11] = "Trade Type: Trade Correction (11)",
  [22] = "Trade Type: Rfq Trade (22)",
  [23] = "Trade Type: Rfq Trade Cancellation (23)",
  [24] = "Trade Type: Rfq Trade Correction (24)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Current Trading status of the Instrument. Populated only when the message is sent
-- at the end of individual order book snapshots during a trading session.

lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status = {}

-- Size: Trading Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.size = 1

-- Display: Trading Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Status: No Value"
  end

  if value == "H" then
    return "Trading Status: Halt (H)"
  end
  if value == "J" then
    return "Trading Status: Halt Matching Partition Suspended (J)"
  end
  if value == "K" then
    return "Trading Status: Halt System Suspended (K)"
  end
  if value == "T" then
    return "Trading Status: Regular Trading (T)"
  end
  if value == "P" then
    return "Trading Status: Halt Regulatory (P)"
  end
  if value == "t" then
    return "Trading Status: End Trade Reporting (t)"
  end
  if value == "a" then
    return "Trading Status: Opening Auction Call (a)"
  end
  if value == "b" then
    return "Trading Status: Post Close (b)"
  end
  if value == "c" then
    return "Trading Status: Closed (c)"
  end
  if value == "d" then
    return "Trading Status: Closing Auction Call (d)"
  end
  if value == "e" then
    return "Trading Status: Aesp Auction Call (e)"
  end
  if value == "f" then
    return "Trading Status: Resume Auction (f)"
  end
  if value == "m" then
    return "Trading Status: Pre Mandatory (m)"
  end
  if value == "n" then
    return "Trading Status: Mandatory (n)"
  end
  if value == "o" then
    return "Trading Status: Post Mandatory (o)"
  end
  if value == "q" then
    return "Trading Status: Edsp Auction Call (q)"
  end
  if value == "r" then
    return "Trading Status: Periodic Auction Call (r)"
  end
  if value == "1" then
    return "Trading Status: Inactive (1)"
  end
  if value == "2" then
    return "Trading Status: Suspended (2)"
  end
  if value == "w" then
    return "Trading Status: No Active Session (w)"
  end
  if value == "x" then
    return "Trading Status: End Of Post Close (x)"
  end
  if value == "u" then
    return "Trading Status: Closing Price Crossing Session (u)"
  end

  return "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_WINDOWS_1252)
  end

  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Status: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Time: Transaction execution timestamp as reported by the upstream system.

lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time = {}

-- Size: Transaction Time
lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.size = 8

-- Parse: Transaction Time
lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.transaction_time
  if lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp_format == 3 then field = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Turnover: Turnover of all trades for the day.

lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover = {}

-- Size: Turnover
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.size = 8

-- Display: Turnover
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.display = function(value)
  return "Turnover: "..value
end

-- Translate: Turnover
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.turnover, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Turnover On Book Only: Turnover for the day excluding off-book trades.

lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only = {}

-- Size: Turnover On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.size = 8

-- Display: Turnover On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.display = function(value)
  return "Turnover On Book Only: "..value
end

-- Translate: Turnover On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.turnover_on_book_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: CompID assigned to the client.

lseg_lse24_level2incrementalreplay_gtp_v1_0.username = {}

-- Size: Username
lseg_lse24_level2incrementalreplay_gtp_v1_0.username.size = 8

-- Display: Username
lseg_lse24_level2incrementalreplay_gtp_v1_0.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
lseg_lse24_level2incrementalreplay_gtp_v1_0.username.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.username.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Username: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Instrument Id: Instrument identifier used by the source venue.

lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id = {}

-- Size: Venue Instrument Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id.size = 11

-- Display: Venue Instrument Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue Instrument Id: No Value"
  end

  return "Venue Instrument Id: "..value
end

-- Dissect: Venue Instrument Id
lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_WINDOWS_1252))
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Venue Instrument Id: No Value"
  end

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.venue_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Of Execution: Market Identification Code (MIC) of the venue where the transaction was
-- executed

lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution = {}

-- Size: Venue Of Execution
lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.size = 1

-- Parse: Venue Of Execution
lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.parse = TvbRange.uint

-- Display: Venue Of Execution
lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.labels = {
  [21] = "Venue Of Execution: Xlon On Exchange Lse Rm (21)",
  [22] = "Venue Of Execution: Xlom On Exchange Non Aim Mft (22)",
  [23] = "Venue Of Execution: Aimx On Exchange Aim Mft (23)",
  [24] = "Venue Of Execution: Xpvt On Exchange Private Security Market (24)",
  [25] = "Venue Of Execution: Xlox On Exchange Mid Priced Executions (25)",
  [26] = "Venue Of Execution: Xloe London Stock Exchange 24 (26)",
}

lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.display = function(value)
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.labels[value] or "Venue Of Execution: Unknown("..value..")"
end

-- Dissect: Venue Of Execution
lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.size
  local range = buffer(offset, length)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.venue_of_execution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Cumulative volume of all trades for the trading day.

lseg_lse24_level2incrementalreplay_gtp_v1_0.volume = {}

-- Size: Volume
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.size = 8

-- Parse: Volume
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.parse = TvbRange.le_uint64

-- Display: Volume
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.display = function(value)
  return "Volume: "..value
end

-- Translate: Volume
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume On Book Only: Cumulative volume for the trading day excluding off-book trades.

lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only = {}

-- Size: Volume On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.size = 8

-- Parse: Volume On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.parse = TvbRange.le_uint64

-- Display: Volume On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.display = function(value)
  return "Volume On Book Only: "..value
end

-- Translate: Volume On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Volume On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.size
  local range = buffer(offset, length)
  local raw = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.parse(range)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.volume_on_book_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap: Volume weighted average price for the day for all trades.

lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap = {}

-- Size: Vwap
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.size = 8

-- Display: Vwap
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.display = function(value)
  return "Vwap: "..value
end

-- Translate: Vwap
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.vwap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap On Book Only: Volume weighted average price for the day excluding off-book trades.

lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only = {}

-- Size: Vwap On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.size = 8

-- Display: Vwap On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.display = function(value)
  return "Vwap On Book Only: "..value
end

-- Translate: Vwap On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Vwap On Book Only
lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.dissect = function(buffer, offset, packet, parent)
  local length = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.size
  local range = buffer(offset, length)
  local raw = sign_magnitude(range, true)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.translate(raw)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.vwap_on_book_only, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg Lse24 Level2IncrementalReplay Gtp 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Summary Message: Trade Summary message is used to disseminate results of multi- and
-- single-fill trade events.

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message = {}

-- Size: Trade Summary Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.size

-- Display: Trade Summary Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Summary Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.dissect(buffer, index, packet, parent)

  -- Far Price: Price
  index, far_price = lseg_lse24_level2incrementalreplay_gtp_v1_0.far_price.dissect(buffer, index, packet, parent)

  -- Total Executed Quantity: Size
  index, total_executed_quantity = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_executed_quantity.dissect(buffer, index, packet, parent)

  -- Total Hidden Executed Quantity: Size
  index, total_hidden_executed_quantity = lseg_lse24_level2incrementalreplay_gtp_v1_0.total_hidden_executed_quantity.dissect(buffer, index, packet, parent)

  -- Deleted Order Quantity: Size
  index, deleted_order_quantity = lseg_lse24_level2incrementalreplay_gtp_v1_0.deleted_order_quantity.dissect(buffer, index, packet, parent)

  -- Trade Summary Side: Byte
  index, trade_summary_side = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_side.dissect(buffer, index, packet, parent)

  -- Best Bid Size: Int Size
  index, best_bid_size = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_size.dissect(buffer, index, packet, parent)

  -- Best Bid Price: Price
  index, best_bid_price = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Offer Size: Int Size
  index, best_offer_size = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_size.dissect(buffer, index, packet, parent)

  -- Best Offer Price: Price
  index, best_offer_price = lseg_lse24_level2incrementalreplay_gtp_v1_0.best_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Summary Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_summary_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Update Message: Contains a set of statistics that are not updated frequently.

lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message = {}

-- Size: Statistics Update Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator.size

-- Display: Statistics Update Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Update Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Statistic Type: UInt16
  index, statistic_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_type.dissect(buffer, index, packet, parent)

  -- Statistic Price: Price
  index, statistic_price = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_price.dissect(buffer, index, packet, parent)

  -- Statistic Size: Size
  index, statistic_size = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistic_size.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Quantity: Size
  index, imbalance_quantity = lseg_lse24_level2incrementalreplay_gtp_v1_0.imbalance_quantity.dissect(buffer, index, packet, parent)

  -- Auction Info: Byte
  index, auction_info = lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_info.dissect(buffer, index, packet, parent)

  -- Opening Closing Price Indicator: Byte
  index, opening_closing_price_indicator = lseg_lse24_level2incrementalreplay_gtp_v1_0.opening_closing_price_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Update Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistics_update_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Message: Contains a set of statistics that are updated frequently, usually as a result
-- of executions.

lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message = {}

-- Size: Statistics Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.size

-- Display: Statistics Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Volume: Size4
  index, volume = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume.dissect(buffer, index, packet, parent)

  -- Volume On Book Only: Size4
  index, volume_on_book_only = lseg_lse24_level2incrementalreplay_gtp_v1_0.volume_on_book_only.dissect(buffer, index, packet, parent)

  -- Vwap: Price4
  index, vwap = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap.dissect(buffer, index, packet, parent)

  -- Vwap On Book Only: Price4
  index, vwap_on_book_only = lseg_lse24_level2incrementalreplay_gtp_v1_0.vwap_on_book_only.dissect(buffer, index, packet, parent)

  -- Number Of Trades: UInt32
  index, number_of_trades = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades.dissect(buffer, index, packet, parent)

  -- Number Of Trades On Book Only: UInt32
  index, number_of_trades_on_book_only = lseg_lse24_level2incrementalreplay_gtp_v1_0.number_of_trades_on_book_only.dissect(buffer, index, packet, parent)

  -- Turnover: Price4
  index, turnover = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover.dissect(buffer, index, packet, parent)

  -- Turnover On Book Only: Price4
  index, turnover_on_book_only = lseg_lse24_level2incrementalreplay_gtp_v1_0.turnover_on_book_only.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.statistics_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags = {}

-- Size: Trade Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.size = 1

-- Parse: Trade Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trade Cancellation flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Trade Cancellation"
  end
  -- Is Trade Correction flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Trade Correction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.bits = function(range, value, packet, parent)

  -- Trade Cancellation: 1 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_cancellation, range, value)

  -- Trade Correction: 1 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_correction, range, value)

  -- Unused 6: 6 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_6, range, value)
end

-- Dissect: Trade Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.size
  local range = buffer(offset, size)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_flags, range, display)

  if show.structs then
    lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message: Sent to indicate trades executed on supported markets.

lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message = {}

-- Size: Trade Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier.size

-- Display: Trade Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Executed Size: Size
  index, executed_size = lseg_lse24_level2incrementalreplay_gtp_v1_0.executed_size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_lse24_level2incrementalreplay_gtp_v1_0.price.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: UInt8
  index, venue_of_execution = lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Reserved 7: Alpha
  if show.padding then
    index, reserved_7 = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_7.size
  end

  -- Trade Id: UInt64
  index, trade_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Type: UInt8
  index, trade_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_type.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.auction_type.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 3 fields
  index, trade_flags = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_flags.dissect(buffer, index, packet, parent)

  -- Hidden Execution Indicator: UInt8
  index, hidden_execution_indicator = lseg_lse24_level2incrementalreplay_gtp_v1_0.hidden_execution_indicator.dissect(buffer, index, packet, parent)

  -- Trade Qualifier: Byte
  index, trade_qualifier = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.trade_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Clear Message: Sent to instruct recipients to remove all orders from the order book
-- for the specified instrument.

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message = {}

-- Size: Order Book Clear Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.size

-- Display: Order Book Clear Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_book_clear_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: Sent to instruct recipients to delete an order from the retrospective order
-- book.

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message = {}

-- Size: Order Delete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.side.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.size

-- Display: Order Delete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = lseg_lse24_level2incrementalreplay_gtp_v1_0.side.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Previous Price: Price
  index, previous_price = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.dissect(buffer, index, packet, parent)

  -- Previous Quantity: Size
  index, previous_quantity = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_delete_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modify Flags

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags = {}

-- Size: Order Modify Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.size = 1

-- Parse: Order Modify Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.parse = TvbRange.le_uint

-- Display: Order Modify Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Priority Flag flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Priority Flag"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Modify Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.bits = function(range, value, packet, parent)

  -- Priority Flag: 1 Bit Enum with 2 values
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.priority_flag, range, value)

  -- Unused 7: 7 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_7, range, value)
end

-- Dissect: Order Modify Flags
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.size
  local range = buffer(offset, size)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_modify_flags, range, display)

  if show.structs then
    lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Modify Message: Sent to instruct recipients to update an order's price and/or size on the
-- retrospective order book.

lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message = {}

-- Size: Order Modify Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.side.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.size

-- Display: Order Modify Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = lseg_lse24_level2incrementalreplay_gtp_v1_0.side.dissect(buffer, index, packet, parent)

  -- Order Modify Flags: Struct of 2 fields
  index, order_modify_flags = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_flags.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.dissect(buffer, index, packet, parent)

  -- New Quantity: Size
  index, new_quantity = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_quantity.dissect(buffer, index, packet, parent)

  -- New Price: Price
  index, new_price = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_price.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.size
  end

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Previous Price: Price
  index, previous_price = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_price.dissect(buffer, index, packet, parent)

  -- Previous Quantity: Size
  index, previous_quantity = lseg_lse24_level2incrementalreplay_gtp_v1_0.previous_quantity.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modify Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.order_modify_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Incremental Message: Sent to instruct recipients to add a new displayable order to the
-- retrospective order book.

lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message = {}

-- Size: Add Order Incremental Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.side.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.size.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.price.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.participant.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id.size

-- Display: Add Order Incremental Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Incremental Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = lseg_lse24_level2incrementalreplay_gtp_v1_0.side.dissect(buffer, index, packet, parent)

  -- Size: Size
  index, size = lseg_lse24_level2incrementalreplay_gtp_v1_0.size.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_lse24_level2incrementalreplay_gtp_v1_0.price.dissect(buffer, index, packet, parent)

  -- Transaction Time: UDT
  index, transaction_time = lseg_lse24_level2incrementalreplay_gtp_v1_0.transaction_time.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.dissect(buffer, index, packet, parent)

  -- Participant: Alpha
  index, participant = lseg_lse24_level2incrementalreplay_gtp_v1_0.participant.dissect(buffer, index, packet, parent)

  -- Order Type: UInt8
  index, order_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_type.dissect(buffer, index, packet, parent)

  -- Rfq Id: Alpha
  index, rfq_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.rfq_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Incremental Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.add_order_incremental_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Status Message: Used to communicate scheduled and unscheduled session changes. When
-- sent in the recovery channel, used to indicate the current trading status of an instrument.

lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message = {}

-- Size: Instrument Status Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.size

-- Display: Instrument Status Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Status Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.dissect(buffer, index, packet, parent)

  -- Session Change Reason: UInt8
  index, session_change_reason = lseg_lse24_level2incrementalreplay_gtp_v1_0.session_change_reason.dissect(buffer, index, packet, parent)

  -- New End Time: Time
  index, new_end_time = lseg_lse24_level2incrementalreplay_gtp_v1_0.new_end_time.dissect(buffer, index, packet, parent)

  -- Order Book Type: UInt8
  index, order_book_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Status Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.instrument_status_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Allowed Book Types: Defines the order-book types that are allowed for the instrument

lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types = {}

-- Size: Allowed Book Types
lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.size = 1

-- Parse: Allowed Book Types
lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.parse = TvbRange.le_uint

-- Display: Allowed Book Types
lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Indicative Non Executable Quote Book flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Indicative Non Executable Quote Book"
  end
  -- Is Off Book flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Off Book"
  end
  -- Is Electronic Order Book flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Electronic Order Book"
  end
  -- Is Private Rfq flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Private Rfq"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Allowed Book Types
lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.bits = function(range, value, packet, parent)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_1, range, value)

  -- Indicative Non Executable Quote Book: 1 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.indicative_non_executable_quote_book, range, value)

  -- Off Book: 1 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.off_book, range, value)

  -- Electronic Order Book: 1 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.electronic_order_book, range, value)

  -- Private Rfq: 1 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.private_rfq, range, value)

  -- Unused 3: 3 Bit
  tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unused_3, range, value)
end

-- Dissect: Allowed Book Types
lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.dissect = function(buffer, offset, packet, parent)
  local size = lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.size
  local range = buffer(offset, size)
  local value = lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.parse(range)
  local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.allowed_book_types, range, display)

  if show.structs then
    lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Instrument Directory Message: Used to disseminate a common and limited set of data for all
-- configured instrument types, except strategy instruments, on the real-time channels.

lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message = {}

-- Size: Instrument Directory Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.isin.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.segment.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.currency.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.size

-- Display: Instrument Directory Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument: UInt64
  index, instrument = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = lseg_lse24_level2incrementalreplay_gtp_v1_0.isin.dissect(buffer, index, packet, parent)

  -- Allowed Book Types: Struct of 6 fields
  index, allowed_book_types = lseg_lse24_level2incrementalreplay_gtp_v1_0.allowed_book_types.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  -- Venue Instrument Id: Alpha
  index, venue_instrument_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.venue_instrument_id.dissect(buffer, index, packet, parent)

  -- Tick Id: Alpha
  index, tick_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.tick_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: Price
  if show.padding then
    index, reserved_8 = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_8.size
  end

  -- Dynamic Circuit Breaker Tolerances: Price
  index, dynamic_circuit_breaker_tolerances = lseg_lse24_level2incrementalreplay_gtp_v1_0.dynamic_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Static Circuit Breaker Tolerances: Price
  index, static_circuit_breaker_tolerances = lseg_lse24_level2incrementalreplay_gtp_v1_0.static_circuit_breaker_tolerances.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = lseg_lse24_level2incrementalreplay_gtp_v1_0.segment.dissect(buffer, index, packet, parent)

  -- Reserved 12: Alpha
  if show.padding then
    index, reserved_12 = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_12.size
  end

  -- Security Exchange: Alpha
  index, security_exchange = lseg_lse24_level2incrementalreplay_gtp_v1_0.security_exchange.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = lseg_lse24_level2incrementalreplay_gtp_v1_0.currency.dissect(buffer, index, packet, parent)

  -- Partition Id: Byte
  index, partition_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.partition_id.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_4.size
  end

  -- Average Daily Turnover Adt: Price4
  index, average_daily_turnover_adt = lseg_lse24_level2incrementalreplay_gtp_v1_0.average_daily_turnover_adt.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: Price
  if show.padding then
    index, second_reserved_8 = lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.second_reserved_8.size
  end

  -- Reserved 1: UInt8
  if show.padding then
    index, reserved_1 = lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.reserved_1.size
  end

  -- Third Reserved 8: Price
  if show.padding then
    index, third_reserved_8 = lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.third_reserved_8.size
  end

  -- Fourth Reserved 8: Price
  if show.padding then
    index, fourth_reserved_8 = lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_lse24_level2incrementalreplay_gtp_v1_0.fourth_reserved_8.size
  end

  return index
end

-- Dissect: Instrument Directory Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.instrument_directory_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Sent to indicate the start and end of the day.

lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message = {}

-- Size: System Event Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.size

-- Display: System Event Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UDT
  index, timestamp = lseg_lse24_level2incrementalreplay_gtp_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Byte
  index, event_code = lseg_lse24_level2incrementalreplay_gtp_v1_0.event_code.dissect(buffer, index, packet, parent)

  -- Source Venue: UInt16
  index, source_venue = lseg_lse24_level2incrementalreplay_gtp_v1_0.source_venue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.system_event_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay And Recovery Complete Message: Used by the server to indicate the successful completion of
-- servicing a message replay or a recovery request.

lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message = {}

-- Size: Replay And Recovery Complete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.size

-- Display: Replay And Recovery Complete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay And Recovery Complete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Id: UInt32
  index, request_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = lseg_lse24_level2incrementalreplay_gtp_v1_0.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay And Recovery Complete Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_and_recovery_complete_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Response Message: Used by the server to respond to a retransmission request on the replay
-- channel.

lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message = {}

-- Size: Replay Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.count.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.size

-- Display: Replay Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- First Message: UInt32
  index, first_message = lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.dissect(buffer, index, packet, parent)

  -- Count: UInt32
  index, count = lseg_lse24_level2incrementalreplay_gtp_v1_0.count.dissect(buffer, index, packet, parent)

  -- Replay Status: Byte
  index, replay_status = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_status.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_response_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: Used by the server to accept or reject a login request to the replay or
-- recovery channel.

lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message = {}

-- Size: Login Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status.size

-- Display: Login Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: Byte
  index, login_status = lseg_lse24_level2incrementalreplay_gtp_v1_0.login_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.login_response_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Message: Used by the client to request a retransmission of messages on the replay
-- channel.

lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message = {}

-- Size: Replay Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.count.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.size

-- Display: Replay Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- First Message: UInt32
  index, first_message = lseg_lse24_level2incrementalreplay_gtp_v1_0.first_message.dissect(buffer, index, packet, parent)

  -- Count: UInt32
  index, count = lseg_lse24_level2incrementalreplay_gtp_v1_0.count.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = lseg_lse24_level2incrementalreplay_gtp_v1_0.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.replay_request_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Message: Used by the client to log in to the replay or recovery channel.

lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message = {}

-- Size: Login Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.username.size

-- Display: Login Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: Alpha
  index, username = lseg_lse24_level2incrementalreplay_gtp_v1_0.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.login_request_message, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

lseg_lse24_level2incrementalreplay_gtp_v1_0.payload = {}

-- Dissect: Payload
lseg_lse24_level2incrementalreplay_gtp_v1_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Request Message
  if message_type == 0x01 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Request Message
  if message_type == 0x03 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Response Message
  if message_type == 0x04 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay And Recovery Complete Message
  if message_type == 0x83 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.replay_and_recovery_complete_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect System Event Message
  if message_type == 0x53 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.system_event_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Directory Message
  if message_type == 0x70 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_directory_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Status Message
  if message_type == 0x48 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.instrument_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Incremental Message
  if message_type == 0x46 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.add_order_incremental_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modify Message
  if message_type == 0x55 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_modify_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Delete Message
  if message_type == 0x44 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_delete_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x79 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Message
  if message_type == 0x50 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x77 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Update Message
  if message_type == 0x6A then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.statistics_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Summary Message
  if message_type == 0x57 then
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.trade_summary_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Gtp Tcp Message Header

lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header = {}

-- Size: Message Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.size

-- Display: Message Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 16 values
  index, message_type = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_header, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Gtp Tcp Message

lseg_lse24_level2incrementalreplay_gtp_v1_0.message = {}

-- Display: Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 16 branches
  index = lseg_lse24_level2incrementalreplay_gtp_v1_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
lseg_lse24_level2incrementalreplay_gtp_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_lse24_level2incrementalreplay_gtp_v1_0.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_lse24_level2incrementalreplay_gtp_v1_0.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Unit Header: Gtp Tcp Unit Header

lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header = {}

-- Size: Unit Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.size =
  lseg_lse24_level2incrementalreplay_gtp_v1_0.length.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.size + 
  lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.size

-- Display: Unit Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = lseg_lse24_level2incrementalreplay_gtp_v1_0.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = lseg_lse24_level2incrementalreplay_gtp_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: 1 Byte Ascii String
  index, market_data_group = lseg_lse24_level2incrementalreplay_gtp_v1_0.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = lseg_lse24_level2incrementalreplay_gtp_v1_0.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Header
lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.unit_header, buffer(offset, 0))
    local index = lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Unit: One unit on the tcp stream: the unit header and its payload messages

lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit = {}

-- Display: Tcp Unit
lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Unit
lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit.fields = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset

  -- Unit Header: Struct of 4 fields
  index, unit_header = lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = offset + size_of_tcp_unit

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 3 then
      parent:add_proto_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_lse24_level2incrementalreplay_gtp_v1_0.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end

-- Dissect: Tcp Unit
lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit.dissect = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset + size_of_tcp_unit

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.fields.tcp_unit, buffer(offset, 0))
    local decoded, failure = pcall(lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end
    tree.set_len(parent, size_of_tcp_unit)
    local display = lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Unit
local tcp_unit_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.size then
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
-- Packet: Gtp Tcp Packet

lseg_lse24_level2incrementalreplay_gtp_v1_0.packet = {}

-- Verify required size of Tcp packet
lseg_lse24_level2incrementalreplay_gtp_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_lse24_level2incrementalreplay_gtp_v1_0.unit_header.size
end

-- Dissect Packet
lseg_lse24_level2incrementalreplay_gtp_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Tcp Unit
  local end_of_payload = buffer:len()

  -- Tcp Unit: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_unit = tcp_unit_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_unit < 8 then
      parent:add_proto_expert_info(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.experts.length_too_small, "Tcp Unit of "..size_of_tcp_unit.." bytes ends inside its Unit Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_unit):tvb()
      index = lseg_lse24_level2incrementalreplay_gtp_v1_0.tcp_unit.dissect(frame, index, packet, parent, size_of_tcp_unit)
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
function omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.init()
end

-- Dissector for Lseg Lse24 Level2IncrementalReplay Gtp 1.0
function omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_lse24_level2incrementalreplay_gtp_v1_0, buffer(), omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.description, "("..buffer:len().." Bytes)")
  return lseg_lse24_level2incrementalreplay_gtp_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_lse24_level2incrementalreplay_gtp_v1_0.packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local message_type = buffer(10, 1):uint()

  -- Login Request Message
  if message_type == 0x01 then
    return true
  end

  -- Replay Request Message
  if message_type == 0x03 then
    return true
  end

  -- Login Response Message
  if message_type == 0x02 then
    return true
  end

  -- Replay Response Message
  if message_type == 0x04 then
    return true
  end

  -- Replay And Recovery Complete Message
  if message_type == 0x83 then
    return true
  end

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

  -- Add Order Incremental Message
  if message_type == 0x46 then
    return true
  end

  -- Order Modify Message
  if message_type == 0x55 then
    return true
  end

  -- Order Delete Message
  if message_type == 0x44 then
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

  -- Statistics Message
  if message_type == 0x77 then
    return true
  end

  -- Statistics Update Message
  if message_type == 0x6A then
    return true
  end

  -- Trade Summary Message
  if message_type == 0x57 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg Lse24 Level2IncrementalReplay Gtp 1.0 (Tcp)
local function omi_lseg_lse24_level2incrementalreplay_gtp_v1_0_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_lse24_level2incrementalreplay_gtp_v1_0.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not lseg_lse24_level2incrementalreplay_gtp_v1_0.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_lse24_level2incrementalreplay_gtp_v1_0
  omi_lseg_lse24_level2incrementalreplay_gtp_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg Lse24 Level2IncrementalReplay Gtp 1.0
omi_lseg_lse24_level2incrementalreplay_gtp_v1_0:register_heuristic("tcp", omi_lseg_lse24_level2incrementalreplay_gtp_v1_0_tcp_heuristic)

-- Register Lseg Lse24 Level2IncrementalReplay Gtp 1.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_lseg_lse24_level2incrementalreplay_gtp_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 1.0
--   Date: Monday, October 19, 2026
--   Specification: gtp-002-technical-guide-lse-24-issue-1-0.pdf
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
