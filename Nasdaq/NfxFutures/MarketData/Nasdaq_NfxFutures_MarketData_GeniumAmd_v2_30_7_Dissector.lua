-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Protocol
local omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7 = Proto("Omi.Nasdaq.NfxFutures.MarketData.GeniumAmd.v2.30.7", "Nasdaq NfxFutures MarketData GeniumAmd 2.30.7")

-- Protocol table
local nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Fields
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.block_lot_size = ProtoField.new("Block Lot Size", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.blocklotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represent a block lot for the order book. NOTE: A value of 0 indicates that this lot type is undefined for the order book. The document states no data type for this field. Numeric is taken from the Nasdaq Nordic Equities TotalView Itch specification, which types Round Lot Size as Integer.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.combination_order_book_id = ProtoField.new("Combination Order Book Id", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.combinationorderbookid", ftypes.UINT32, nil, nil, nil, "Denotes the primary identifier of an order book. NOTE: Expired Order book IDs may be reused for new instruments.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.combo_group_id = ProtoField.new("Combo Group Id", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.combogroupid", ftypes.UINT32, nil, nil, nil, "Used to group combination order book executions and the trades in the constituent order books to- gether.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.event_code = ProtoField.new("Event Code", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.eventcode", ftypes.STRING, nil, nil, nil, "The system supports the following event codes on a daily basis: “O” = Start of Messages. Outside of time stamp messages, the start of day message is the first message sent in any trading day. “C” = End of Messages. This is always the last mes- sage sent in any trading day.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.expiration_date = ProtoField.new("Expiration Date", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.expirationdate", ftypes.UINT32, nil, nil, nil, "Date of expiration. NOTE: Only applicable for derivative instruments. NOTE: If the effective expiration date is set in the system, it is also contained in this field.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.financial_product = ProtoField.new("Financial Product", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.financialproduct", ftypes.UINT8, nil, nil, nil, "Values: 0 = Not applicable 1 = Option 2 = Forward 3 = Future 4 = FRA 5 = Cash 6 = Payment 7 = Exchange Rate 8 = Interest Rate Swap 9 = REPO 10 = Synthetic Box Leg/Reference 11 = Standard Combination 12 = Guarantee 13 = OTC General 14 = Equity Warrant 15 = Security Lending")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.isin = ProtoField.new("Isin", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.isin", ftypes.STRING, nil, nil, nil, "ISIN code identifying security.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_delta = ProtoField.new("Leg Delta", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.legdelta", ftypes.UINT32, nil, nil, nil, "The leg delta as specified in the TMC for Covered Options")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_order_book_id = ProtoField.new("Leg Order Book Id", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.legorderbookid", ftypes.UINT32, nil, nil, nil, "Order book ID of Leg instrument")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_price_future = ProtoField.new("Leg Price Future", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.legpricefuture", ftypes.UINT32, nil, nil, nil, "The price of the Future leg as specified in the TMC for Covered Options")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_quantity_future = ProtoField.new("Leg Quantity Future", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.legquantityfuture", ftypes.UINT32, nil, nil, nil, "The quantity multiple of the Future leg in the TMC for Covered Options, as calculated by the system")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.legratio", ftypes.UINT32)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_side = ProtoField.new("Leg Side", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.legside", ftypes.STRING, nil, nil, nil, "Values: B = As Defined C = Opposite")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.long_name = ProtoField.new("Long Name", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.longname", ftypes.STRING, nil, nil, nil, "Human-readable long name of security.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.market_id = ProtoField.new("Market Id", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.marketid", ftypes.UINT16)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.match_id = ProtoField.new("Match Id", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.matchid", ftypes.UINT64)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_count = ProtoField.new("Message Count", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_length = ProtoField.new("Message Length", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_type = ProtoField.new("Message Type", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.minimum_quantity_and_multiple = ProtoField.new("Minimum Quantity And Multiple", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.minimumquantityandmultiple", ftypes.UINT32, nil, nil, nil, "Minimum quantity and quantity multiple for Cov- ered Options calculated by the system.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.nominal_value = ProtoField.new("Nominal Value", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.nominalvalue", ftypes.UINT64, nil, nil, nil, "Nominal value.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_nominal_value = ProtoField.new("Number Of Decimals In Nominal Value", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.numberofdecimalsinnominalvalue", ftypes.UINT16, nil, nil, nil, "This value defines the number of decimals in Nom- inal Value.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_price = ProtoField.new("Number Of Decimals In Price", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.numberofdecimalsinprice", ftypes.UINT16, nil, nil, nil, "This value defines the number of decimals used in price for this order book. NOTE: A value of 256 means that the instrument is traded in fractions (each fraction is 1/256).")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_strike_price = ProtoField.new("Number Of Decimals In Strike Price", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.numberofdecimalsinstrikeprice", ftypes.UINT16, nil, nil, nil, "This value defines the number of decimals used in Strike Price for this order book. NOTE: Only applicable for derivative instruments.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs. NOTE: Only applicable for combination instruments.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.odd_lot_size = ProtoField.new("Odd Lot Size", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.oddlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represent an odd lot for the order book. NOTE: A value of 0 indicates that this lot type is undefined for the order book. The document states no data type for this field. Numeric is taken from the Nasdaq Nordic Equities TotalView Itch specification, which types Round Lot Size as Integer.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.open_interest = ProtoField.new("Open Interest", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.openinterest", ftypes.UINT64, nil, nil, nil, "Open interest.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_id = ProtoField.new("Order Book Id", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.orderbookid", ftypes.UINT32, nil, nil, nil, "Denotes the primary identifier of an order book. NOTE: Expired Order book IDs may be reused for new instruments.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price = ProtoField.new("Price", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.price", ftypes.INT32, nil, nil, nil, "If set to MIN_INT (decimal -2147483648), it means that no price is available.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_from = ProtoField.new("Price From", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.pricefrom", ftypes.INT32, nil, nil, nil, "Start of price range for this entry.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_to = ProtoField.new("Price To", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.priceto", ftypes.INT32, nil, nil, nil, "End of price range for this entry. Zero (0) means infinity.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_type = ProtoField.new("Price Type", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.pricetype", ftypes.STRING, nil, nil, nil, "Type of price published. Valid values: “P” = Preliminary Settlement Price “F” = Final Settlement Price “I” = Index Price “U” = Underlying Price")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.put_or_call = ProtoField.new("Put Or Call", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.putorcall", ftypes.UINT8, nil, nil, nil, "Option type. Values: 1 = Call 2 = Put NOTE: A value of 0 indicates that Put or Call is un- defined for the order book.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.reserved = ProtoField.new("Reserved", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.reserved", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the quantity that represent a round lot for the issue The document states no data type for this field. Numeric is taken from the Nasdaq Nordic Equities TotalView Itch specification, which types Round Lot Size as Integer.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.second = ProtoField.new("Second", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.second", ftypes.UINT32, nil, nil, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC)")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.second_reserved = ProtoField.new("Second Reserved", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.secondreserved", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.session = ProtoField.new("Session", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.state_name = ProtoField.new("State Name", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.statename", ftypes.STRING, nil, nil, nil, "Name of Order book State")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.strategy_subtype = ProtoField.new("Strategy Subtype", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.strategysubtype", ftypes.UINT8, nil, nil, nil, "Strategy subtype. Values: 0 = Not applicable 1 = Covered Option The document states the data type as Byte, which it does not declare. Numeric is what is written here, the two being the same at one byte.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.strike_price = ProtoField.new("Strike Price", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.strikeprice", ftypes.INT32, nil, nil, nil, "NOTE: Only applicable for derivative instruments.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.symbol = ProtoField.new("Symbol", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.symbol", ftypes.STRING, nil, nil, nil, "Security short name.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.tick_size = ProtoField.new("Tick Size", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.ticksize", ftypes.INT64, nil, nil, nil, "Tick Size for the give price range")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_agreement_utc = ProtoField.new("Time Of Trade Agreement", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.timeoftradeagreement.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_agreement = ProtoField.new("Time Of Trade Agreement", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.timeoftradeagreement", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_dissemination_utc = ProtoField.new("Time Of Trade Dissemination", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.timeoftradedissemination.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_dissemination = ProtoField.new("Time Of Trade Dissemination", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.timeoftradedissemination", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_execution_utc = ProtoField.new("Time Of Trade Execution", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.timeoftradeexecution.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_execution = ProtoField.new("Time Of Trade Execution", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.timeoftradeexecution", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.timestamp_nanoseconds = ProtoField.new("Timestamp Nanoseconds", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.timestampnanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of the timestamp.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.tradeprice", ftypes.INT32)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.trade_type = ProtoField.new("Trade Type", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.tradetype", ftypes.UINT16, nil, nil, nil, "Values: 1 = Block Trade 2 = Exchange for Physical 11 = Exchange for Risk 14 = Exchange for Options")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.traded_quantity = ProtoField.new("Traded Quantity", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.tradedquantity", ftypes.UINT64)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.trading_currency = ProtoField.new("Trading Currency", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.tradingcurrency", ftypes.STRING, nil, nil, nil, "Trading currency.")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.underlying_order_book_id = ProtoField.new("Underlying Order Book Id", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.underlyingorderbookid", ftypes.UINT32, nil, nil, nil, "Order book ID of underlying instrument. NOTE: Only applicable for derivative instruments except for combinations")

-- Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Framing
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message = ProtoField.new("Message", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_header = ProtoField.new("Message Header", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.packet = ProtoField.new("Packet", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NfxFutures MarketData 2.30.7 Application Messages
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.brokentrademessage", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.combination_order_book_leg = ProtoField.new("Combination Order Book Leg", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.combinationorderbookleg", ftypes.STRING, nil, nil, nil, "Combination Order book Directory Message")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.open_interest_message = ProtoField.new("Open Interest Message", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.openinterestmessage", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_directory = ProtoField.new("Order Book Directory", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.orderbookdirectory", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_state_message = ProtoField.new("Order Book State Message", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.orderbookstatemessage", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_message = ProtoField.new("Price Message", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.pricemessage", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.reported_trade = ProtoField.new("Reported Trade", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.reportedtrade", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.seconds_message = ProtoField.new("Seconds Message", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.secondsmessage", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.systemeventmessage", ftypes.STRING)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.tick_size_table_entry = ProtoField.new("Tick Size Table Entry", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.ticksizetableentry", ftypes.STRING, nil, nil, nil, "L - Tick Size Message.")

-- Nasdaq NfxFutures MarketData 2.30.7 Session Messages
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Generated Fields
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_index = ProtoField.new("Message Index", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.messageindex", ftypes.UINT16)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_price = ProtoField.new("Scaled Price", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.scaledprice", ftypes.DOUBLE)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_price_from = ProtoField.new("Scaled Price From", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.scaledpricefrom", ftypes.DOUBLE)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_price_to = ProtoField.new("Scaled Price To", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.scaledpriceto", ftypes.DOUBLE)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_tick_size = ProtoField.new("Scaled Tick Size", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.scaledticksize", ftypes.DOUBLE)
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_trade_price = ProtoField.new("Scaled Trade Price", "nasdaq.nfxfutures.marketdata.geniumamd.v2.30.7.scaledtradeprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_format = 3

-- Scaled Tick Size format (true = decimal-scaled, false = raw mantissa)
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Show Options
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.resolve_records = Pref.bool("Order Book Directory", show.records, "Cache records and resolve cross-packet lookups")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.resolve_records then
    show.records = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.resolve_records
  end
  if show.application_messages ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_headers then
    show.headers = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_structs then
    show.structs = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_indexes then
    show.indexes = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_sequences then
    show.sequences = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.show_sequences
  end
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.format_decimals then
    nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.format_decimals
  end
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_format ~= omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.timestamp_format then
    nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_format = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.prefs.timestamp_format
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
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation = {}
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.data = function(packet)
  local key = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.key(packet)
  local data = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.flows[key]
  if data == nil then
    data = { order_book_directory = {} }
    nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.current = nil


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
-- Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Block Lot Size: Indicates the number of securities that represent a block lot for the order book.
-- NOTE: A value of 0 indicates that this lot type is undefined for the order book. The document
-- states no data type for this field. Numeric is taken from the Nasdaq Nordic Equities TotalView
-- Itch specification, which types Round Lot Size as Integer.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size = {}

-- Size: Block Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.size = 4

-- Parse: Block Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.parse = TvbRange.uint

-- Display: Block Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.display = function(value)
  return "Block Lot Size: "..value
end

-- Dissect: Block Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.block_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Combination Order Book Id: Denotes the primary identifier of an order book. NOTE: Expired Order
-- book IDs may be reused for new instruments.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id = {}

-- Size: Combination Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.size = 4

-- Parse: Combination Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.parse = TvbRange.uint

-- Display: Combination Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.display = function(value)
  return "Combination Order Book Id: "..value
end

-- Dissect: Combination Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.combination_order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Combo Group Id: Used to group combination order book executions and the trades in the constituent
-- order books to- gether.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id = {}

-- Size: Combo Group Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.size = 4

-- Parse: Combo Group Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.parse = TvbRange.uint

-- Display: Combo Group Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.display = function(value)
  return "Combo Group Id: "..value
end

-- Dissect: Combo Group Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.combo_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: The system supports the following event codes on a daily basis: “O” = Start of
-- Messages. Outside of time stamp messages, the start of day message is the first message sent in
-- any trading day. “C” = End of Messages. This is always the last mes- sage sent in any trading
-- day.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code = {}

-- Size: Event Code
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.size = 1

-- Parse: Event Code
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.display = function(value)
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Date of expiration. NOTE: Only applicable for derivative instruments. NOTE: If
-- the effective expiration date is set in the system, it is also contained in this field.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date = {}

-- Size: Expiration Date
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.size = 4

-- Parse: Expiration Date
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.parse = TvbRange.uint

-- Display: Expiration Date
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiration Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiration Date
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product: Values: 0 = Not applicable 1 = Option 2 = Forward 3 = Future 4 = FRA 5 = Cash
-- 6 = Payment 7 = Exchange Rate 8 = Interest Rate Swap 9 = REPO 10 = Synthetic Box Leg/Reference 11
-- = Standard Combination 12 = Guarantee 13 = OTC General 14 = Equity Warrant 15 = Security Lending

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product = {}

-- Size: Financial Product
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.size = 1

-- Parse: Financial Product
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.parse = TvbRange.uint

-- Display: Financial Product
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.labels = {
  [0] = "Financial Product: Not Applicable (0)",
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

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.display = function(value)
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN code identifying security.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin = {}

-- Size: Isin
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin.size = 12

-- Display: Isin
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Delta: The leg delta as specified in the TMC for Covered Options

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta = {}

-- Size: Leg Delta
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.size = 4

-- Parse: Leg Delta
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.parse = TvbRange.uint

-- Display: Leg Delta
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.display = function(value)
  return "Leg Delta: "..value
end

-- Dissect: Leg Delta
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Order Book Id: Order book ID of Leg instrument

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id = {}

-- Size: Leg Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.size = 4

-- Parse: Leg Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.parse = TvbRange.uint

-- Display: Leg Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.display = function(value)
  return "Leg Order Book Id: "..value
end

-- Dissect: Leg Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Price Future: The price of the Future leg as specified in the TMC for Covered Options

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future = {}

-- Size: Leg Price Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.size = 4

-- Parse: Leg Price Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.parse = TvbRange.uint

-- Display: Leg Price Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.display = function(value)
  return "Leg Price Future: "..value
end

-- Dissect: Leg Price Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_price_future, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Quantity Future: The quantity multiple of the Future leg in the TMC for Covered Options, as
-- calculated by the system

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future = {}

-- Size: Leg Quantity Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.size = 4

-- Parse: Leg Quantity Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.parse = TvbRange.uint

-- Display: Leg Quantity Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.display = function(value)
  return "Leg Quantity Future: "..value
end

-- Dissect: Leg Quantity Future
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_quantity_future, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: Values: B = As Defined C = Opposite

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side = {}

-- Size: Leg Side
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.size = 1

-- Parse: Leg Side
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.parse = TvbRange.string

-- Display: Leg Side
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.labels = {
  ["B"] = "Leg Side: As Defined (B)",
  ["C"] = "Leg Side: Opposite (C)",
}

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.display = function(value)
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Name: Human-readable long name of security.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name = {}

-- Size: Long Name
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name.size = 32

-- Display: Long Name
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name.display = function(value)
  return "Long Name: "..value
end

-- Dissect: Long Name
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id = {}

-- Size: Market Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.size = 2

-- Parse: Market Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.parse = TvbRange.uint

-- Display: Market Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.display = function(value)
  return "Market Id: "..value
end

-- Dissect: Market Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id = {}

-- Size: Match Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.size = 8

-- Parse: Match Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.parse = TvbRange.uint64

-- Display: Match Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count = {}

-- Size: Message Count
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.size = 2

-- Parse: Message Count
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length = {}

-- Size: Message Length
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.size = 2

-- Parse: Message Length
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type = {}

-- Size: Message Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.size = 1

-- Parse: Message Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Quantity And Multiple: Minimum quantity and quantity multiple for Cov- ered Options
-- calculated by the system.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple = {}

-- Size: Minimum Quantity And Multiple
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.size = 4

-- Parse: Minimum Quantity And Multiple
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.parse = TvbRange.uint

-- Display: Minimum Quantity And Multiple
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.display = function(value)
  return "Minimum Quantity And Multiple: "..value
end

-- Dissect: Minimum Quantity And Multiple
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.minimum_quantity_and_multiple, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value: Nominal value.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value = {}

-- Size: Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.size = 8

-- Parse: Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.parse = TvbRange.uint64

-- Display: Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Nominal Value: This value defines the number of decimals in Nom- inal
-- Value.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value = {}

-- Size: Number Of Decimals In Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.size = 2

-- Parse: Number Of Decimals In Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.parse = TvbRange.uint

-- Display: Number Of Decimals In Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.display = function(value)
  return "Number Of Decimals In Nominal Value: "..value
end

-- Dissect: Number Of Decimals In Nominal Value
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Price: This value defines the number of decimals used in price for this
-- order book. NOTE: A value of 256 means that the instrument is traded in fractions (each fraction
-- is 1/256).

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price = {}

-- Size: Number Of Decimals In Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.size = 2

-- Parse: Number Of Decimals In Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.parse = TvbRange.uint

-- Display: Number Of Decimals In Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.display = function(value)
  return "Number Of Decimals In Price: "..value
end

-- Dissect: Number Of Decimals In Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Strike Price: This value defines the number of decimals used in Strike
-- Price for this order book. NOTE: Only applicable for derivative instruments.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price = {}

-- Size: Number Of Decimals In Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.size = 2

-- Parse: Number Of Decimals In Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.parse = TvbRange.uint

-- Display: Number Of Decimals In Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.display = function(value)
  return "Number Of Decimals In Strike Price: "..value
end

-- Dissect: Number Of Decimals In Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs. NOTE: Only applicable for combination instruments.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Size: Indicates the number of securities that represent an odd lot for the order book.
-- NOTE: A value of 0 indicates that this lot type is undefined for the order book. The document
-- states no data type for this field. Numeric is taken from the Nasdaq Nordic Equities TotalView
-- Itch specification, which types Round Lot Size as Integer.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size = {}

-- Size: Odd Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.size = 4

-- Parse: Odd Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.parse = TvbRange.uint

-- Display: Odd Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.display = function(value)
  return "Odd Lot Size: "..value
end

-- Dissect: Odd Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.odd_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest: Open interest.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest = {}

-- Size: Open Interest
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.size = 8

-- Parse: Open Interest
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.parse = TvbRange.uint64

-- Display: Open Interest
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Dissect: Open Interest
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Denotes the primary identifier of an order book. NOTE: Expired Order book IDs may
-- be reused for new instruments.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id = {}

-- Size: Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size = 4

-- Parse: Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.parse = TvbRange.uint

-- Lookup: Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.lookup = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.display(value, buffer, offset, packet, parent)

  if not show.records then
    nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.current = nil
    tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_id, range, value, display)

    return offset + length, value
  end

  -- Lookup Order Book Directory record
  local record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.current.order_book_directory[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.current = record

  local field_tree = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_id, range, value, display)

  if record ~= nil then
    if record.number_of_decimals_in_price ~= nil then
      local entry_number_of_decimals_in_price = tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_price, record.number_of_decimals_in_price)
      tree.set_generated(entry_number_of_decimals_in_price)
    end
    if record.number_of_decimals_in_strike_price ~= nil then
      local entry_number_of_decimals_in_strike_price = tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_strike_price, record.number_of_decimals_in_strike_price)
      tree.set_generated(entry_number_of_decimals_in_strike_price)
    end
    if record.number_of_decimals_in_nominal_value ~= nil then
      local entry_number_of_decimals_in_nominal_value = tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.number_of_decimals_in_nominal_value, record.number_of_decimals_in_nominal_value)
      tree.set_generated(entry_number_of_decimals_in_nominal_value)
    end
  end

  return offset + length, value, record
end

-- Display: Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: If set to MIN_INT (decimal -2147483648), it means that no price is available.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price = {}

-- Size: Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.size = 4

-- Parse: Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.parse = TvbRange.int

-- Display: Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price From: Start of price range for this entry.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from = {}

-- Size: Price From
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.size = 4

-- Parse: Price From
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.parse = TvbRange.int

-- Display: Price From
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.display = function(value)
  return "Price From: "..value
end

-- Dissect: Price From
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_from, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price To: End of price range for this entry. Zero (0) means infinity.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to = {}

-- Size: Price To
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.size = 4

-- Parse: Price To
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.parse = TvbRange.int

-- Display: Price To
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.display = function(value)
  return "Price To: "..value
end

-- Dissect: Price To
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type: Type of price published. Valid values: “P” = Preliminary Settlement Price “F” = Final
-- Settlement Price “I” = Index Price “U” = Underlying Price

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type = {}

-- Size: Price Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.size = 1

-- Parse: Price Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.parse = TvbRange.string

-- Display: Price Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.labels = {
  ["P"] = "Price Type: Preliminary Settlement Price (P)",
  ["F"] = "Price Type: Final Settlement Price (F)",
  ["I"] = "Price Type: Index Price (I)",
  ["U"] = "Price Type: Underlying Price (U)",
}

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.display = function(value)
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: Option type. Values: 1 = Call 2 = Put NOTE: A value of 0 indicates that Put or Call
-- is un- defined for the order book.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call = {}

-- Size: Put Or Call
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.size = 1

-- Parse: Put Or Call
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.labels = {
  [1] = "Put Or Call: Call (1)",
  [2] = "Put Or Call: Put (2)",
}

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.display = function(value)
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved = {}

-- Size: Reserved
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved.size = 7

-- Display: Reserved
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the quantity that represent a round lot for the issue The document
-- states no data type for this field. Numeric is taken from the Nasdaq Nordic Equities TotalView
-- Itch specification, which types Round Lot Size as Integer.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Unix time (number of seconds since 1970-01-01 00:00:00 UTC)

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second = {}

-- Size: Second
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.size = 4

-- Parse: Second
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.parse = TvbRange.uint

-- Display: Second
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.second, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved = {}

-- Size: Second Reserved
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved.size = 7

-- Display: Second Reserved
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved.display = function(value)
  return "Second Reserved: "..value
end

-- Dissect: Second Reserved
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.second_reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number = {}

-- Size: Sequence Number
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session = {}

-- Size: Session
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session.size = 10

-- Display: Session
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session.size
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

  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State Name: Name of Order book State

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name = {}

-- Size: State Name
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name.size = 20

-- Display: State Name
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name.display = function(value)
  return "State Name: "..value
end

-- Dissect: State Name
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.state_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Subtype: Strategy subtype. Values: 0 = Not applicable 1 = Covered Option The document
-- states the data type as Byte, which it does not declare. Numeric is what is written here, the two
-- being the same at one byte.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype = {}

-- Size: Strategy Subtype
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.size = 1

-- Parse: Strategy Subtype
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.parse = TvbRange.uint

-- Display: Strategy Subtype
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.labels = {
  [0] = "Strategy Subtype: Not Applicable (0)",
  [1] = "Strategy Subtype: Covered Option (1)",
}

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.display = function(value)
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.labels[value] or "Strategy Subtype: Unknown("..value..")"
end

-- Dissect: Strategy Subtype
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.strategy_subtype, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: NOTE: Only applicable for derivative instruments.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price = {}

-- Size: Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.size = 4

-- Parse: Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.parse = TvbRange.int

-- Display: Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security short name.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol = {}

-- Size: Symbol
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol.size = 32

-- Display: Symbol
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: Tick Size for the give price range

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size = {}

-- Size: Tick Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.size = 8

-- Parse: Tick Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.parse = TvbRange.int64

-- Display: Tick Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Of Trade Agreement

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement = {}

-- Size: Time Of Trade Agreement
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement.size = 8

-- Parse: Time Of Trade Agreement
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement.parse = TvbRange.uint64

-- Dissect: Time Of Trade Agreement
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement.size
  local range = buffer(offset, length)
  local packed = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_agreement_utc
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_format == 2 then field = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_agreement end

  local millis = (packed % 1000):tonumber()
  local civil = (packed / 1000):tonumber()
  local year = math.floor(civil / 10000000000)
  local month = math.floor(civil / 100000000) % 100
  local day = math.floor(civil / 1000000) % 100
  local hour = math.floor(civil / 10000) % 100
  local minute = math.floor(civil / 100) % 100
  local second = civil % 100

  if month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Time Of Trade Agreement: " .. tostring(packed))
    return offset + length, packed
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  local seconds = days * 86400 + hour * 3600 + minute * 60 + second
  local nanos = millis * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, packed
end

-- ***********************************************************************
-- Time Of Trade Dissemination

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination = {}

-- Size: Time Of Trade Dissemination
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination.size = 8

-- Parse: Time Of Trade Dissemination
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination.parse = TvbRange.uint64

-- Dissect: Time Of Trade Dissemination
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination.size
  local range = buffer(offset, length)
  local packed = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_dissemination_utc
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_format == 2 then field = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_dissemination end

  local millis = (packed % 1000):tonumber()
  local civil = (packed / 1000):tonumber()
  local year = math.floor(civil / 10000000000)
  local month = math.floor(civil / 100000000) % 100
  local day = math.floor(civil / 1000000) % 100
  local hour = math.floor(civil / 10000) % 100
  local minute = math.floor(civil / 100) % 100
  local second = civil % 100

  if month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Time Of Trade Dissemination: " .. tostring(packed))
    return offset + length, packed
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  local seconds = days * 86400 + hour * 3600 + minute * 60 + second
  local nanos = millis * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, packed
end

-- ***********************************************************************
-- Time Of Trade Execution

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution = {}

-- Size: Time Of Trade Execution
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution.size = 8

-- Parse: Time Of Trade Execution
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution.parse = TvbRange.uint64

-- Dissect: Time Of Trade Execution
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution.size
  local range = buffer(offset, length)
  local packed = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_execution_utc
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_format == 2 then field = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.time_of_trade_execution end

  local millis = (packed % 1000):tonumber()
  local civil = (packed / 1000):tonumber()
  local year = math.floor(civil / 10000000000)
  local month = math.floor(civil / 100000000) % 100
  local day = math.floor(civil / 1000000) % 100
  local hour = math.floor(civil / 10000) % 100
  local minute = math.floor(civil / 100) % 100
  local second = civil % 100

  if month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Time Of Trade Execution: " .. tostring(packed))
    return offset + length, packed
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  local seconds = days * 86400 + hour * 3600 + minute * 60 + second
  local nanos = millis * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, packed
end

-- ***********************************************************************
-- Timestamp Nanoseconds: Nanoseconds portion of the timestamp.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds = {}

-- Size: Timestamp Nanoseconds
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size = 4

-- Parse: Timestamp Nanoseconds
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.parse = TvbRange.uint

-- Display: Timestamp Nanoseconds
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.display = function(value)
  return "Timestamp Nanoseconds: "..value
end

-- Dissect: Timestamp Nanoseconds
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.timestamp_nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price = {}

-- Size: Trade Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.size = 4

-- Parse: Trade Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.parse = TvbRange.int

-- Display: Trade Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Dissect: Trade Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Values: 1 = Block Trade 2 = Exchange for Physical 11 = Exchange for Risk 14 =
-- Exchange for Options

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type = {}

-- Size: Trade Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.size = 2

-- Parse: Trade Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.parse = TvbRange.uint

-- Display: Trade Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.labels = {
  [1] = "Trade Type: Block Trade (1)",
  [2] = "Trade Type: Exchange For Physical (2)",
  [11] = "Trade Type: Exchange For Risk (11)",
  [14] = "Trade Type: Exchange For Options (14)",
}

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.display = function(value)
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Traded Quantity

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity = {}

-- Size: Traded Quantity
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.size = 8

-- Parse: Traded Quantity
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.parse = TvbRange.uint64

-- Display: Traded Quantity
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.display = function(value)
  return "Traded Quantity: "..value
end

-- Dissect: Traded Quantity
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.traded_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency: Trading currency.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency = {}

-- Size: Trading Currency
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency.size = 3

-- Display: Trading Currency
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Order Book Id: Order book ID of underlying instrument. NOTE: Only applicable for
-- derivative instruments except for combinations

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id = {}

-- Size: Underlying Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.size = 4

-- Parse: Underlying Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.parse = TvbRange.uint

-- Display: Underlying Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.display = function(value)
  return "Underlying Order Book Id: "..value
end

-- Dissect: Underlying Order Book Id
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.parse(range)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.underlying_order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Price

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price = {}

-- Display: Scaled Price in fractions
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price: " .. text
end

-- Display: Scaled Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.display = function(value)
  return "Scaled Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.composite = function(buffer, offset, record, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if record.number_of_decimals_in_price == 256 then
    value = mantissa / 256
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.display_fraction(value)
  else
    value = mantissa / (10 ^ record.number_of_decimals_in_price)
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.display(value)
  end

  local field_tree = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_price, range, value, display)
  local mantissa_display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.display(mantissa)

  tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price, range, mantissa, mantissa_display)

  local number_of_decimals_in_price_entry = tree.add(field_tree, "Number Of Decimals In Price: " .. tostring(record.number_of_decimals_in_price))
  tree.set_generated(number_of_decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals then
    local record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.current
    if record ~= nil and record.number_of_decimals_in_price ~= nil then
      return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Price From

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from = {}

-- Display: Scaled Price From in fractions
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price From: " .. text
end

-- Display: Scaled Price From
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.display = function(value)
  return "Scaled Price From: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price From
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.composite = function(buffer, offset, record, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if record.number_of_decimals_in_price == 256 then
    value = mantissa / 256
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.display_fraction(value)
  else
    value = mantissa / (10 ^ record.number_of_decimals_in_price)
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.display(value)
  end

  local field_tree = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_price_from, range, value, display)
  local mantissa_display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.display(mantissa)

  tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_from, range, mantissa, mantissa_display)

  local number_of_decimals_in_price_entry = tree.add(field_tree, "Number Of Decimals In Price: " .. tostring(record.number_of_decimals_in_price))
  tree.set_generated(number_of_decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price From
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals then
    local record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.current
    if record ~= nil and record.number_of_decimals_in_price ~= nil then
      return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.composite(buffer, offset, record, packet, parent)
    end
  end

  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Price To

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to = {}

-- Display: Scaled Price To in fractions
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price To: " .. text
end

-- Display: Scaled Price To
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.display = function(value)
  return "Scaled Price To: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price To
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.composite = function(buffer, offset, record, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if record.number_of_decimals_in_price == 256 then
    value = mantissa / 256
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.display_fraction(value)
  else
    value = mantissa / (10 ^ record.number_of_decimals_in_price)
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.display(value)
  end

  local field_tree = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_price_to, range, value, display)
  local mantissa_display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.display(mantissa)

  tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_to, range, mantissa, mantissa_display)

  local number_of_decimals_in_price_entry = tree.add(field_tree, "Number Of Decimals In Price: " .. tostring(record.number_of_decimals_in_price))
  tree.set_generated(number_of_decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price To
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals then
    local record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.current
    if record ~= nil and record.number_of_decimals_in_price ~= nil then
      return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.composite(buffer, offset, record, packet, parent)
    end
  end

  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Tick Size

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size = {}

-- Display: Scaled Tick Size in fractions
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Tick Size: " .. text
end

-- Display: Scaled Tick Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.display = function(value)
  return "Scaled Tick Size: " .. string.format("%.15g", value)
end

-- Composite: Scaled Tick Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.composite = function(buffer, offset, record, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.size
  local range = buffer(offset, length)
  local mantissa = range:int64()

  local value
  local display
  if record.number_of_decimals_in_price == 256 then
    value = mantissa:tonumber() / 256
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.display_fraction(value)
  else
    value = mantissa:tonumber() / (10 ^ record.number_of_decimals_in_price)
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.display(value)
  end

  local field_tree = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_tick_size, range, value, display)
  local mantissa_display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.display(mantissa)

  tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.tick_size, range, mantissa, mantissa_display)

  local number_of_decimals_in_price_entry = tree.add(field_tree, "Number Of Decimals In Price: " .. tostring(record.number_of_decimals_in_price))
  tree.set_generated(number_of_decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Tick Size
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals then
    local record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.current
    if record ~= nil and record.number_of_decimals_in_price ~= nil then
      return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.composite(buffer, offset, record, packet, parent)
    end
  end

  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Trade Price

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price = {}

-- Display: Scaled Trade Price in fractions
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Trade Price: " .. text
end

-- Display: Scaled Trade Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.display = function(value)
  return "Scaled Trade Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Trade Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.composite = function(buffer, offset, record, packet, parent)
  local length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if record.number_of_decimals_in_price == 256 then
    value = mantissa / 256
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.display_fraction(value)
  else
    value = mantissa / (10 ^ record.number_of_decimals_in_price)
    display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.display(value)
  end

  local field_tree = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.scaled_trade_price, range, value, display)
  local mantissa_display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.display(mantissa)

  tree.add(field_tree, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.trade_price, range, mantissa, mantissa_display)

  local number_of_decimals_in_price_entry = tree.add(field_tree, "Number Of Decimals In Price: " .. tostring(record.number_of_decimals_in_price))
  tree.set_generated(number_of_decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Trade Price
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.format_decimals then
    local record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.current
    if record ~= nil and record.number_of_decimals_in_price ~= nil then
      return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NfxFutures MarketData GeniumAmd 2.30.7
-----------------------------------------------------------------------

-- ***********************************************************************
-- Price Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message = {}

-- Size: Price Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price.size

-- Display: Price Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Price Type: Alpha
  index, price_type = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_type.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.price_message, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Open Interest Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message = {}

-- Size: Open Interest Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.size

-- Display: Open Interest Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Open Interest: Numeric
  index, open_interest = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.open_interest_message, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.size

-- Display: Broken Trade Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reported Trade

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade = {}

-- Size: Reported Trade
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_price.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved.size

-- Display: Reported Trade
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reported Trade
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Traded Quantity: Numeric
  index, traded_quantity = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.traded_quantity.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.match_id.dissect(buffer, index, packet, parent)

  -- Combo Group Id: Numeric
  index, combo_group_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combo_group_id.dissect(buffer, index, packet, parent)

  -- Time Of Trade Execution: Datetime
  index, time_of_trade_execution = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_execution.dissect(buffer, index, packet, parent)

  -- Time Of Trade Agreement: Datetime
  index, time_of_trade_agreement = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_agreement.dissect(buffer, index, packet, parent)

  -- Time Of Trade Dissemination: Datetime
  index, time_of_trade_dissemination = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.time_of_trade_dissemination.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_trade_price.dissect(buffer, index, packet, parent)

  -- Trade Type: Numeric
  index, trade_type = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trade_type.dissect(buffer, index, packet, parent)

  -- Reserved: Alpha
  index, reserved = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reserved.dissect(buffer, index, packet, parent)

  -- Second Reserved: Alpha
  index, second_reserved = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second_reserved.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reported Trade
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.reported_trade, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message = {}

-- Size: Order Book State Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name.size

-- Display: Order Book State Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.lookup(buffer, index, packet, parent)

  -- State Name: Alpha
  index, state_name = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.state_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_state_message, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message = {}

-- Size: System Event Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.size

-- Display: System Event Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Size Table Entry: L - Tick Size Message.

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry = {}

-- Size: Tick Size Table Entry
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_from.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_to.size

-- Display: Tick Size Table Entry
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Size Table Entry
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_tick_size.dissect(buffer, index, packet, parent)

  -- Price From: Price
  index, price_from = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_from.dissect(buffer, index, packet, parent)

  -- Price To: Price
  index, price_to = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.scaled_price_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Size Table Entry
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.tick_size_table_entry, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Combination Order Book Leg: Combination Order book Directory Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg = {}

-- Size: Combination Order Book Leg
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.size

-- Display: Combination Order Book Leg
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Order Book Leg
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Combination Order Book Id: Numeric
  index, combination_order_book_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_id.dissect(buffer, index, packet, parent)

  -- Leg Order Book Id: Numeric
  index, leg_order_book_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_order_book_id.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Numeric
  index, leg_ratio = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Price Future: Numeric
  index, leg_price_future = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_price_future.dissect(buffer, index, packet, parent)

  -- Leg Delta: Numeric
  index, leg_delta = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_delta.dissect(buffer, index, packet, parent)

  -- Leg Quantity Future: Numeric
  index, leg_quantity_future = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.leg_quantity_future.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Order Book Leg
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.combination_order_book_leg, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Directory

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory = {}

-- Size: Order Book Directory
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.size

-- Display: Order Book Directory
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Directory
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Numeric
  index, timestamp_nanoseconds = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.trading_currency.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Price: Numeric
  index, number_of_decimals_in_price = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_price.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Nominal Value: Numeric
  index, number_of_decimals_in_nominal_value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.nominal_value.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Numeric
  index, number_of_legs = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_legs.dissect(buffer, index, packet, parent)

  -- Underlying Order Book Id: Numeric
  index, underlying_order_book_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.underlying_order_book_id.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strike_price.dissect(buffer, index, packet, parent)

  -- Expiration Date: Date
  index, expiration_date = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.expiration_date.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Strike Price: Numeric
  index, number_of_decimals_in_strike_price = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.number_of_decimals_in_strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Numeric
  index, put_or_call = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.put_or_call.dissect(buffer, index, packet, parent)

  -- Market Id: Numeric
  index, market_id = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.market_id.dissect(buffer, index, packet, parent)

  -- Strategy Subtype: Numeric
  index, strategy_subtype = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.strategy_subtype.dissect(buffer, index, packet, parent)

  -- Minimum Quantity And Multiple: Numeric
  index, minimum_quantity_and_multiple = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.minimum_quantity_and_multiple.dissect(buffer, index, packet, parent)

  -- Cache Order Book Directory record by order_book_id
  if show.records and not packet.visited then
    nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.current.order_book_directory[order_book_id] = {
      record_frame = packet.number,
      record_previous = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.current.order_book_directory[order_book_id],
      order_book_id = order_book_id,
      number_of_decimals_in_price = number_of_decimals_in_price,
      number_of_decimals_in_strike_price = number_of_decimals_in_strike_price,
      number_of_decimals_in_nominal_value = number_of_decimals_in_nominal_value,
    }
  end

  return index
end

-- Dissect: Order Book Directory
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.order_book_directory, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message = {}

-- Size: Seconds Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.size

-- Display: Seconds Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Numeric
  index, second = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.second.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Seconds Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.seconds_message, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.payload = {}

-- Dispatch: Payload
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.payload.dispatch = {
  ["T"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.seconds_message.dissect,
  ["R"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_directory.dissect,
  ["M"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.combination_order_book_leg.dissect,
  ["L"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.tick_size_table_entry.dissect,
  ["S"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.system_event_message.dissect,
  ["O"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.order_book_state_message.dissect,
  ["r"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.reported_trade.dissect,
  ["B"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.broken_trade_message.dissect,
  ["o"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.open_interest_message.dissect,
  ["p"] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.price_message.dissect,
}

-- Dissect: Payload
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header = {}

-- Size: Message Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.size

-- Display: Message Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String
  index, message_type = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message = {}

-- Read runtime size of: Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message_sequence_number, UInt64.new(nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 10 branches
  index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.message, buffer(offset, 0))
    local current = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.end_of_session = {}

-- Display: End Of Session
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.heartbeat = {}

-- Display: Heartbeat
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.messages = {}

-- Dispatch: Messages
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.messages.dispatch = {
  [0] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.heartbeat.dissect,
  [65535] = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header = {}

-- Size: Packet Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.size =
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.size + 
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.size

-- Display: Packet Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet = {}

-- Verify required size of Udp packet
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.size
end

-- Dissect Packet
nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.data(packet)
  if not packet.visited then
  end
  nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.init()
end

-- Dissector for Nasdaq NfxFutures MarketData GeniumAmd 2.30.7
function omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7, buffer(), omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.description, "("..buffer:len().." Bytes)")
  return nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 (Udp)
local function omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7
  omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NfxFutures MarketData GeniumAmd 2.30.7
omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7:register_heuristic("udp", omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7_udp_heuristic)

-- Register Nasdaq NfxFutures MarketData GeniumAmd 2.30.7 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nfxfutures_marketdata_geniumamd_v2_30_7)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.30.7
--   Date: Friday, November 17, 2017
--   Specification: Nasdaq AMD Market Data (2017-11).pdf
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
