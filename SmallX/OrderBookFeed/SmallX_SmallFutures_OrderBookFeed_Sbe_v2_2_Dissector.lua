-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- SmallX SmallFutures OrderBookFeed Sbe 2.2 Protocol
local omi_smallx_smallfutures_orderbookfeed_sbe_v2_2 = Proto("Omi.SmallX.SmallFutures.OrderBookFeed.Sbe.v2.2", "SmallX SmallFutures OrderBookFeed Sbe 2.2")

-- Protocol table
local smallx_smallfutures_orderbookfeed_sbe_v2_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- SmallX SmallFutures OrderBookFeed Sbe 2.2 Fields
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.administrative = ProtoField.new("Administrative", "smallx.smallfutures.orderbookfeed.sbe.v2.2.administrative", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when the packet contains an administrative message such as an indication of the retransmission error")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.aggressor_side = ProtoField.new("Aggressor Side", "smallx.smallfutures.orderbookfeed.sbe.v2.2.aggressorside", ftypes.STRING, nil, nil, nil, "Trade aggressor side")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.auction = ProtoField.new("Auction", "smallx.smallfutures.orderbookfeed.sbe.v2.2.auction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Trade is a result of opening auction")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.block_length = ProtoField.new("Block Length", "smallx.smallfutures.orderbookfeed.sbe.v2.2.blocklength", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_begin = ProtoField.new("Book Begin", "smallx.smallfutures.orderbookfeed.sbe.v2.2.bookbegin", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Set in the first Order Book Incremental or Order Book Snapshot message of an instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_end = ProtoField.new("Book End", "smallx.smallfutures.orderbookfeed.sbe.v2.2.bookend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Set in the last Order Book Incremental or Order Book Snapshot message of an instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_reset = ProtoField.new("Book Reset", "smallx.smallfutures.orderbookfeed.sbe.v2.2.bookreset", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Marks an instrument order book as empty; the next order book message should be applied to the empty book")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.buy_order_id = ProtoField.new("Buy Order Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.buyorderid", ftypes.INT64, nil, nil, nil, "Id of the 'buy' order. Order id here is the same as reported in FIX protocol")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.cfi_code = ProtoField.new("Cfi Code", "smallx.smallfutures.orderbookfeed.sbe.v2.2.cficode", ftypes.STRING, nil, nil, nil, "ISO 10962 instrument 6-character classification code")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.channel_id = ProtoField.new("Channel Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.channelid", ftypes.UINT8, nil, nil, nil, "Identifier of Market Data Channel distributing data for a group of instruments")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.close_price = ProtoField.new("Close Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.closeprice", ftypes.DOUBLE, nil, nil, nil, "Closing price for the summary date. In the Index Snapshot Message, the last index value for the day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.currency = ProtoField.new("Currency", "smallx.smallfutures.orderbookfeed.sbe.v2.2.currency", ftypes.STRING, nil, nil, nil, "ISO 4217 instrument currency code. For instance \"USD\"")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.delivery = ProtoField.new("Delivery", "smallx.smallfutures.orderbookfeed.sbe.v2.2.delivery", ftypes.STRING, nil, nil, nil, "Delivery style")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.description = ProtoField.new("Description", "smallx.smallfutures.orderbookfeed.sbe.v2.2.description", ftypes.STRING, nil, nil, nil, "Instrument text description")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.exercise_style = ProtoField.new("Exercise Style", "smallx.smallfutures.orderbookfeed.sbe.v2.2.exercisestyle", ftypes.STRING, nil, nil, nil, "Option exercise style")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.expiration_date = ProtoField.new("Expiration Date", "smallx.smallfutures.orderbookfeed.sbe.v2.2.expirationdate", ftypes.UINT16, nil, nil, nil, "Day of instrument final expiration settlement price calculation. For multi-leg instruments is usually defined as the nearest expiration date from all legs")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.expiration_style = ProtoField.new("Expiration Style", "smallx.smallfutures.orderbookfeed.sbe.v2.2.expirationstyle", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.first_trading_session_date = ProtoField.new("First Trading Session Date", "smallx.smallfutures.orderbookfeed.sbe.v2.2.firsttradingsessiondate", ftypes.UINT16, nil, nil, nil, "Instrument first trading business day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.frame_length = ProtoField.new("Frame Length", "smallx.smallfutures.orderbookfeed.sbe.v2.2.framelength", ftypes.UINT16, nil, nil, nil, "Total message size in bytes including this header length")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.group_dimension = ProtoField.new("Group Dimension", "smallx.smallfutures.orderbookfeed.sbe.v2.2.groupdimension", ftypes.STRING, nil, nil, nil, "GroupDimension")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.high_price = ProtoField.new("High Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest traded price for the session. In the Index Snapshot Message, the highest index value for the day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.implied = ProtoField.new("Implied", "smallx.smallfutures.orderbookfeed.sbe.v2.2.implied", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Implied order")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incarnation = ProtoField.new("Incarnation", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incarnation", ftypes.UINT16, nil, nil, nil, "Incarnation of the Market Data Channel")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incarnation_end = ProtoField.new("Incarnation End", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incarnationend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when the packet is incarnation end")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_message_instructions = ProtoField.new("Incremental Message Instructions", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incrementalmessageinstructions", ftypes.STRING, nil, nil, nil, "Incremental message handling instructions flags")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_orders_group = ProtoField.new("Incremental Orders Group", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incrementalordersgroup", ftypes.STRING, nil, nil, nil, "NoOrders")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_orders_groups = ProtoField.new("Incremental Orders Groups", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incrementalordersgroups", ftypes.STRING, nil, nil, nil, "Orders repeating group")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_trade_group = ProtoField.new("Incremental Trade Group", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incrementaltradegroup", ftypes.STRING, nil, nil, nil, "NoTrades")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_trade_groups = ProtoField.new("Incremental Trade Groups", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incrementaltradegroups", ftypes.STRING, nil, nil, nil, "Trades repeating group")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.index_count = ProtoField.new("Index Count", "smallx.smallfutures.orderbookfeed.sbe.v2.2.indexcount", ftypes.INT32, nil, nil, nil, "Total number of indices in the line publishing cycle")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.index_symbol = ProtoField.new("Index Symbol", "smallx.smallfutures.orderbookfeed.sbe.v2.2.indexsymbol", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_begin = ProtoField.new("Instrument Begin", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumentbegin", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Set in the first message of an instrument within a single transaction or snapshot replay")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_end = ProtoField.new("Instrument End", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumentend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Set in the last message of an instrument within a single transaction or snapshot replay")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_id = ProtoField.new("Instrument Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumentid", ftypes.INT32, nil, nil, nil, "Unique numeric identifier of the instrument, or of the index in the Index Snapshot Message")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_message_no = ProtoField.new("Instrument Message No", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumentmessageno", ftypes.INT64, nil, nil, nil, "Number of incremental message for the instrument. Starts with 1 on instrument creation and monotonically increases with each message sent for the instrument. In snapshot messages, the number of the instrument incremental message the snapshot reflects the instrument data for")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_trading_status = ProtoField.new("Instrument Trading Status", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumenttradingstatus", ftypes.STRING, nil, nil, nil, "Trading session status of the instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_type = ProtoField.new("Instrument Type", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumenttype", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_update_action = ProtoField.new("Instrument Update Action", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumentupdateaction", ftypes.STRING, nil, nil, nil, "Type of instrument update action")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_incremental_message_seq = ProtoField.new("Last Incremental Message Seq", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lastincrementalmessageseq", ftypes.INT64, nil, nil, nil, "Last incremental message sequence in this incarnation related to this instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_price = ProtoField.new("Last Trade Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lasttradeprice", ftypes.DOUBLE, nil, nil, nil, "Last traded price for the instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_size = ProtoField.new("Last Trade Size", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lasttradesize", ftypes.DOUBLE, nil, nil, nil, "Size of the last trade")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time_utc = ProtoField.new("Last Trade Time", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lasttradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp of the session last trade")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time = ProtoField.new("Last Trade Time", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lasttradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp of the session last trade")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time_optional_utc = ProtoField.new("Last Trade Time Optional", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lasttradetimeoptional.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp of the last trade for the day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time_optional = ProtoField.new("Last Trade Time Optional", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lasttradetimeoptional", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp of the last trade for the day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trading_session_date = ProtoField.new("Last Trading Session Date", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lasttradingsessiondate", ftypes.UINT16, nil, nil, nil, "Instrument last trading business day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_instrument_id = ProtoField.new("Leg Instrument Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.leginstrumentid", ftypes.INT32, nil, nil, nil, "Unique numeric ID of the leg instrument. The ID is used to reference instrument definition message of the leg transmitted in the snapshot line for getting details and all information data fields from it")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_product = ProtoField.new("Leg Product", "smallx.smallfutures.orderbookfeed.sbe.v2.2.legproduct", ftypes.STRING, nil, nil, nil, "Leg instrument product")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_ratio_quantity = ProtoField.new("Leg Ratio Quantity", "smallx.smallfutures.orderbookfeed.sbe.v2.2.legratioquantity", ftypes.DOUBLE, nil, nil, nil, "Leg quantity in a single quantity of the multi-leg instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_side = ProtoField.new("Leg Side", "smallx.smallfutures.orderbookfeed.sbe.v2.2.legside", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_symbol = ProtoField.new("Leg Symbol", "smallx.smallfutures.orderbookfeed.sbe.v2.2.legsymbol", ftypes.STRING, nil, nil, nil, "Leg instrument symbol")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.legs_group = ProtoField.new("Legs Group", "smallx.smallfutures.orderbookfeed.sbe.v2.2.legsgroup", ftypes.STRING, nil, nil, nil, "NoLegs")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.legs_groups = ProtoField.new("Legs Groups", "smallx.smallfutures.orderbookfeed.sbe.v2.2.legsgroups", ftypes.STRING, nil, nil, nil, "Legs repeating group")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.low_price = ProtoField.new("Low Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price for the summary date. In the Index Snapshot Message, the lowest index value for the day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.maturity_date = ProtoField.new("Maturity Date", "smallx.smallfutures.orderbookfeed.sbe.v2.2.maturitydate", ftypes.UINT16, nil, nil, nil, "Instrument maturity date. For multi-leg instruments is usually defined as the nearest maturity date from all legs")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.message_count = ProtoField.new("Message Count", "smallx.smallfutures.orderbookfeed.sbe.v2.2.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages in the packet")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.message_sequence = ProtoField.new("Message Sequence", "smallx.smallfutures.orderbookfeed.sbe.v2.2.messagesequence", ftypes.UINT32, nil, nil, nil, "Sequence of the first message in this packet")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.num_in_group = ProtoField.new("Num In Group", "smallx.smallfutures.orderbookfeed.sbe.v2.2.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.open_interest = ProtoField.new("Open Interest", "smallx.smallfutures.orderbookfeed.sbe.v2.2.openinterest", ftypes.DOUBLE, nil, nil, nil, "Contract open interest. Total number of long (and equally short) contract positions. Published for single instruments only")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.open_price = ProtoField.new("Open Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.openprice", ftypes.DOUBLE, nil, nil, nil, "The session opening price; can be indicative. In the Index Snapshot Message, the first index value calculated for a day")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.open_price_type = ProtoField.new("Open Price Type", "smallx.smallfutures.orderbookfeed.sbe.v2.2.openpricetype", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_attributes = ProtoField.new("Order Attributes", "smallx.smallfutures.orderbookfeed.sbe.v2.2.orderattributes", ftypes.STRING, nil, nil, nil, "Bit set of order attribute flags")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_id = ProtoField.new("Order Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.orderid", ftypes.INT64, nil, nil, nil, "Unique numeric order identifier. Order id here is the same as reported in FIX protocol")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_priority = ProtoField.new("Order Priority", "smallx.smallfutures.orderbookfeed.sbe.v2.2.orderpriority", ftypes.INT64, nil, nil, nil, "Order priority assigned to all orders in a book. This field can be used to compare order priority in a queue across all orders on the same price level: an order with lower field value has higher priority. Implied orders have maximum value of order priority (0x7fffffffffffffff) so that they always have less priority than any direct order")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_priority_optional = ProtoField.new("Order Priority Optional", "smallx.smallfutures.orderbookfeed.sbe.v2.2.orderpriorityoptional", ftypes.INT64, nil, nil, nil, "Order priority assigned to all orders in a book. This field can be used to compare order priority in a queue across all orders on the same price level: an order with lower field value has higher priority. Implied orders have maximum value of order priority (0x7fffffffffffffff) so that they always have less priority than any direct order")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_update_action = ProtoField.new("Order Update Action", "smallx.smallfutures.orderbookfeed.sbe.v2.2.orderupdateaction", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.packet_flags = ProtoField.new("Packet Flags", "smallx.smallfutures.orderbookfeed.sbe.v2.2.packetflags", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price = ProtoField.new("Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.price", ftypes.DOUBLE, nil, nil, nil, "Trade price, or the order price in the Order Book Snapshot Message")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price_increment = ProtoField.new("Price Increment", "smallx.smallfutures.orderbookfeed.sbe.v2.2.priceincrement", ftypes.DOUBLE, nil, nil, nil, "Instrument price increment. Positive number; price increment of 0.01 is represented as 100000 field value. All prices for the instrument order and trade messages are a multiple of the price increment")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price_multiplier = ProtoField.new("Price Multiplier", "smallx.smallfutures.orderbookfeed.sbe.v2.2.pricemultiplier", ftypes.DOUBLE, nil, nil, nil, "Ratio between contract price and its value expressed in instrument's currency amount")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price_optional = ProtoField.new("Price Optional", "smallx.smallfutures.orderbookfeed.sbe.v2.2.priceoptional", ftypes.DOUBLE, nil, nil, nil, "Order price. For modified order represents a price after modification")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.product = ProtoField.new("Product", "smallx.smallfutures.orderbookfeed.sbe.v2.2.product", ftypes.STRING, nil, nil, nil, "Instrument product")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.put_or_call = ProtoField.new("Put Or Call", "smallx.smallfutures.orderbookfeed.sbe.v2.2.putorcall", ftypes.STRING, nil, nil, nil, "Option put/call flag")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_10_to_16 = ProtoField.new("Reserved 10 To 16", "smallx.smallfutures.orderbookfeed.sbe.v2.2.reserved10to16", ftypes.UINT16, nil, base.DEC, 0xFE00, "7 reserved bits")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_2_to_16 = ProtoField.new("Reserved 2 To 16", "smallx.smallfutures.orderbookfeed.sbe.v2.2.reserved2to16", ftypes.UINT16, nil, base.DEC, 0xFFFE, "15 reserved bits")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_3_to_16 = ProtoField.new("Reserved 3 To 16", "smallx.smallfutures.orderbookfeed.sbe.v2.2.reserved3to16", ftypes.UINT16, nil, base.DEC, 0xFFFC, "14 reserved bits")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_5 = ProtoField.new("Reserved 5", "smallx.smallfutures.orderbookfeed.sbe.v2.2.reserved5", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved5")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_8_to_16 = ProtoField.new("Reserved 8 To 16", "smallx.smallfutures.orderbookfeed.sbe.v2.2.reserved8to16", ftypes.UINT16, nil, base.DEC, 0xFF80, "9 reserved bits")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.retransmission = ProtoField.new("Retransmission", "smallx.smallfutures.orderbookfeed.sbe.v2.2.retransmission", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when the packet is resent by the retransmission service")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.schema_id = ProtoField.new("Schema Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.sell_order_id = ProtoField.new("Sell Order Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.sellorderid", ftypes.INT64, nil, nil, nil, "Id of the 'sell' order. Order id here is the same as reported in FIX protocol")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.session_date = ProtoField.new("Session Date", "smallx.smallfutures.orderbookfeed.sbe.v2.2.sessiondate", ftypes.UINT16, nil, nil, nil, "Index session date")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.settlement_price = ProtoField.new("Settlement Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.settlementprice", ftypes.DOUBLE, nil, nil, nil, "Settlement price for the session day. Published for single instruments only")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.settlement_price_type = ProtoField.new("Settlement Price Type", "smallx.smallfutures.orderbookfeed.sbe.v2.2.settlementpricetype", ftypes.STRING)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.shares_per_contract = ProtoField.new("Shares Per Contract", "smallx.smallfutures.orderbookfeed.sbe.v2.2.sharespercontract", ftypes.DOUBLE, nil, nil, nil, "Option number of shares per contract")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.side = ProtoField.new("Side", "smallx.smallfutures.orderbookfeed.sbe.v2.2.side", ftypes.STRING, nil, nil, nil, "Order side")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.size = ProtoField.new("Size", "smallx.smallfutures.orderbookfeed.sbe.v2.2.size", ftypes.DOUBLE, nil, nil, nil, "Trade quantity, or the order quantity in order book messages")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_begin = ProtoField.new("Snapshot Begin", "smallx.smallfutures.orderbookfeed.sbe.v2.2.snapshotbegin", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Marks the first message of a single snapshot replay in a line")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_end = ProtoField.new("Snapshot End", "smallx.smallfutures.orderbookfeed.sbe.v2.2.snapshotend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Marks the last message of a single snapshot replay in a line")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_instruments_count = ProtoField.new("Snapshot Instruments Count", "smallx.smallfutures.orderbookfeed.sbe.v2.2.snapshotinstrumentscount", ftypes.INT32, nil, nil, nil, "Total number of instruments in the Snapshot line publishing cycle. The number may increase within a single publishing cycle in case any instruments are created")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_message_instructions = ProtoField.new("Snapshot Message Instructions", "smallx.smallfutures.orderbookfeed.sbe.v2.2.snapshotmessageinstructions", ftypes.STRING, nil, nil, nil, "Bit set of snapshot line message flags")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_orders_group = ProtoField.new("Snapshot Orders Group", "smallx.smallfutures.orderbookfeed.sbe.v2.2.snapshotordersgroup", ftypes.STRING, nil, nil, nil, "NoOrders")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_orders_groups = ProtoField.new("Snapshot Orders Groups", "smallx.smallfutures.orderbookfeed.sbe.v2.2.snapshotordersgroups", ftypes.STRING, nil, nil, nil, "Orders repeating group")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.source = ProtoField.new("Source", "smallx.smallfutures.orderbookfeed.sbe.v2.2.source", ftypes.UINT8, nil, nil, nil, "Packet source line type")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.spread_symbol = ProtoField.new("Spread Symbol", "smallx.smallfutures.orderbookfeed.sbe.v2.2.spreadsymbol", ftypes.STRING, nil, nil, nil, "Multi-leg instrument symbol")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.strategy_type = ProtoField.new("Strategy Type", "smallx.smallfutures.orderbookfeed.sbe.v2.2.strategytype", ftypes.UINT8, nil, nil, nil, "Type of multi-leg strategy")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.strike_price = ProtoField.new("Strike Price", "smallx.smallfutures.orderbookfeed.sbe.v2.2.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Option strike price")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.symbol = ProtoField.new("Symbol", "smallx.smallfutures.orderbookfeed.sbe.v2.2.symbol", ftypes.STRING, nil, nil, nil, "Instrument symbol")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.synthetic = ProtoField.new("Synthetic", "smallx.smallfutures.orderbookfeed.sbe.v2.2.synthetic", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Spread leg fill with calculated synthetic price")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.template_id = ProtoField.new("Template Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.time_utc = ProtoField.new("Time", "smallx.smallfutures.orderbookfeed.sbe.v2.2.time.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Trade timestamp, or the order timestamp in the Order Book Snapshot Message")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.time = ProtoField.new("Time", "smallx.smallfutures.orderbookfeed.sbe.v2.2.time", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Trade timestamp, or the order timestamp in the Order Book Snapshot Message")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.total_volume = ProtoField.new("Total Volume", "smallx.smallfutures.orderbookfeed.sbe.v2.2.totalvolume", ftypes.DOUBLE, nil, nil, nil, "Total day traded volume for the instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.total_volume_optional = ProtoField.new("Total Volume Optional", "smallx.smallfutures.orderbookfeed.sbe.v2.2.totalvolumeoptional", ftypes.DOUBLE, nil, nil, nil, "Total traded volume for the instrument session")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_group = ProtoField.new("Trade Bust Group", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradebustgroup", ftypes.STRING, nil, nil, nil, "NoTrades")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_groups = ProtoField.new("Trade Bust Groups", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradebustgroups", ftypes.STRING, nil, nil, nil, "Busted trades repeating group")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_conditions = ProtoField.new("Trade Conditions", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradeconditions", ftypes.STRING, nil, nil, nil, "Bit set of trade condition flags")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_group = ProtoField.new("Trade Correct Group", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradecorrectgroup", ftypes.STRING, nil, nil, nil, "NoTrades")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_groups = ProtoField.new("Trade Correct Groups", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradecorrectgroups", ftypes.STRING, nil, nil, nil, "Trades update repeating group")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_id = ProtoField.new("Trade Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradeid", ftypes.INT64, nil, nil, nil, "Unique numeric trade identifier")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_id_optional = ProtoField.new("Trade Id Optional", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradeidoptional", ftypes.INT64, nil, nil, nil, "Id of the trade if this order update is caused by a trade")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_update_action = ProtoField.new("Trade Update Action", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradeupdateaction", ftypes.STRING, nil, nil, nil, "Trade update type")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trading_session_date = ProtoField.new("Trading Session Date", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradingsessiondate", ftypes.UINT16, nil, nil, nil, "Trading session business date")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transact_time_utc = ProtoField.new("Transact Time", "smallx.smallfutures.orderbookfeed.sbe.v2.2.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Message event timestamp; in snapshot messages, the last instrument incremental message event timestamp; in the Index Snapshot Message, the index value calculation time")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transact_time = ProtoField.new("Transact Time", "smallx.smallfutures.orderbookfeed.sbe.v2.2.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Message event timestamp; in snapshot messages, the last instrument incremental message event timestamp; in the Index Snapshot Message, the index value calculation time")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transaction_begin = ProtoField.new("Transaction Begin", "smallx.smallfutures.orderbookfeed.sbe.v2.2.transactionbegin", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Set in the first message resulting a single business event processing")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transaction_end = ProtoField.new("Transaction End", "smallx.smallfutures.orderbookfeed.sbe.v2.2.transactionend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Set in the last message resulting a single business event processing")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.underlying_instrument_id = ProtoField.new("Underlying Instrument Id", "smallx.smallfutures.orderbookfeed.sbe.v2.2.underlyinginstrumentid", ftypes.INT32, nil, nil, nil, "Option underlying ID. The ID is used to reference instrument definition message of the underlying transmitted in the snapshot line for getting underlying details from it")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "smallx.smallfutures.orderbookfeed.sbe.v2.2.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Option underlying symbol")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.unused_bit_7 = ProtoField.new("Unused Bit 7", "smallx.smallfutures.orderbookfeed.sbe.v2.2.unusedbit7", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "1 unused bit")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.unused_bits_1_to_2 = ProtoField.new("Unused Bits 1 To 2", "smallx.smallfutures.orderbookfeed.sbe.v2.2.unusedbits1to2", ftypes.UINT16, nil, base.DEC, 0x0003, "2 unused bits")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.value = ProtoField.new("Value", "smallx.smallfutures.orderbookfeed.sbe.v2.2.value", ftypes.DOUBLE, nil, nil, nil, "Last index value")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.version = ProtoField.new("Version", "smallx.smallfutures.orderbookfeed.sbe.v2.2.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- SmallX SmallFutures OrderBookFeed Sbe 2.2 Framing
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.message_header = ProtoField.new("Message Header", "smallx.smallfutures.orderbookfeed.sbe.v2.2.messageheader", ftypes.STRING, nil, nil, nil, "SmallX Sbe message header")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.packet = ProtoField.new("Packet", "smallx.smallfutures.orderbookfeed.sbe.v2.2.packet", ftypes.STRING, nil, nil, nil, "Order Book Feed Packet")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.packet_header = ProtoField.new("Packet Header", "smallx.smallfutures.orderbookfeed.sbe.v2.2.packetheader", ftypes.STRING, nil, nil, nil, "Order Book Feed PacketHeader Header")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.sbe_frame = ProtoField.new("Sbe Frame", "smallx.smallfutures.orderbookfeed.sbe.v2.2.sbeframe", ftypes.STRING)

-- SmallX SmallFutures OrderBookFeed 2.2 Application Messages
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.index_value_snapshot_message = ProtoField.new("Index Value Snapshot Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.indexvaluesnapshotmessage", ftypes.STRING, nil, nil, nil, "Contains the last calculated index value and the most recent Open-High-Low-Close values")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_trading_status_incremental_message = ProtoField.new("Instrument Trading Status Incremental Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.instrumenttradingstatusincrementalmessage", ftypes.STRING, nil, nil, nil, "Sent on updated instrument trading session status individually for every instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.market_summary_incremental_message = ProtoField.new("Market Summary Incremental Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.marketsummaryincrementalmessage", ftypes.STRING, nil, nil, nil, "Reflects trading session updated summary information of an instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.market_summary_snapshot_message = ProtoField.new("Market Summary Snapshot Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.marketsummarysnapshotmessage", ftypes.STRING, nil, nil, nil, "MarketSummarySnapshotMessage")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.multileg_definition_incremental_v_2_message = ProtoField.new("Multileg Definition Incremental V 2 Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.multilegdefinitionincrementalv2message", ftypes.STRING, nil, nil, nil, "Sent on added/updated/deleted multi-leg instrument on the market. Multi-leg instruments with up to 4 legs and ratio from 1 to 5 are supported")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.multileg_definition_snapshot_v_2_message = ProtoField.new("Multileg Definition Snapshot V 2 Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.multilegdefinitionsnapshotv2message", ftypes.STRING, nil, nil, nil, "Multi-leg instrument definition for futures or option strategies")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_book_incremental_message = ProtoField.new("Order Book Incremental Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.orderbookincrementalmessage", ftypes.STRING, nil, nil, nil, "Reflects updated orders in an instrument central limit order book")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_book_snapshot_message = ProtoField.new("Order Book Snapshot Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.orderbooksnapshotmessage", ftypes.STRING, nil, nil, nil, "Reflects a snapshot of instrument order book")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.single_instrument_definition_incremental_v_2_message = ProtoField.new("Single Instrument Definition Incremental V 2 Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.singleinstrumentdefinitionincrementalv2message", ftypes.STRING, nil, nil, nil, "Sent on added/updated/deleted futures or option instrument on the market")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.single_instrument_definition_snapshot_v_2_message = ProtoField.new("Single Instrument Definition Snapshot V 2 Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.singleinstrumentdefinitionsnapshotv2message", ftypes.STRING, nil, nil, nil, "Single futures or option instrument definition")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_message = ProtoField.new("Trade Bust Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradebustmessage", ftypes.STRING, nil, nil, nil, "Represents information about one or more busted trades for an instrument")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_message = ProtoField.new("Trade Correct Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradecorrectmessage", ftypes.STRING, nil, nil, nil, "Represents trade correct message for an instrument. In the repeating group there are always 2 trade update records: data for a busted/deleted trade and data for a new correcting trade")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trades_incremental_message = ProtoField.new("Trades Incremental Message", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradesincrementalmessage", ftypes.STRING, nil, nil, nil, "Represents a set of trades for a single instrument resulting from a business event processing")

-- SmallX SmallFutures OrderBookFeed Sbe 2.2 Generated Fields
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_orders_group_index = ProtoField.new("Incremental Orders Group Index", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incrementalordersgroupindex", ftypes.UINT16)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_trade_group_index = ProtoField.new("Incremental Trade Group Index", "smallx.smallfutures.orderbookfeed.sbe.v2.2.incrementaltradegroupindex", ftypes.UINT16)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.legs_group_index = ProtoField.new("Legs Group Index", "smallx.smallfutures.orderbookfeed.sbe.v2.2.legsgroupindex", ftypes.UINT16)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.sbe_frame_index = ProtoField.new("Sbe Frame Index", "smallx.smallfutures.orderbookfeed.sbe.v2.2.sbeframeindex", ftypes.UINT16)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_orders_group_index = ProtoField.new("Snapshot Orders Group Index", "smallx.smallfutures.orderbookfeed.sbe.v2.2.snapshotordersgroupindex", ftypes.UINT16)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_group_index = ProtoField.new("Trade Bust Group Index", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradebustgroupindex", ftypes.UINT16)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_group_index = ProtoField.new("Trade Correct Group Index", "smallx.smallfutures.orderbookfeed.sbe.v2.2.tradecorrectgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.experts.undecoded = ProtoExpert.new("smallx.smallfutures.orderbookfeed.sbe.v2.2.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.experts.trailing_bytes = ProtoExpert.new("smallx.smallfutures.orderbookfeed.sbe.v2.2.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- SmallX SmallFutures OrderBookFeed Sbe 2.2 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
smallx_smallfutures_orderbookfeed_sbe_v2_2.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- SmallX SmallFutures OrderBookFeed Sbe 2.2 Element Dissection Options
show.structs = true
show.repeating_groups = true
show.headers = true
show.application_messages = true
show.indexes = true

-- Register SmallX SmallFutures OrderBookFeed Sbe 2.2 Show Options
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_application_messages then
    show.application_messages = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_application_messages
  end
  if show.headers ~= omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_headers then
    show.headers = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_headers
  end
  if show.repeating_groups ~= omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_repeating_groups then
    show.repeating_groups = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_repeating_groups
  end
  if show.structs ~= omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_structs then
    show.structs = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_structs
  end
  if show.indexes ~= omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_indexes then
    show.indexes = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.show_indexes
  end
  if smallx_smallfutures_orderbookfeed_sbe_v2_2.timestamp_format ~= omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.timestamp_format then
    smallx_smallfutures_orderbookfeed_sbe_v2_2.timestamp_format = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.prefs.timestamp_format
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
-- SmallX SmallFutures OrderBookFeed Sbe 2.2 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggressor Side: Trade aggressor side

smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side = {}

-- Size: Aggressor Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.size = 1

-- Display: Aggressor Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Aggressor Side: No Value"
  end

  if value == "N" then
    return "Aggressor Side: No Aggressor (N)"
  end
  if value == "B" then
    return "Aggressor Side: Buy (B)"
  end
  if value == "S" then
    return "Aggressor Side: Sell (S)"
  end

  return "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length = {}

-- Size: Block Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.size = 2

-- Parse: Block Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.parse = TvbRange.le_uint

-- Display: Block Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Order Id: Id of the 'buy' order. Order id here is the same as reported in FIX protocol

smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id = {}

-- Size: Buy Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.size = 8

-- Parse: Buy Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.parse = TvbRange.le_int64

-- Display: Buy Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Buy Order Id: No Value"
  end

  return "Buy Order Id: "..value
end

-- Dissect: Buy Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.buy_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi Code: ISO 10962 instrument 6-character classification code

smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code = {}

-- Size: Cfi Code
smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.size = 6

-- Display: Cfi Code
smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Code: No Value"
  end

  return "Cfi Code: "..value
end

-- Dissect: Cfi Code
smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.cfi_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Identifier of Market Data Channel distributing data for a group of instruments

smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id = {}

-- Size: Channel Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.size = 1

-- Parse: Channel Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.parse = TvbRange.uint

-- Display: Channel Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Close Price: Closing price for the summary date. In the Index Snapshot Message, the last index
-- value for the day

smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price = {}

-- Size: Close Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.size = 8

-- Parse: Close Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.parse = TvbRange.le_int64

-- Display: Close Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Close Price: No Value"
  end

  return "Close Price: "..value
end

-- Translate: Close Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Close Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: ISO 4217 instrument currency code. For instance "USD"

smallx_smallfutures_orderbookfeed_sbe_v2_2.currency = {}

-- Size: Currency
smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.size = 3

-- Display: Currency
smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery: Delivery style

smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery = {}

-- Size: Delivery
smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.size = 1

-- Display: Delivery
smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Delivery: No Value"
  end

  if value == "C" then
    return "Delivery: Cash (C)"
  end
  if value == "P" then
    return "Delivery: Physical (P)"
  end

  return "Delivery: Unknown("..value..")"
end

-- Dissect: Delivery
smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.delivery, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Description: Instrument text description

smallx_smallfutures_orderbookfeed_sbe_v2_2.description = {}

-- Size: Description
smallx_smallfutures_orderbookfeed_sbe_v2_2.description.size = 120

-- Display: Description
smallx_smallfutures_orderbookfeed_sbe_v2_2.description.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Description: No Value"
  end

  return "Description: "..value
end

-- Dissect: Description
smallx_smallfutures_orderbookfeed_sbe_v2_2.description.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.description.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Style: Option exercise style

smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style = {}

-- Size: Exercise Style
smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.size = 1

-- Display: Exercise Style
smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exercise Style: No Value"
  end

  if value == "E" then
    return "Exercise Style: European (E)"
  end
  if value == "A" then
    return "Exercise Style: American (A)"
  end
  if value == "N" then
    return "Exercise Style: Not Option (N)"
  end

  return "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Day of instrument final expiration settlement price calculation. For multi-leg
-- instruments is usually defined as the nearest expiration date from all legs

smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date = {}

-- Size: Expiration Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.size = 2

-- Parse: Expiration Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.parse = TvbRange.le_uint

-- Display: Expiration Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.display = function(value)
  return string.format("Expiration Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Expiration Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Style

smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style = {}

-- Size: Expiration Style
smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.size = 1

-- Display: Expiration Style
smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Expiration Style: No Value"
  end

  if value == "S" then
    return "Expiration Style: Standard (S)"
  end
  if value == "D" then
    return "Expiration Style: Daily (D)"
  end
  if value == "W" then
    return "Expiration Style: Weekly (W)"
  end
  if value == "Q" then
    return "Expiration Style: Quaterly (Q)"
  end

  return "Expiration Style: Unknown("..value..")"
end

-- Dissect: Expiration Style
smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.expiration_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Trading Session Date: Instrument first trading business day

smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date = {}

-- Size: First Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.size = 2

-- Parse: First Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.parse = TvbRange.le_uint

-- Display: First Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.display = function(value)
  return string.format("First Trading Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.first_trading_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Frame Length: Total message size in bytes including this header length

smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length = {}

-- Size: Frame Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.size = 2

-- Parse: Frame Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.parse = TvbRange.le_uint

-- Display: Frame Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.display = function(value)
  return "Frame Length: "..value
end

-- Dissect: Frame Length
smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.frame_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: Highest traded price for the session. In the Index Snapshot Message, the highest
-- index value for the day

smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price = {}

-- Size: High Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.size = 8

-- Parse: High Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.parse = TvbRange.le_int64

-- Display: High Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "High Price: No Value"
  end

  return "High Price: "..value
end

-- Translate: High Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: High Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Incarnation: Incarnation of the Market Data Channel

smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation = {}

-- Size: Incarnation
smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.size = 2

-- Parse: Incarnation
smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.parse = TvbRange.le_uint

-- Display: Incarnation
smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.display = function(value)
  return "Incarnation: "..value
end

-- Dissect: Incarnation
smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incarnation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Count: Total number of indices in the line publishing cycle

smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count = {}

-- Size: Index Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.size = 4

-- Parse: Index Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.parse = TvbRange.le_int

-- Display: Index Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.display = function(value)
  return "Index Count: "..value
end

-- Dissect: Index Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.index_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Symbol

smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol = {}

-- Size: Index Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol.size = 20

-- Display: Index Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Index Symbol: No Value"
  end

  return "Index Symbol: "..value
end

-- Dissect: Index Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.index_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Unique numeric identifier of the instrument, or of the index in the Index Snapshot
-- Message

smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id = {}

-- Size: Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size = 4

-- Parse: Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.parse = TvbRange.le_int

-- Display: Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Message No: Number of incremental message for the instrument. Starts with 1 on
-- instrument creation and monotonically increases with each message sent for the instrument. In
-- snapshot messages, the number of the instrument incremental message the snapshot reflects the
-- instrument data for

smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no = {}

-- Size: Instrument Message No
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size = 8

-- Parse: Instrument Message No
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.parse = TvbRange.le_int64

-- Display: Instrument Message No
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.display = function(value)
  return "Instrument Message No: "..value
end

-- Dissect: Instrument Message No
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_message_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Trading Status: Trading session status of the instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status = {}

-- Size: Instrument Trading Status
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size = 1

-- Display: Instrument Trading Status
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Trading Status: No Value"
  end

  if value == "C" then
    return "Instrument Trading Status: Closed (C)"
  end
  if value == "P" then
    return "Instrument Trading Status: Pre Open (P)"
  end
  if value == "N" then
    return "Instrument Trading Status: Pre Open Nc (N)"
  end
  if value == "O" then
    return "Instrument Trading Status: Open (O)"
  end
  if value == "U" then
    return "Instrument Trading Status: Paused (U)"
  end
  if value == "H" then
    return "Instrument Trading Status: Halted (H)"
  end

  return "Instrument Trading Status: Unknown("..value..")"
end

-- Dissect: Instrument Trading Status
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type

smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type = {}

-- Size: Instrument Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.size = 1

-- Display: Instrument Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Type: No Value"
  end

  if value == "F" then
    return "Instrument Type: Futures (F)"
  end
  if value == "O" then
    return "Instrument Type: Option (O)"
  end
  if value == "M" then
    return "Instrument Type: Mleg (M)"
  end

  return "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Update Action: Type of instrument update action

smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action = {}

-- Size: Instrument Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.size = 1

-- Display: Instrument Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Update Action: No Value"
  end

  if value == "A" then
    return "Instrument Update Action: Add (A)"
  end
  if value == "D" then
    return "Instrument Update Action: Delete (D)"
  end
  if value == "M" then
    return "Instrument Update Action: Modify (M)"
  end

  return "Instrument Update Action: Unknown("..value..")"
end

-- Dissect: Instrument Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Incremental Message Seq: Last incremental message sequence in this incarnation related to
-- this instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq = {}

-- Size: Last Incremental Message Seq
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.size = 8

-- Parse: Last Incremental Message Seq
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.parse = TvbRange.le_int64

-- Display: Last Incremental Message Seq
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.display = function(value)
  return "Last Incremental Message Seq: "..value
end

-- Dissect: Last Incremental Message Seq
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_incremental_message_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Price: Last traded price for the instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price = {}

-- Size: Last Trade Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.size = 8

-- Parse: Last Trade Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.parse = TvbRange.le_int64

-- Display: Last Trade Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Trade Price: No Value"
  end

  return "Last Trade Price: "..value
end

-- Translate: Last Trade Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Last Trade Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Size: Size of the last trade

smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size = {}

-- Size: Last Trade Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.size = 8

-- Parse: Last Trade Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.parse = TvbRange.le_int64

-- Display: Last Trade Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Trade Size: No Value"
  end

  return "Last Trade Size: "..value
end

-- Translate: Last Trade Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()
end

-- Dissect: Last Trade Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Time: Timestamp of the session last trade

smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time = {}

-- Size: Last Trade Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time.size = 8

-- Parse: Last Trade Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time.parse = TvbRange.le_int64

-- Dissect: Last Trade Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time
  if smallx_smallfutures_orderbookfeed_sbe_v2_2.timestamp_format == 3 then field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time_utc end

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
-- Last Trade Time Optional: Timestamp of the last trade for the day

smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional = {}

-- Size: Last Trade Time Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.size = 8

-- Parse: Last Trade Time Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.parse = TvbRange.le_int64

-- Dissect: Last Trade Time Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time_optional
  if smallx_smallfutures_orderbookfeed_sbe_v2_2.timestamp_format == 3 then field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trade_time_optional_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Last Trade Time Optional: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Last Trading Session Date: Instrument last trading business day

smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date = {}

-- Size: Last Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.size = 2

-- Parse: Last Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.parse = TvbRange.le_uint

-- Display: Last Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.display = function(value)
  return string.format("Last Trading Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.last_trading_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Instrument Id: Unique numeric ID of the leg instrument. The ID is used to reference
-- instrument definition message of the leg transmitted in the snapshot line for getting details and
-- all information data fields from it

smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id = {}

-- Size: Leg Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.size = 4

-- Parse: Leg Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.parse = TvbRange.le_int

-- Display: Leg Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.display = function(value)
  return "Leg Instrument Id: "..value
end

-- Dissect: Leg Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Product: Leg instrument product

smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product = {}

-- Size: Leg Product
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product.size = 8

-- Display: Leg Product
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Product: No Value"
  end

  return "Leg Product: "..value
end

-- Dissect: Leg Product
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Quantity: Leg quantity in a single quantity of the multi-leg instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity = {}

-- Size: Leg Ratio Quantity
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.size = 8

-- Parse: Leg Ratio Quantity
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.parse = TvbRange.le_int64

-- Display: Leg Ratio Quantity
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.display = function(value)
  return "Leg Ratio Quantity: "..value
end

-- Translate: Leg Ratio Quantity
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.translate = function(raw)
  return raw:tonumber()
end

-- Dissect: Leg Ratio Quantity
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_ratio_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side

smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side = {}

-- Size: Leg Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side.size = 1

-- Display: Leg Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Side: No Value"
  end

  if value == "B" then
    return "Leg Side: Buy (B)"
  end
  if value == "S" then
    return "Leg Side: Sell (S)"
  end

  return "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol: Leg instrument symbol

smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol = {}

-- Size: Leg Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol.size = 25

-- Display: Leg Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Symbol: No Value"
  end

  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: Lowest trade price for the summary date. In the Index Snapshot Message, the lowest
-- index value for the day

smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price = {}

-- Size: Low Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.size = 8

-- Parse: Low Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.parse = TvbRange.le_int64

-- Display: Low Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Low Price: No Value"
  end

  return "Low Price: "..value
end

-- Translate: Low Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Low Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date: Instrument maturity date. For multi-leg instruments is usually defined as the
-- nearest maturity date from all legs

smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date = {}

-- Size: Maturity Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.size = 2

-- Parse: Maturity Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.display = function(value)
  return string.format("Maturity Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Maturity Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in the packet

smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count = {}

-- Size: Message Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.size = 1

-- Parse: Message Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.parse = TvbRange.uint

-- Display: Message Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Sequence: Sequence of the first message in this packet

smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence = {}

-- Size: Message Sequence
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.size = 4

-- Parse: Message Sequence
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.parse = TvbRange.le_uint

-- Display: Message Sequence
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Message Sequence: No Value"
  end

  return "Message Sequence: "..value
end

-- Dissect: Message Sequence
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.message_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group = {}

-- Size: Num In Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.size = 1

-- Parse: Num In Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest: Contract open interest. Total number of long (and equally short) contract
-- positions. Published for single instruments only

smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest = {}

-- Size: Open Interest
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.size = 8

-- Parse: Open Interest
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.parse = TvbRange.le_int64

-- Display: Open Interest
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Open Interest: No Value"
  end

  return "Open Interest: "..value
end

-- Translate: Open Interest
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()
end

-- Dissect: Open Interest
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: The session opening price; can be indicative. In the Index Snapshot Message, the
-- first index value calculated for a day

smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price = {}

-- Size: Open Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.size = 8

-- Parse: Open Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.parse = TvbRange.le_int64

-- Display: Open Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Open Price: No Value"
  end

  return "Open Price: "..value
end

-- Translate: Open Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Open Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price Type

smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type = {}

-- Size: Open Price Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.size = 1

-- Display: Open Price Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Open Price Type: No Value"
  end

  if value == "I" then
    return "Open Price Type: Indicative (I)"
  end
  if value == "T" then
    return "Open Price Type: Traded (T)"
  end
  if value == "N" then
    return "Open Price Type: No Price (N)"
  end

  return "Open Price Type: Unknown("..value..")"
end

-- Dissect: Open Price Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.open_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Unique numeric order identifier. Order id here is the same as reported in FIX protocol

smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id = {}

-- Size: Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.size = 8

-- Parse: Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.parse = TvbRange.le_int64

-- Display: Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Priority: Order priority assigned to all orders in a book. This field can be used to
-- compare order priority in a queue across all orders on the same price level: an order with lower
-- field value has higher priority. Implied orders have maximum value of order priority
-- (0x7fffffffffffffff) so that they always have less priority than any direct order

smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority = {}

-- Size: Order Priority
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.size = 8

-- Parse: Order Priority
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.parse = TvbRange.le_int64

-- Display: Order Priority
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.display = function(value)
  return "Order Priority: "..value
end

-- Dissect: Order Priority
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_priority, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Priority Optional: Order priority assigned to all orders in a book. This field can be used
-- to compare order priority in a queue across all orders on the same price level: an order with
-- lower field value has higher priority. Implied orders have maximum value of order priority
-- (0x7fffffffffffffff) so that they always have less priority than any direct order

smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional = {}

-- Size: Order Priority Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.size = 8

-- Parse: Order Priority Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.parse = TvbRange.le_int64

-- Display: Order Priority Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Priority Optional: No Value"
  end

  return "Order Priority Optional: "..value
end

-- Dissect: Order Priority Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_priority_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Update Action

smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action = {}

-- Size: Order Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action.size = 1

-- Display: Order Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Update Action: No Value"
  end

  if value == "N" then
    return "Order Update Action: New (N)"
  end
  if value == "U" then
    return "Order Update Action: Update (U)"
  end
  if value == "D" then
    return "Order Update Action: Delete (D)"
  end

  return "Order Update Action: Unknown("..value..")"
end

-- Dissect: Order Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Trade price, or the order price in the Order Book Snapshot Message

smallx_smallfutures_orderbookfeed_sbe_v2_2.price = {}

-- Size: Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.price.size = 8

-- Parse: Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.price.parse = TvbRange.le_int64

-- Display: Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.price.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Increment: Instrument price increment. Positive number; price increment of 0.01 is
-- represented as 100000 field value. All prices for the instrument order and trade messages are a
-- multiple of the price increment

smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment = {}

-- Size: Price Increment
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.size = 8

-- Parse: Price Increment
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.parse = TvbRange.le_int64

-- Display: Price Increment
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.display = function(value)
  return "Price Increment: "..value
end

-- Translate: Price Increment
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Price Increment
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Multiplier: Ratio between contract price and its value expressed in instrument's currency
-- amount

smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier = {}

-- Size: Price Multiplier
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.size = 8

-- Parse: Price Multiplier
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.parse = TvbRange.le_int64

-- Display: Price Multiplier
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.display = function(value)
  return "Price Multiplier: "..value
end

-- Translate: Price Multiplier
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.translate = function(raw)
  return raw:tonumber()/10000000
end

-- Dissect: Price Multiplier
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Optional: Order price. For modified order represents a price after modification

smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional = {}

-- Size: Price Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.size = 8

-- Parse: Price Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.parse = TvbRange.le_int64

-- Display: Price Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price Optional: No Value"
  end

  return "Price Optional: "..value
end

-- Translate: Price Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Price Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.price_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product: Instrument product

smallx_smallfutures_orderbookfeed_sbe_v2_2.product = {}

-- Size: Product
smallx_smallfutures_orderbookfeed_sbe_v2_2.product.size = 8

-- Display: Product
smallx_smallfutures_orderbookfeed_sbe_v2_2.product.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Product: No Value"
  end

  return "Product: "..value
end

-- Dissect: Product
smallx_smallfutures_orderbookfeed_sbe_v2_2.product.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.product.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: Option put/call flag

smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call = {}

-- Size: Put Or Call
smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.size = 1

-- Display: Put Or Call
smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Put Or Call: No Value"
  end

  if value == "P" then
    return "Put Or Call: Put (P)"
  end
  if value == "C" then
    return "Put Or Call: Call (C)"
  end
  if value == "N" then
    return "Put Or Call: Not Option (N)"
  end

  return "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message

smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id = {}

-- Size: Schema Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.size = 2

-- Parse: Schema Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.display = function(value)
  if value == 1 then
    return "Schema Id: Com Thesmallexchange Feed Sbe (1)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Order Id: Id of the 'sell' order. Order id here is the same as reported in FIX protocol

smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id = {}

-- Size: Sell Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.size = 8

-- Parse: Sell Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.parse = TvbRange.le_int64

-- Display: Sell Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Sell Order Id: No Value"
  end

  return "Sell Order Id: "..value
end

-- Dissect: Sell Order Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.sell_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Date: Index session date

smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date = {}

-- Size: Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.size = 2

-- Parse: Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.parse = TvbRange.le_uint

-- Display: Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.display = function(value)
  return string.format("Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price: Settlement price for the session day. Published for single instruments only

smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price = {}

-- Size: Settlement Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.size = 8

-- Parse: Settlement Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Settlement Price: No Value"
  end

  return "Settlement Price: "..value
end

-- Translate: Settlement Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Settlement Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price Type

smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type = {}

-- Size: Settlement Price Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.size = 1

-- Display: Settlement Price Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Settlement Price Type: No Value"
  end

  if value == "F" then
    return "Settlement Price Type: Final (F)"
  end
  if value == "P" then
    return "Settlement Price Type: Preliminary (P)"
  end
  if value == "N" then
    return "Settlement Price Type: No Price (N)"
  end

  return "Settlement Price Type: Unknown("..value..")"
end

-- Dissect: Settlement Price Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.settlement_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Per Contract: Option number of shares per contract

smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract = {}

-- Size: Shares Per Contract
smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.size = 8

-- Parse: Shares Per Contract
smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.parse = TvbRange.le_int64

-- Display: Shares Per Contract
smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Shares Per Contract: No Value"
  end

  return "Shares Per Contract: "..value
end

-- Translate: Shares Per Contract
smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()
end

-- Dissect: Shares Per Contract
smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.shares_per_contract, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Order side

smallx_smallfutures_orderbookfeed_sbe_v2_2.side = {}

-- Size: Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.side.size = 1

-- Display: Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "B" then
    return "Side: Buy (B)"
  end
  if value == "S" then
    return "Side: Sell (S)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
smallx_smallfutures_orderbookfeed_sbe_v2_2.side.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Trade quantity, or the order quantity in order book messages

smallx_smallfutures_orderbookfeed_sbe_v2_2.size = {}

-- Size: Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.size.size = 8

-- Parse: Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.size.parse = TvbRange.le_int64

-- Display: Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.size.display = function(value)
  return "Size: "..value
end

-- Translate: Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.size.translate = function(raw)
  return raw:tonumber()
end

-- Dissect: Size
smallx_smallfutures_orderbookfeed_sbe_v2_2.size.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Instruments Count: Total number of instruments in the Snapshot line publishing cycle.
-- The number may increase within a single publishing cycle in case any instruments are created

smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count = {}

-- Size: Snapshot Instruments Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.size = 4

-- Parse: Snapshot Instruments Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.parse = TvbRange.le_int

-- Display: Snapshot Instruments Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.display = function(value)
  return "Snapshot Instruments Count: "..value
end

-- Dissect: Snapshot Instruments Count
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_instruments_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: Packet source line type

smallx_smallfutures_orderbookfeed_sbe_v2_2.source = {}

-- Size: Source
smallx_smallfutures_orderbookfeed_sbe_v2_2.source.size = 1

-- Parse: Source
smallx_smallfutures_orderbookfeed_sbe_v2_2.source.parse = TvbRange.uint

-- Display: Source
smallx_smallfutures_orderbookfeed_sbe_v2_2.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
smallx_smallfutures_orderbookfeed_sbe_v2_2.source.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.source.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.source.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread Symbol: Multi-leg instrument symbol

smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol = {}

-- Size: Spread Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.size = 120

-- Display: Spread Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Spread Symbol: No Value"
  end

  return "Spread Symbol: "..value
end

-- Dissect: Spread Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.spread_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Type: Type of multi-leg strategy

smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type = {}

-- Size: Strategy Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.size = 1

-- Parse: Strategy Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.parse = TvbRange.uint

-- Display: Strategy Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.labels = {
  [0] = "Strategy Type: Custom (0)",
  [1] = "Strategy Type: Futures Calendar (1)",
  [2] = "Strategy Type: Futures Inter Commodity (2)",
  [3] = "Strategy Type: Covered (3)",
  [4] = "Strategy Type: Option Butterfly (4)",
  [5] = "Strategy Type: Option Vertical (5)",
  [6] = "Strategy Type: Option Strangle (6)",
  [7] = "Strategy Type: Option Straddle (7)",
  [8] = "Strategy Type: Option Diagonal (8)",
  [9] = "Strategy Type: Option Calendar (9)",
  [10] = "Strategy Type: Option Iron Condor (10)",
  [11] = "Strategy Type: Protective Put (11)",
}

smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.display = function(value)
  return smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.labels[value] or "Strategy Type: Unknown("..value..")"
end

-- Dissect: Strategy Type
smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.strategy_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Option strike price

smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price = {}

-- Size: Strike Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.size = 8

-- Parse: Strike Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Strike Price
smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Instrument symbol

smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol = {}

-- Size: Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.size = 25

-- Display: Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id = {}

-- Size: Template Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.size = 2

-- Parse: Template Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.parse = TvbRange.le_uint

-- Display: Template Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.labels = {
  [3] = "Template Id: Instrument Trading Status Incremental Message (3)",
  [4] = "Template Id: Trades Incremental Message (4)",
  [5] = "Template Id: Trade Correct Message (5)",
  [6] = "Template Id: Trade Bust Message (6)",
  [7] = "Template Id: Order Book Incremental Message (7)",
  [8] = "Template Id: Market Summary Incremental Message (8)",
  [11] = "Template Id: Order Book Snapshot Message (11)",
  [12] = "Template Id: Market Summary Snapshot Message (12)",
  [13] = "Template Id: Index Value Snapshot Message (13)",
  [14] = "Template Id: Single Instrument Definition Incremental V 2 Message (14)",
  [15] = "Template Id: Multileg Definition Incremental V 2 Message (15)",
  [16] = "Template Id: Single Instrument Definition Snapshot V 2 Message (16)",
  [17] = "Template Id: Multileg Definition Snapshot V 2 Message (17)",
}

smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.display = function(value)
  return smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Trade timestamp, or the order timestamp in the Order Book Snapshot Message

smallx_smallfutures_orderbookfeed_sbe_v2_2.time = {}

-- Size: Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.time.size = 8

-- Parse: Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.time.parse = TvbRange.le_int64

-- Dissect: Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.time.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.time.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.time
  if smallx_smallfutures_orderbookfeed_sbe_v2_2.timestamp_format == 3 then field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total day traded volume for the instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume = {}

-- Size: Total Volume
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.size = 8

-- Parse: Total Volume
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.parse = TvbRange.le_int64

-- Display: Total Volume
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Translate: Total Volume
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.translate = function(raw)
  return raw:tonumber()
end

-- Dissect: Total Volume
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume Optional: Total traded volume for the instrument session

smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional = {}

-- Size: Total Volume Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.size = 8

-- Parse: Total Volume Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.parse = TvbRange.le_int64

-- Display: Total Volume Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Total Volume Optional: No Value"
  end

  return "Total Volume Optional: "..value
end

-- Translate: Total Volume Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()
end

-- Dissect: Total Volume Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.total_volume_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique numeric trade identifier

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id = {}

-- Size: Trade Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.size = 8

-- Parse: Trade Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.parse = TvbRange.le_int64

-- Display: Trade Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id Optional: Id of the trade if this order update is caused by a trade

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional = {}

-- Size: Trade Id Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.size = 8

-- Parse: Trade Id Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.parse = TvbRange.le_int64

-- Display: Trade Id Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Trade Id Optional: No Value"
  end

  return "Trade Id Optional: "..value
end

-- Dissect: Trade Id Optional
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Update Action: Trade update type

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action = {}

-- Size: Trade Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action.size = 1

-- Display: Trade Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Update Action: No Value"
  end

  if value == "N" then
    return "Trade Update Action: New (N)"
  end
  if value == "D" then
    return "Trade Update Action: Delete (D)"
  end

  return "Trade Update Action: Unknown("..value..")"
end

-- Dissect: Trade Update Action
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Date: Trading session business date

smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date = {}

-- Size: Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size = 2

-- Parse: Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.parse = TvbRange.le_uint

-- Display: Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.display = function(value)
  return string.format("Trading Session Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trading Session Date
smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trading_session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Message event timestamp; in snapshot messages, the last instrument incremental
-- message event timestamp; in the Index Snapshot Message, the index value calculation time

smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time = {}

-- Size: Transact Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size = 8

-- Parse: Transact Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.parse = TvbRange.le_int64

-- Dissect: Transact Time
smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transact_time
  if smallx_smallfutures_orderbookfeed_sbe_v2_2.timestamp_format == 3 then field = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Instrument Id: Option underlying ID. The ID is used to reference instrument definition
-- message of the underlying transmitted in the snapshot line for getting underlying details from it

smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id = {}

-- Size: Underlying Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.size = 4

-- Parse: Underlying Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.parse = TvbRange.le_int

-- Display: Underlying Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.display = function(value)
  return "Underlying Instrument Id: "..value
end

-- Dissect: Underlying Instrument Id
smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.underlying_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Option underlying symbol

smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol = {}

-- Size: Underlying Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.size = 25

-- Display: Underlying Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.size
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

  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value: Last index value

smallx_smallfutures_orderbookfeed_sbe_v2_2.value = {}

-- Size: Value
smallx_smallfutures_orderbookfeed_sbe_v2_2.value.size = 8

-- Parse: Value
smallx_smallfutures_orderbookfeed_sbe_v2_2.value.parse = TvbRange.le_int64

-- Display: Value
smallx_smallfutures_orderbookfeed_sbe_v2_2.value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Value: No Value"
  end

  return "Value: "..value
end

-- Translate: Value
smallx_smallfutures_orderbookfeed_sbe_v2_2.value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000000
end

-- Dissect: Value
smallx_smallfutures_orderbookfeed_sbe_v2_2.value.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.value.size
  local range = buffer(offset, length)
  local raw = smallx_smallfutures_orderbookfeed_sbe_v2_2.value.parse(range)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.value.translate(raw)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

smallx_smallfutures_orderbookfeed_sbe_v2_2.version = {}

-- Size: Version
smallx_smallfutures_orderbookfeed_sbe_v2_2.version.size = 2

-- Parse: Version
smallx_smallfutures_orderbookfeed_sbe_v2_2.version.parse = TvbRange.le_uint

-- Display: Version
smallx_smallfutures_orderbookfeed_sbe_v2_2.version.display = function(value)
  if value == 6 then
    return "Version: 6"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
smallx_smallfutures_orderbookfeed_sbe_v2_2.version.dissect = function(buffer, offset, packet, parent)
  local length = smallx_smallfutures_orderbookfeed_sbe_v2_2.version.size
  local range = buffer(offset, length)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.version.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect SmallX SmallFutures OrderBookFeed Sbe 2.2
-----------------------------------------------------------------------

-- ***********************************************************************
-- Legs Group: NoLegs

smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group = {}

-- Size: Legs Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side.size

-- Display: Legs Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Legs Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.fields = function(buffer, offset, packet, parent, legs_group_index)
  local index = offset

  -- Implicit Legs Group Index
  if legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.legs_group_index, legs_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Instrument Id: InstrumentId
  index, leg_instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Symbol: InstrumentSymbolV2
  index, leg_symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Product: Product
  index, leg_product = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_product.dissect(buffer, index, packet, parent)

  -- Leg Ratio Quantity: Quantity
  index, leg_ratio_quantity = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_ratio_quantity.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = smallx_smallfutures_orderbookfeed_sbe_v2_2.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Legs Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.dissect = function(buffer, offset, packet, parent, legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.legs_group, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.fields(buffer, offset, packet, parent, legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.fields(buffer, offset, packet, parent, legs_group_index)
  end
end

-- ***********************************************************************
-- Group Dimension

smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension = {}

-- Size: Group Dimension
smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.size

-- Display: Group Dimension
smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Dimension
smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = smallx_smallfutures_orderbookfeed_sbe_v2_2.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Dimension
smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.group_dimension, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Legs Groups: Legs repeating group

smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups = {}

-- Calculate size of: Legs Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.size

  -- Calculate field size from count
  local legs_group_count = buffer(offset + index - 1, 1):uint()
  index = index + legs_group_count * 46

  return index
end

-- Display: Legs Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Legs Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Dimension: Struct of 2 fields
  index, group_dimension = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Legs Group
  for legs_group_index = 1, num_in_group do
    index, legs_group = smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_group.dissect(buffer, index, packet, parent, legs_group_index)
  end

  return index
end

-- Dissect: Legs Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.legs_groups, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Message Instructions: Bit set of snapshot line message flags

smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions = {}

-- Size: Snapshot Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.size = 2

-- Parse: Snapshot Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.parse = TvbRange.le_uint

-- Display: Snapshot Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Instrument Begin flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Instrument Begin"
  end
  -- Is Instrument End flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Instrument End"
  end
  -- Is Book Begin flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Book Begin"
  end
  -- Is Book End flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Book End"
  end
  -- Is Snapshot Begin flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Snapshot Begin"
  end
  -- Is Snapshot End flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Snapshot End"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Snapshot Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.bits = function(range, value, packet, parent)

  -- Unused Bits 1 To 2: 2 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.unused_bits_1_to_2, range, value)

  -- Instrument Begin: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_begin, range, value)

  -- Instrument End: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_end, range, value)

  -- Book Begin: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_begin, range, value)

  -- Book End: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_end, range, value)

  -- Unused Bit 7: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.unused_bit_7, range, value)

  -- Snapshot Begin: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_begin, range, value)

  -- Snapshot End: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_end, range, value)

  -- Reserved 10 To 16: 7 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_10_to_16, range, value)
end

-- Dissect: Snapshot Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.dissect = function(buffer, offset, packet, parent)
  local size = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.size
  local range = buffer(offset, size)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_message_instructions, range, display)

  if show.structs then
    smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Multileg Definition Snapshot V 2 Message: Multi-leg instrument definition for futures or option
-- strategies

smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message = {}

-- Calculate size of: Multileg Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.description.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Multileg Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multileg Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Snapshot Message Instructions: Struct of 9 fields
  index, snapshot_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.dissect(buffer, index, packet, parent)

  -- Snapshot Instruments Count: SnapshotInstrumentsCount
  index, snapshot_instruments_count = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.dissect(buffer, index, packet, parent)

  -- Last Incremental Message Seq: LastIncrementalMessageSeq
  index, last_incremental_message_seq = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.dissect(buffer, index, packet, parent)

  -- Spread Symbol: SpreadSymbolV2
  index, spread_symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.dissect(buffer, index, packet, parent)

  -- Description: InstrumentDescription
  index, description = smallx_smallfutures_orderbookfeed_sbe_v2_2.description.dissect(buffer, index, packet, parent)

  -- Instrument Type: InstrumentType
  index, instrument_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: Date
  index, first_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: Date
  index, last_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Expiration Date: Date
  index, expiration_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.dissect(buffer, index, packet, parent)

  -- Cfi Code: CfiCode
  index, cfi_code = smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.dissect(buffer, index, packet, parent)

  -- Price Increment: Price
  index, price_increment = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.dissect(buffer, index, packet, parent)

  -- Price Multiplier: InstrumentPriceMultiplier
  index, price_multiplier = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.dissect(buffer, index, packet, parent)

  -- Strategy Type: StrategyType
  index, strategy_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.dissect(buffer, index, packet, parent)

  -- Legs Groups: Struct of 2 fields
  index, legs_groups = smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Multileg Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.multileg_definition_snapshot_v_2_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Instrument Definition Snapshot V 2 Message: Single futures or option instrument definition

smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message = {}

-- Size: Single Instrument Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.product.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.description.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.size

-- Display: Single Instrument Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Instrument Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Snapshot Message Instructions: Struct of 9 fields
  index, snapshot_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.dissect(buffer, index, packet, parent)

  -- Snapshot Instruments Count: SnapshotInstrumentsCount
  index, snapshot_instruments_count = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.dissect(buffer, index, packet, parent)

  -- Last Incremental Message Seq: LastIncrementalMessageSeq
  index, last_incremental_message_seq = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.dissect(buffer, index, packet, parent)

  -- Symbol: InstrumentSymbolV2
  index, symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Product: Product
  index, product = smallx_smallfutures_orderbookfeed_sbe_v2_2.product.dissect(buffer, index, packet, parent)

  -- Description: InstrumentDescription
  index, description = smallx_smallfutures_orderbookfeed_sbe_v2_2.description.dissect(buffer, index, packet, parent)

  -- Instrument Type: InstrumentType
  index, instrument_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: Date
  index, first_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: Date
  index, last_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Expiration Date: Date
  index, expiration_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.dissect(buffer, index, packet, parent)

  -- Cfi Code: CfiCode
  index, cfi_code = smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.dissect(buffer, index, packet, parent)

  -- Price Increment: Price
  index, price_increment = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.dissect(buffer, index, packet, parent)

  -- Price Multiplier: InstrumentPriceMultiplier
  index, price_multiplier = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: InstrumentSymbolV2
  index, underlying_symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Instrument Id: InstrumentId
  index, underlying_instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.dissect(buffer, index, packet, parent)

  -- Put Or Call: PutOrCall
  index, put_or_call = smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: PriceOptional
  index, strike_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.dissect(buffer, index, packet, parent)

  -- Shares Per Contract: QuantityOptional
  index, shares_per_contract = smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.dissect(buffer, index, packet, parent)

  -- Expiration Style: ExpirationStyle
  index, expiration_style = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.dissect(buffer, index, packet, parent)

  -- Exercise Style: ExerciseStyle
  index, exercise_style = smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.dissect(buffer, index, packet, parent)

  -- Delivery: Delivery
  index, delivery = smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Instrument Definition Snapshot V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.single_instrument_definition_snapshot_v_2_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Message Instructions: Incremental message handling instructions flags

smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions = {}

-- Size: Incremental Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size = 2

-- Parse: Incremental Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.parse = TvbRange.le_uint

-- Display: Incremental Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Transaction Begin flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Transaction Begin"
  end
  -- Is Transaction End flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Transaction End"
  end
  -- Is Instrument Begin flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Instrument Begin"
  end
  -- Is Instrument End flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Instrument End"
  end
  -- Is Book Begin flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Book Begin"
  end
  -- Is Book End flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Book End"
  end
  -- Is Book Reset flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Book Reset"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Incremental Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.bits = function(range, value, packet, parent)

  -- Transaction Begin: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transaction_begin, range, value)

  -- Transaction End: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.transaction_end, range, value)

  -- Instrument Begin: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_begin, range, value)

  -- Instrument End: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_end, range, value)

  -- Book Begin: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_begin, range, value)

  -- Book End: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_end, range, value)

  -- Book Reset: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.book_reset, range, value)

  -- Reserved 8 To 16: 9 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_8_to_16, range, value)
end

-- Dissect: Incremental Message Instructions
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect = function(buffer, offset, packet, parent)
  local size = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size
  local range = buffer(offset, size)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_message_instructions, range, display)

  if show.structs then
    smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Multileg Definition Incremental V 2 Message: Sent on added/updated/deleted multi-leg instrument
-- on the market. Multi-leg instruments with up to 4 legs and ratio from 1 to 5 are supported

smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message = {}

-- Calculate size of: Multileg Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.description.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Multileg Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multileg Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  -- Instrument Update Action: InstrumentUpdateAction
  index, instrument_update_action = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.dissect(buffer, index, packet, parent)

  -- Spread Symbol: SpreadSymbolV2
  index, spread_symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.spread_symbol.dissect(buffer, index, packet, parent)

  -- Description: InstrumentDescription
  index, description = smallx_smallfutures_orderbookfeed_sbe_v2_2.description.dissect(buffer, index, packet, parent)

  -- Instrument Type: InstrumentType
  index, instrument_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: Date
  index, first_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: Date
  index, last_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Expiration Date: Date
  index, expiration_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.dissect(buffer, index, packet, parent)

  -- Cfi Code: CfiCode
  index, cfi_code = smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.dissect(buffer, index, packet, parent)

  -- Price Increment: Price
  index, price_increment = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.dissect(buffer, index, packet, parent)

  -- Price Multiplier: InstrumentPriceMultiplier
  index, price_multiplier = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.dissect(buffer, index, packet, parent)

  -- Strategy Type: StrategyType
  index, strategy_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.strategy_type.dissect(buffer, index, packet, parent)

  -- Legs Groups: Struct of 2 fields
  index, legs_groups = smallx_smallfutures_orderbookfeed_sbe_v2_2.legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Multileg Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.multileg_definition_incremental_v_2_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Instrument Definition Incremental V 2 Message: Sent on added/updated/deleted futures or
-- option instrument on the market

smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message = {}

-- Size: Single Instrument Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.product.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.description.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.size

-- Display: Single Instrument Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Instrument Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  -- Instrument Update Action: InstrumentUpdateAction
  index, instrument_update_action = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_update_action.dissect(buffer, index, packet, parent)

  -- Symbol: InstrumentSymbolV2
  index, symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Product: Product
  index, product = smallx_smallfutures_orderbookfeed_sbe_v2_2.product.dissect(buffer, index, packet, parent)

  -- Description: InstrumentDescription
  index, description = smallx_smallfutures_orderbookfeed_sbe_v2_2.description.dissect(buffer, index, packet, parent)

  -- Instrument Type: InstrumentType
  index, instrument_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_type.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.maturity_date.dissect(buffer, index, packet, parent)

  -- First Trading Session Date: Date
  index, first_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.first_trading_session_date.dissect(buffer, index, packet, parent)

  -- Last Trading Session Date: Date
  index, last_trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trading_session_date.dissect(buffer, index, packet, parent)

  -- Expiration Date: Date
  index, expiration_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_date.dissect(buffer, index, packet, parent)

  -- Cfi Code: CfiCode
  index, cfi_code = smallx_smallfutures_orderbookfeed_sbe_v2_2.cfi_code.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = smallx_smallfutures_orderbookfeed_sbe_v2_2.currency.dissect(buffer, index, packet, parent)

  -- Price Increment: Price
  index, price_increment = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_increment.dissect(buffer, index, packet, parent)

  -- Price Multiplier: InstrumentPriceMultiplier
  index, price_multiplier = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_multiplier.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: InstrumentSymbolV2
  index, underlying_symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Instrument Id: InstrumentId
  index, underlying_instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.underlying_instrument_id.dissect(buffer, index, packet, parent)

  -- Put Or Call: PutOrCall
  index, put_or_call = smallx_smallfutures_orderbookfeed_sbe_v2_2.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: PriceOptional
  index, strike_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.strike_price.dissect(buffer, index, packet, parent)

  -- Shares Per Contract: QuantityOptional
  index, shares_per_contract = smallx_smallfutures_orderbookfeed_sbe_v2_2.shares_per_contract.dissect(buffer, index, packet, parent)

  -- Expiration Style: ExpirationStyle
  index, expiration_style = smallx_smallfutures_orderbookfeed_sbe_v2_2.expiration_style.dissect(buffer, index, packet, parent)

  -- Exercise Style: ExerciseStyle
  index, exercise_style = smallx_smallfutures_orderbookfeed_sbe_v2_2.exercise_style.dissect(buffer, index, packet, parent)

  -- Delivery: Delivery
  index, delivery = smallx_smallfutures_orderbookfeed_sbe_v2_2.delivery.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Instrument Definition Incremental V 2 Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.single_instrument_definition_incremental_v_2_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Index Value Snapshot Message: Contains the last calculated index value and the most recent
-- Open-High-Low-Close values

smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message = {}

-- Size: Index Value Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.value.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.size

-- Display: Index Value Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Value Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Snapshot Message Instructions: Struct of 9 fields
  index, snapshot_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.dissect(buffer, index, packet, parent)

  -- Index Count: SnapshotInstrumentsCount
  index, index_count = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_count.dissect(buffer, index, packet, parent)

  -- Index Symbol: IndexSymbol
  index, index_symbol = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_symbol.dissect(buffer, index, packet, parent)

  -- Value: PriceOptional
  index, value = smallx_smallfutures_orderbookfeed_sbe_v2_2.value.dissect(buffer, index, packet, parent)

  -- Session Date: uint16
  index, session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.session_date.dissect(buffer, index, packet, parent)

  -- Open Price: PriceOptional
  index, open_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.dissect(buffer, index, packet, parent)

  -- High Price: PriceOptional
  index, high_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: PriceOptional
  index, low_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.dissect(buffer, index, packet, parent)

  -- Close Price: PriceOptional
  index, close_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Value Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.index_value_snapshot_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Summary Snapshot Message

smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message = {}

-- Size: Market Summary Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.size

-- Display: Market Summary Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Summary Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Snapshot Message Instructions: Struct of 9 fields
  index, snapshot_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.dissect(buffer, index, packet, parent)

  -- Snapshot Instruments Count: SnapshotInstrumentsCount
  index, snapshot_instruments_count = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.dissect(buffer, index, packet, parent)

  -- Last Incremental Message Seq: LastIncrementalMessageSeq
  index, last_incremental_message_seq = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.dissect(buffer, index, packet, parent)

  -- Last Trade Price: PriceOptional
  index, last_trade_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Size: QuantityOptional
  index, last_trade_size = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.dissect(buffer, index, packet, parent)

  -- Last Trade Time: Timestamp
  index, last_trade_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time.dissect(buffer, index, packet, parent)

  -- Total Volume Optional: QuantityOptional
  index, total_volume_optional = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume_optional.dissect(buffer, index, packet, parent)

  -- Open Price: PriceOptional
  index, open_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.dissect(buffer, index, packet, parent)

  -- Open Price Type: OpenPriceType
  index, open_price_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.dissect(buffer, index, packet, parent)

  -- High Price: PriceOptional
  index, high_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: PriceOptional
  index, low_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.dissect(buffer, index, packet, parent)

  -- Close Price: PriceOptional
  index, close_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.dissect(buffer, index, packet, parent)

  -- Open Interest: QuantityOptional
  index, open_interest = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.dissect(buffer, index, packet, parent)

  -- Settlement Price: PriceOptional
  index, settlement_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price Type: SettlementPriceType
  index, settlement_price_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Summary Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.market_summary_snapshot_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Attributes: Bit set of order attribute flags

smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes = {}

-- Size: Order Attributes
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.size = 2

-- Parse: Order Attributes
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.parse = TvbRange.le_uint

-- Display: Order Attributes
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Implied flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Implied"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Attributes
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.bits = function(range, value, packet, parent)

  -- Implied: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.implied, range, value)

  -- Reserved 2 To 16: 15 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_2_to_16, range, value)
end

-- Dissect: Order Attributes
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.dissect = function(buffer, offset, packet, parent)
  local size = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.size
  local range = buffer(offset, size)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_attributes, range, display)

  if show.structs then
    smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Snapshot Orders Group: NoOrders

smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group = {}

-- Size: Snapshot Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.side.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.size.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.time.size

-- Display: Snapshot Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.fields = function(buffer, offset, packet, parent, snapshot_orders_group_index)
  local index = offset

  -- Implicit Snapshot Orders Group Index
  if snapshot_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_orders_group_index, snapshot_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: OrderId
  index, order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = smallx_smallfutures_orderbookfeed_sbe_v2_2.side.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.dissect(buffer, index, packet, parent)

  -- Size: Quantity
  index, size = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.dissect(buffer, index, packet, parent)

  -- Order Priority: OrderPriority
  index, order_priority = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 2 fields
  index, order_attributes = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.dissect(buffer, index, packet, parent)

  -- Time: Timestamp
  index, time = smallx_smallfutures_orderbookfeed_sbe_v2_2.time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.dissect = function(buffer, offset, packet, parent, snapshot_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_orders_group, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.fields(buffer, offset, packet, parent, snapshot_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.fields(buffer, offset, packet, parent, snapshot_orders_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Orders Groups: Orders repeating group

smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups = {}

-- Calculate size of: Snapshot Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.size

  -- Calculate field size from count
  local snapshot_orders_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_orders_group_count * 43

  return index
end

-- Display: Snapshot Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Dimension: Struct of 2 fields
  index, group_dimension = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Orders Group
  for snapshot_orders_group_index = 1, num_in_group do
    index, snapshot_orders_group = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_group.dissect(buffer, index, packet, parent, snapshot_orders_group_index)
  end

  return index
end

-- Dissect: Snapshot Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.snapshot_orders_groups, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Snapshot Message: Reflects a snapshot of instrument order book

smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message = {}

-- Calculate size of: Order Book Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.size(buffer, offset + index)

  return index
end

-- Display: Order Book Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Snapshot Message Instructions: Struct of 9 fields
  index, snapshot_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_message_instructions.dissect(buffer, index, packet, parent)

  -- Snapshot Instruments Count: SnapshotInstrumentsCount
  index, snapshot_instruments_count = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_instruments_count.dissect(buffer, index, packet, parent)

  -- Last Incremental Message Seq: LastIncrementalMessageSeq
  index, last_incremental_message_seq = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_incremental_message_seq.dissect(buffer, index, packet, parent)

  -- Snapshot Orders Groups: Struct of 2 fields
  index, snapshot_orders_groups = smallx_smallfutures_orderbookfeed_sbe_v2_2.snapshot_orders_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Snapshot Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_book_snapshot_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Summary Incremental Message: Reflects trading session updated summary information of an
-- instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message = {}

-- Size: Market Summary Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.size

-- Display: Market Summary Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Summary Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  -- Open Price: PriceOptional
  index, open_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price.dissect(buffer, index, packet, parent)

  -- Open Price Type: OpenPriceType
  index, open_price_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_price_type.dissect(buffer, index, packet, parent)

  -- High Price: PriceOptional
  index, high_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: PriceOptional
  index, low_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.low_price.dissect(buffer, index, packet, parent)

  -- Close Price: PriceOptional
  index, close_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.close_price.dissect(buffer, index, packet, parent)

  -- Open Interest: QuantityOptional
  index, open_interest = smallx_smallfutures_orderbookfeed_sbe_v2_2.open_interest.dissect(buffer, index, packet, parent)

  -- Settlement Price: PriceOptional
  index, settlement_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price Type: SettlementPriceType
  index, settlement_price_type = smallx_smallfutures_orderbookfeed_sbe_v2_2.settlement_price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Summary Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.market_summary_incremental_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Orders Group: NoOrders

smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group = {}

-- Size: Incremental Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.side.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.size.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.size

-- Display: Incremental Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.fields = function(buffer, offset, packet, parent, incremental_orders_group_index)
  local index = offset

  -- Implicit Incremental Orders Group Index
  if incremental_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_orders_group_index, incremental_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Order Update Action: OrderUpdateAction
  index, order_update_action = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_update_action.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Trade Id Optional: TradeId
  index, trade_id_optional = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id_optional.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = smallx_smallfutures_orderbookfeed_sbe_v2_2.side.dissect(buffer, index, packet, parent)

  -- Price Optional: PriceOptional
  index, price_optional = smallx_smallfutures_orderbookfeed_sbe_v2_2.price_optional.dissect(buffer, index, packet, parent)

  -- Size: Quantity
  index, size = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.dissect(buffer, index, packet, parent)

  -- Order Priority Optional: OrderPriority
  index, order_priority_optional = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_priority_optional.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 2 fields
  index, order_attributes = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_attributes.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Orders Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.dissect = function(buffer, offset, packet, parent, incremental_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_orders_group, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.fields(buffer, offset, packet, parent, incremental_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.fields(buffer, offset, packet, parent, incremental_orders_group_index)
  end
end

-- ***********************************************************************
-- Incremental Orders Groups: Orders repeating group

smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups = {}

-- Calculate size of: Incremental Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.size

  -- Calculate field size from count
  local incremental_orders_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_orders_group_count * 44

  return index
end

-- Display: Incremental Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Dimension: Struct of 2 fields
  index, group_dimension = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Orders Group
  for incremental_orders_group_index = 1, num_in_group do
    index, incremental_orders_group = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_group.dissect(buffer, index, packet, parent, incremental_orders_group_index)
  end

  return index
end

-- Dissect: Incremental Orders Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_orders_groups, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Incremental Message: Reflects updated orders in an instrument central limit order book

smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message = {}

-- Calculate size of: Order Book Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.size(buffer, offset + index)

  return index
end

-- Display: Order Book Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  -- Incremental Orders Groups: Struct of 2 fields
  index, incremental_orders_groups = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_orders_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.order_book_incremental_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Conditions: Bit set of trade condition flags

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions = {}

-- Size: Trade Conditions
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.size = 2

-- Parse: Trade Conditions
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.parse = TvbRange.le_uint

-- Display: Trade Conditions
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Synthetic flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Synthetic"
  end
  -- Is Auction flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Auction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Conditions
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.bits = function(range, value, packet, parent)

  -- Synthetic: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.synthetic, range, value)

  -- Auction: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.auction, range, value)

  -- Reserved 3 To 16: 14 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_3_to_16, range, value)
end

-- Dissect: Trade Conditions
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.dissect = function(buffer, offset, packet, parent)
  local size = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.size
  local range = buffer(offset, size)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_conditions, range, display)

  if show.structs then
    smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Bust Group: NoTrades

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group = {}

-- Size: Trade Bust Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.size.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.size

-- Display: Trade Bust Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.fields = function(buffer, offset, packet, parent, trade_bust_group_index)
  local index = offset

  -- Implicit Trade Bust Group Index
  if trade_bust_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_group_index, trade_bust_group_index)
    tree.set_generated(iteration)
  end

  -- Trade Id: TradeId
  index, trade_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.dissect(buffer, index, packet, parent)

  -- Time: Timestamp
  index, time = smallx_smallfutures_orderbookfeed_sbe_v2_2.time.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.dissect(buffer, index, packet, parent)

  -- Size: Quantity
  index, size = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.dissect(buffer, index, packet, parent)

  -- Buy Order Id: OrderId
  index, buy_order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: OrderId
  index, sell_order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.dissect(buffer, index, packet, parent)

  -- Trade Conditions: Struct of 3 fields
  index, trade_conditions = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.dissect = function(buffer, offset, packet, parent, trade_bust_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_group, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.fields(buffer, offset, packet, parent, trade_bust_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.fields(buffer, offset, packet, parent, trade_bust_group_index)
  end
end

-- ***********************************************************************
-- Trade Bust Groups: Busted trades repeating group

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups = {}

-- Calculate size of: Trade Bust Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.size

  -- Calculate field size from count
  local trade_bust_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_bust_group_count * 51

  return index
end

-- Display: Trade Bust Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Dimension: Struct of 2 fields
  index, group_dimension = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Trade Bust Group
  for trade_bust_group_index = 1, num_in_group do
    index, trade_bust_group = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_group.dissect(buffer, index, packet, parent, trade_bust_group_index)
  end

  return index
end

-- Dissect: Trade Bust Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_groups, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Bust Message: Represents information about one or more busted trades for an instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message = {}

-- Calculate size of: Trade Bust Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.size(buffer, offset + index)

  return index
end

-- Display: Trade Bust Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Bust Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  -- Last Trade Price: PriceOptional
  index, last_trade_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Size: QuantityOptional
  index, last_trade_size = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.dissect(buffer, index, packet, parent)

  -- Last Trade Time Optional: TimestampOptional
  index, last_trade_time_optional = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.dissect(buffer, index, packet, parent)

  -- Trade Bust Groups: Struct of 2 fields
  index, trade_bust_groups = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Bust Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_bust_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correct Group: NoTrades

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group = {}

-- Size: Trade Correct Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.size.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.size

-- Display: Trade Correct Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correct Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.fields = function(buffer, offset, packet, parent, trade_correct_group_index)
  local index = offset

  -- Implicit Trade Correct Group Index
  if trade_correct_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_group_index, trade_correct_group_index)
    tree.set_generated(iteration)
  end

  -- Trade Update Action: TradeUpdateAction
  index, trade_update_action = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_update_action.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.dissect(buffer, index, packet, parent)

  -- Time: Timestamp
  index, time = smallx_smallfutures_orderbookfeed_sbe_v2_2.time.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.dissect(buffer, index, packet, parent)

  -- Size: Quantity
  index, size = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.dissect(buffer, index, packet, parent)

  -- Buy Order Id: OrderId
  index, buy_order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: OrderId
  index, sell_order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.dissect(buffer, index, packet, parent)

  -- Trade Conditions: Struct of 3 fields
  index, trade_conditions = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correct Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.dissect = function(buffer, offset, packet, parent, trade_correct_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_group, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.fields(buffer, offset, packet, parent, trade_correct_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.fields(buffer, offset, packet, parent, trade_correct_group_index)
  end
end

-- ***********************************************************************
-- Trade Correct Groups: Trades update repeating group

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups = {}

-- Calculate size of: Trade Correct Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.size

  -- Calculate field size from count
  local trade_correct_group_count = buffer(offset + index - 1, 1):uint()
  index = index + trade_correct_group_count * 52

  return index
end

-- Display: Trade Correct Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correct Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Dimension: Struct of 2 fields
  index, group_dimension = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Trade Correct Group
  for trade_correct_group_index = 1, num_in_group do
    index, trade_correct_group = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_group.dissect(buffer, index, packet, parent, trade_correct_group_index)
  end

  return index
end

-- Dissect: Trade Correct Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_groups, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correct Message: Represents trade correct message for an instrument. In the repeating group
-- there are always 2 trade update records: data for a busted/deleted trade and data for a new
-- correcting trade

smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message = {}

-- Calculate size of: Trade Correct Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.size(buffer, offset + index)

  return index
end

-- Display: Trade Correct Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correct Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  -- Last Trade Price: PriceOptional
  index, last_trade_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Size: QuantityOptional
  index, last_trade_size = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.dissect(buffer, index, packet, parent)

  -- Last Trade Time Optional: TimestampOptional
  index, last_trade_time_optional = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.dissect(buffer, index, packet, parent)

  -- Trade Correct Groups: Struct of 2 fields
  index, trade_correct_groups = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correct Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trade_correct_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Trade Group: NoTrades

smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group = {}

-- Size: Incremental Trade Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.price.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.size.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.size

-- Display: Incremental Trade Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Trade Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.fields = function(buffer, offset, packet, parent, incremental_trade_group_index)
  local index = offset

  -- Implicit Incremental Trade Group Index
  if incremental_trade_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_trade_group_index, incremental_trade_group_index)
    tree.set_generated(iteration)
  end

  -- Trade Id: TradeId
  index, trade_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = smallx_smallfutures_orderbookfeed_sbe_v2_2.price.dissect(buffer, index, packet, parent)

  -- Size: Quantity
  index, size = smallx_smallfutures_orderbookfeed_sbe_v2_2.size.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = smallx_smallfutures_orderbookfeed_sbe_v2_2.aggressor_side.dissect(buffer, index, packet, parent)

  -- Buy Order Id: OrderId
  index, buy_order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: OrderId
  index, sell_order_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.sell_order_id.dissect(buffer, index, packet, parent)

  -- Trade Conditions: Struct of 3 fields
  index, trade_conditions = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_conditions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Trade Group
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.dissect = function(buffer, offset, packet, parent, incremental_trade_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_trade_group, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.fields(buffer, offset, packet, parent, incremental_trade_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.fields(buffer, offset, packet, parent, incremental_trade_group_index)
  end
end

-- ***********************************************************************
-- Incremental Trade Groups: Trades repeating group

smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups = {}

-- Calculate size of: Incremental Trade Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.size

  -- Calculate field size from count
  local incremental_trade_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_trade_group_count * 43

  return index
end

-- Display: Incremental Trade Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Trade Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Dimension: Struct of 2 fields
  index, group_dimension = smallx_smallfutures_orderbookfeed_sbe_v2_2.group_dimension.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Trade Group
  for incremental_trade_group_index = 1, num_in_group do
    index, incremental_trade_group = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_group.dissect(buffer, index, packet, parent, incremental_trade_group_index)
  end

  return index
end

-- Dissect: Incremental Trade Groups
smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incremental_trade_groups, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trades Incremental Message: Represents a set of trades for a single instrument resulting from a
-- business event processing

smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message = {}

-- Calculate size of: Trades Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.size = function(buffer, offset)
  local index = 0

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.size

  index = index + smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.size(buffer, offset + index)

  return index
end

-- Display: Trades Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trades Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  -- Last Trade Price: PriceOptional
  index, last_trade_price = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Size: QuantityOptional
  index, last_trade_size = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_size.dissect(buffer, index, packet, parent)

  -- Last Trade Time Optional: TimestampOptional
  index, last_trade_time_optional = smallx_smallfutures_orderbookfeed_sbe_v2_2.last_trade_time_optional.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = smallx_smallfutures_orderbookfeed_sbe_v2_2.total_volume.dissect(buffer, index, packet, parent)

  -- Incremental Trade Groups: Struct of 2 fields
  index, incremental_trade_groups = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_trade_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trades Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.trades_incremental_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Trading Status Incremental Message: Sent on updated instrument trading session status
-- individually for every instrument

smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message = {}

-- Size: Instrument Trading Status Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.size

-- Display: Instrument Trading Status Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Trading Status Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: int32
  index, instrument_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Message No: InstrumentMessageNo
  index, instrument_message_no = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_message_no.dissect(buffer, index, packet, parent)

  -- Transact Time: int64
  index, transact_time = smallx_smallfutures_orderbookfeed_sbe_v2_2.transact_time.dissect(buffer, index, packet, parent)

  -- Trading Session Date: Date
  index, trading_session_date = smallx_smallfutures_orderbookfeed_sbe_v2_2.trading_session_date.dissect(buffer, index, packet, parent)

  -- Instrument Trading Status: InstrumentTradingStatus
  index, instrument_trading_status = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status.dissect(buffer, index, packet, parent)

  -- Incremental Message Instructions: Struct of 8 fields
  index, incremental_message_instructions = smallx_smallfutures_orderbookfeed_sbe_v2_2.incremental_message_instructions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Trading Status Incremental Message
smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.instrument_trading_status_incremental_message, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

smallx_smallfutures_orderbookfeed_sbe_v2_2.payload = {}

-- Dispatch: Payload
smallx_smallfutures_orderbookfeed_sbe_v2_2.payload.dispatch = {
  [3] = smallx_smallfutures_orderbookfeed_sbe_v2_2.instrument_trading_status_incremental_message.dissect,
  [4] = smallx_smallfutures_orderbookfeed_sbe_v2_2.trades_incremental_message.dissect,
  [5] = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_correct_message.dissect,
  [6] = smallx_smallfutures_orderbookfeed_sbe_v2_2.trade_bust_message.dissect,
  [7] = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_incremental_message.dissect,
  [8] = smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_incremental_message.dissect,
  [11] = smallx_smallfutures_orderbookfeed_sbe_v2_2.order_book_snapshot_message.dissect,
  [12] = smallx_smallfutures_orderbookfeed_sbe_v2_2.market_summary_snapshot_message.dissect,
  [13] = smallx_smallfutures_orderbookfeed_sbe_v2_2.index_value_snapshot_message.dissect,
  [14] = smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_incremental_v_2_message.dissect,
  [15] = smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_incremental_v_2_message.dissect,
  [16] = smallx_smallfutures_orderbookfeed_sbe_v2_2.single_instrument_definition_snapshot_v_2_message.dissect,
  [17] = smallx_smallfutures_orderbookfeed_sbe_v2_2.multileg_definition_snapshot_v_2_message.dissect,
}

-- Dissect: Payload
smallx_smallfutures_orderbookfeed_sbe_v2_2.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = smallx_smallfutures_orderbookfeed_sbe_v2_2.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: SmallX Sbe message header

smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header = {}

-- Size: Message Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.version.size

-- Display: Message Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = smallx_smallfutures_orderbookfeed_sbe_v2_2.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = smallx_smallfutures_orderbookfeed_sbe_v2_2.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.message_header, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Frame

smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame = {}

-- Display: Sbe Frame
smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Frame
smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame.fields = function(buffer, offset, packet, parent, size_of_sbe_frame, sbe_frame_index)
  local index = offset

  -- Implicit Sbe Frame Index
  if sbe_frame_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.sbe_frame_index, sbe_frame_index)
    tree.set_generated(iteration)
  end

  -- Frame Length: 2 Byte Unsigned Fixed Width Integer
  index, frame_length = smallx_smallfutures_orderbookfeed_sbe_v2_2.frame_length.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 13 branches
  index = smallx_smallfutures_orderbookfeed_sbe_v2_2.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Sbe Frame
smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame.dissect = function(buffer, offset, packet, parent, size_of_sbe_frame, sbe_frame_index)
  local index = offset + size_of_sbe_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.sbe_frame, buffer(offset, 0))
    local decoded, failure = pcall(smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame.fields, bounded, offset, packet, parent, size_of_sbe_frame, sbe_frame_index)
    if not decoded then
      undecoded(failure, parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.experts.undecoded, "Sbe Frame does not decode within its "..size_of_sbe_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Frame reads "..(failure - offset).." of its "..size_of_sbe_frame.." bytes")
    end
    tree.set_len(parent, size_of_sbe_frame)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame.fields, bounded, offset, packet, parent, size_of_sbe_frame, sbe_frame_index)
    if not decoded then
      undecoded(failure, parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.experts.undecoded, "Sbe Frame does not decode within its "..size_of_sbe_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Frame reads "..(failure - offset).." of its "..size_of_sbe_frame.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet Flags

smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags = {}

-- Size: Packet Flags
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.size = 1

-- Parse: Packet Flags
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.parse = TvbRange.le_uint

-- Display: Packet Flags
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Incarnation End flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Incarnation End"
  end
  -- Is Retransmission flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Retransmission"
  end
  -- Is Administrative flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Administrative"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Flags
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.bits = function(range, value, packet, parent)

  -- Incarnation End: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.incarnation_end, range, value)

  -- Retransmission: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.retransmission, range, value)

  -- Administrative: 1 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.administrative, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.reserved_5, range, value)
end

-- Dissect: Packet Flags
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.dissect = function(buffer, offset, packet, parent)
  local size = smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.size
  local range = buffer(offset, size)
  local value = smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.parse(range)
  local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.packet_flags, range, display)

  if show.structs then
    smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Packet Header: Order Book Feed PacketHeader Header

smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header = {}

-- Size: Packet Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.size =
  smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.source.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.size + 
  smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.size

-- Display: Packet Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: 1 Byte Unsigned Fixed Width Integer
  index, channel_id = smallx_smallfutures_orderbookfeed_sbe_v2_2.channel_id.dissect(buffer, index, packet, parent)

  -- Incarnation: 2 Byte Unsigned Fixed Width Integer
  index, incarnation = smallx_smallfutures_orderbookfeed_sbe_v2_2.incarnation.dissect(buffer, index, packet, parent)

  -- Source: 1 Byte Unsigned Fixed Width Integer
  index, source = smallx_smallfutures_orderbookfeed_sbe_v2_2.source.dissect(buffer, index, packet, parent)

  -- Packet Flags: Struct of 4 fields
  index, packet_flags = smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_flags.dissect(buffer, index, packet, parent)

  -- Message Sequence: 4 Byte Unsigned Fixed Width Integer Nullable
  index, message_sequence = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_sequence.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = smallx_smallfutures_orderbookfeed_sbe_v2_2.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.fields.packet_header, buffer(offset, 0))
    local index = smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Order Book Feed Packet

smallx_smallfutures_orderbookfeed_sbe_v2_2.packet = {}

-- Verify required size of Udp packet
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet.requiredsize = function(buffer)
  return buffer:len() >= smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.size
end

-- Dissect Packet
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 6 fields
  index, packet_header = smallx_smallfutures_orderbookfeed_sbe_v2_2.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 1, 1):uint()

  -- Repeating: Sbe Frame
  for sbe_frame_index = 1, message_count do

    -- Dependency element: Frame Length
    local frame_length = buffer(index, 2):le_uint()

    -- Runtime Size Of: Sbe Frame
    index, sbe_frame = smallx_smallfutures_orderbookfeed_sbe_v2_2.sbe_frame.dissect(buffer, index, packet, parent, frame_length, sbe_frame_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.init()
end

-- Dissector for SmallX SmallFutures OrderBookFeed Sbe 2.2
function omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_smallx_smallfutures_orderbookfeed_sbe_v2_2, buffer(), omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.description, "("..buffer:len().." Bytes)")
  return smallx_smallfutures_orderbookfeed_sbe_v2_2.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
smallx_smallfutures_orderbookfeed_sbe_v2_2.packet.fingerprint = function(buffer)
  if buffer:len() < 16 then
    return false
  end

  local template_id = buffer(14, 2):le_uint()

  -- Instrument Trading Status Incremental Message
  if template_id == 3 then
    return true
  end

  -- Trades Incremental Message
  if template_id == 4 then
    return true
  end

  -- Trade Correct Message
  if template_id == 5 then
    return true
  end

  -- Trade Bust Message
  if template_id == 6 then
    return true
  end

  -- Order Book Incremental Message
  if template_id == 7 then
    return true
  end

  -- Market Summary Incremental Message
  if template_id == 8 then
    return true
  end

  -- Order Book Snapshot Message
  if template_id == 11 then
    return true
  end

  -- Market Summary Snapshot Message
  if template_id == 12 then
    return true
  end

  -- Index Value Snapshot Message
  if template_id == 13 then
    return true
  end

  -- Single Instrument Definition Incremental V 2 Message
  if template_id == 14 then
    return true
  end

  -- Multileg Definition Incremental V 2 Message
  if template_id == 15 then
    return true
  end

  -- Single Instrument Definition Snapshot V 2 Message
  if template_id == 16 then
    return true
  end

  -- Multileg Definition Snapshot V 2 Message
  if template_id == 17 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 16 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(16, 2):le_uint()

  if value == 1 then
    return true
  end

  return false
end

-- Verify Version Field
smallx_smallfutures_orderbookfeed_sbe_v2_2.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 18 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(18, 2):le_uint()

  if value == 6 then
    return true
  end

  return false
end

-- Dissector Heuristic for SmallX SmallFutures OrderBookFeed Sbe 2.2 (Udp)
local function omi_smallx_smallfutures_orderbookfeed_sbe_v2_2_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not smallx_smallfutures_orderbookfeed_sbe_v2_2.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not smallx_smallfutures_orderbookfeed_sbe_v2_2.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not smallx_smallfutures_orderbookfeed_sbe_v2_2.version.verify(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not smallx_smallfutures_orderbookfeed_sbe_v2_2.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_smallx_smallfutures_orderbookfeed_sbe_v2_2
  omi_smallx_smallfutures_orderbookfeed_sbe_v2_2.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for SmallX SmallFutures OrderBookFeed Sbe 2.2
omi_smallx_smallfutures_orderbookfeed_sbe_v2_2:register_heuristic("udp", omi_smallx_smallfutures_orderbookfeed_sbe_v2_2_udp_heuristic)

-- Register SmallX SmallFutures OrderBookFeed Sbe 2.2 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_smallx_smallfutures_orderbookfeed_sbe_v2_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Small Exchange
--   Version: 2.2
--   Date: Tuesday, October 12, 2021
--   Specification: Small Exchange Market Data Feed 2.2.pdf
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
