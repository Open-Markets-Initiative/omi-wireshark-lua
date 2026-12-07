-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg Millennium Level2Replay Mitch 11.9 Protocol
local omi_lseg_millennium_level2replay_mitch_v11_9 = Proto("Omi.Lseg.Millennium.Level2Replay.Mitch.v11.9", "Lseg Millennium Level2Replay Mitch 11.9")

-- Protocol table
local lseg_millennium_level2replay_mitch_v11_9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg Millennium Level2Replay Mitch 11.9 Fields
omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_attributed_order_flags = ProtoField.new("Add Attributed Order Flags", "lseg.millennium.level2replay.mitch.v11.9.addattributedorderflags", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_order_flags = ProtoField.new("Add Order Flags", "lseg.millennium.level2replay.mitch.v11.9.addorderflags", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.amnd = ProtoField.new("Amnd", "lseg.millennium.level2replay.mitch.v11.9.amnd", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Amended")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.attribution = ProtoField.new("Attribution", "lseg.millennium.level2replay.mitch.v11.9.attribution", ftypes.STRING, nil, nil, nil, "Identity of firm that submitted the order.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.auction_type = ProtoField.new("Auction Type", "lseg.millennium.level2replay.mitch.v11.9.auctiontype", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.book_type = ProtoField.new("Book Type", "lseg.millennium.level2replay.mitch.v11.9.booktype", ftypes.UINT8)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.buy_limit_price = ProtoField.new("Buy Limit Price", "lseg.millennium.level2replay.mitch.v11.9.buylimitprice", ftypes.DOUBLE, nil, nil, nil, "Best bid price. Will contain zero if there are no visible limit orders on the buy side")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.buy_limit_size = ProtoField.new("Buy Limit Size", "lseg.millennium.level2replay.mitch.v11.9.buylimitsize", ftypes.UINT32, nil, nil, nil, "Cumulative visible size at best bid price. Will contain zero if there are no visible limit orders on the buy side")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.canc = ProtoField.new("Canc", "lseg.millennium.level2replay.mitch.v11.9.canc", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Cancel")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.count = ProtoField.new("Count", "lseg.millennium.level2replay.mitch.v11.9.count", ftypes.UINT16, nil, nil, nil, "Number of messages to be resent.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.cross_type = ProtoField.new("Cross Type", "lseg.millennium.level2replay.mitch.v11.9.crosstype", ftypes.UINT8, nil, nil, nil, "The type of the Cross/BTF Order.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.currency = ProtoField.new("Currency", "lseg.millennium.level2replay.mitch.v11.9.currency", ftypes.STRING, nil, nil, nil, "ISO Currency Code")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.display_quantity = ProtoField.new("Display Quantity", "lseg.millennium.level2replay.mitch.v11.9.displayquantity", ftypes.UINT32, nil, nil, nil, "Displayed quantity of the order after the execution.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.event_code = ProtoField.new("Event Code", "lseg.millennium.level2replay.mitch.v11.9.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.executed_quantity = ProtoField.new("Executed Quantity", "lseg.millennium.level2replay.mitch.v11.9.executedquantity", ftypes.UINT32, nil, nil, nil, "Quantity executed.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.firm_quote = ProtoField.new("Firm Quote", "lseg.millennium.level2replay.mitch.v11.9.firmquote", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.first_message = ProtoField.new("First Message", "lseg.millennium.level2replay.mitch.v11.9.firstmessage", ftypes.UINT32, nil, nil, nil, "Sequence number of the first message in range to be retransmitted.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.instrument_id = ProtoField.new("Instrument Id", "lseg.millennium.level2replay.mitch.v11.9.instrumentid", ftypes.UINT32, nil, nil, nil, "Instrument's symbol.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.isin = ProtoField.new("Isin", "lseg.millennium.level2replay.mitch.v11.9.isin", ftypes.STRING, nil, nil, nil, "Instrument identification number")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.length = ProtoField.new("Length", "lseg.millennium.level2replay.mitch.v11.9.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.login_status = ProtoField.new("Login Status", "lseg.millennium.level2replay.mitch.v11.9.loginstatus", ftypes.STRING, nil, nil, nil, "Status of the login request.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.market_data_group = ProtoField.new("Market Data Group", "lseg.millennium.level2replay.mitch.v11.9.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the replay request relates to.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.market_order = ProtoField.new("Market Order", "lseg.millennium.level2replay.mitch.v11.9.marketorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_count = ProtoField.new("Message Count", "lseg.millennium.level2replay.mitch.v11.9.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that will follow the header")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_length = ProtoField.new("Message Length", "lseg.millennium.level2replay.mitch.v11.9.messagelength", ftypes.UINT8, nil, nil, nil, "Length of message including this field")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_type = ProtoField.new("Message Type", "lseg.millennium.level2replay.mitch.v11.9.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.named_market_order = ProtoField.new("Named Market Order", "lseg.millennium.level2replay.mitch.v11.9.namedmarketorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.nanosecond = ProtoField.new("Nanosecond", "lseg.millennium.level2replay.mitch.v11.9.nanosecond", ftypes.UINT32, nil, nil, nil, "Nanoseconds since last message, accurate to the nearest microsecond.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.new_end_time = ProtoField.new("New End Time", "lseg.millennium.level2replay.mitch.v11.9.newendtime", ftypes.STRING, nil, nil, nil, "New time the session will end. Will only be stamped if the session change was not in the original schedule e.g. AESP auction call or unscheduled session.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.new_price = ProtoField.new("New Price", "lseg.millennium.level2replay.mitch.v11.9.newprice", ftypes.DOUBLE, nil, nil, nil, "New limit price of the order.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.new_quantity = ProtoField.new("New Quantity", "lseg.millennium.level2replay.mitch.v11.9.newquantity", ftypes.UINT32, nil, nil, nil, "New displayed quantity of the order.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.open_close_price_indicator = ProtoField.new("Open Close Price Indicator", "lseg.millennium.level2replay.mitch.v11.9.openclosepriceindicator", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_book_clear_flags = ProtoField.new("Order Book Clear Flags", "lseg.millennium.level2replay.mitch.v11.9.orderbookclearflags", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_deleted_flags = ProtoField.new("Order Deleted Flags", "lseg.millennium.level2replay.mitch.v11.9.orderdeletedflags", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_id = ProtoField.new("Order Id", "lseg.millennium.level2replay.mitch.v11.9.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the order.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_modified_flags = ProtoField.new("Order Modified Flags", "lseg.millennium.level2replay.mitch.v11.9.ordermodifiedflags", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.paired_quantity = ProtoField.new("Paired Quantity", "lseg.millennium.level2replay.mitch.v11.9.pairedquantity", ftypes.UINT32, nil, nil, nil, "Quantity that will be matched at the indicative price.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.password = ProtoField.new("Password", "lseg.millennium.level2replay.mitch.v11.9.password", ftypes.STRING, nil, nil, nil, "Password assigned to the CompID.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.previous_close_price = ProtoField.new("Previous Close Price", "lseg.millennium.level2replay.mitch.v11.9.previouscloseprice", ftypes.DOUBLE, nil, nil, nil, "Previous Close Price of instrument")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.price = ProtoField.new("Price", "lseg.millennium.level2replay.mitch.v11.9.price", ftypes.DOUBLE, nil, nil, nil, "Limit price of the order.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.printable = ProtoField.new("Printable", "lseg.millennium.level2replay.mitch.v11.9.printable", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.priority_flag = ProtoField.new("Priority Flag", "lseg.millennium.level2replay.mitch.v11.9.priorityflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.private_rfq = ProtoField.new("Private Rfq", "lseg.millennium.level2replay.mitch.v11.9.privaterfq", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.pt_mod_flags = ProtoField.new("Pt Mod Flags", "lseg.millennium.level2replay.mitch.v11.9.ptmodflags", ftypes.STRING, nil, nil, nil, "Indicates a trade cancellation or amendment")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.quantity = ProtoField.new("Quantity", "lseg.millennium.level2replay.mitch.v11.9.quantity", ftypes.UINT32, nil, nil, nil, "Displayed quantity of the order.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.reason = ProtoField.new("Reason", "lseg.millennium.level2replay.mitch.v11.9.reason", ftypes.STRING, nil, nil, nil, "Reason for the manual session change or the trading halt.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.replay_status = ProtoField.new("Replay Status", "lseg.millennium.level2replay.mitch.v11.9.replaystatus", ftypes.STRING, nil, nil, nil, "Status of the replay request.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_1 = ProtoField.new("Reserved 1", "lseg.millennium.level2replay.mitch.v11.9.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved field")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_10 = ProtoField.new("Reserved 10", "lseg.millennium.level2replay.mitch.v11.9.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved field")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_4 = ProtoField.new("Reserved 4", "lseg.millennium.level2replay.mitch.v11.9.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved field")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_a = ProtoField.new("Reserved A", "lseg.millennium.level2replay.mitch.v11.9.reserveda", ftypes.BYTES, nil, nil, nil, "Reserved field")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_b = ProtoField.new("Reserved B", "lseg.millennium.level2replay.mitch.v11.9.reservedb", ftypes.BYTES, nil, nil, nil, "Reserved field")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_byte = ProtoField.new("Reserved Byte", "lseg.millennium.level2replay.mitch.v11.9.reservedbyte", ftypes.BYTES, nil, nil, nil, "Reserved field")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.second_unused_1 = ProtoField.new("Second Unused 1", "lseg.millennium.level2replay.mitch.v11.9.secondunused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Unused")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.seconds = ProtoField.new("Seconds", "lseg.millennium.level2replay.mitch.v11.9.seconds", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight. Midnight will be in terms of the local time for the server (i.e. not UTC).")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.sedol = ProtoField.new("Sedol", "lseg.millennium.level2replay.mitch.v11.9.sedol", ftypes.STRING, nil, nil, nil, "Instrument identification number")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.segment = ProtoField.new("Segment", "lseg.millennium.level2replay.mitch.v11.9.segment", ftypes.STRING, nil, nil, nil, "Segment the instrument is assigned to.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.sell_limit_price = ProtoField.new("Sell Limit Price", "lseg.millennium.level2replay.mitch.v11.9.selllimitprice", ftypes.DOUBLE, nil, nil, nil, "Best offer price. Will contain zero if there are no visible limit orders on the sell side")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.sell_limit_size = ProtoField.new("Sell Limit Size", "lseg.millennium.level2replay.mitch.v11.9.selllimitsize", ftypes.UINT32, nil, nil, nil, "Cumulative visible size at best offer price. Will contain zero if there are no visible limit orders on the sell side")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.millennium.level2replay.mitch.v11.9.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the first payload message")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.session_change_reason = ProtoField.new("Session Change Reason", "lseg.millennium.level2replay.mitch.v11.9.sessionchangereason", ftypes.UINT8)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.side = ProtoField.new("Side", "lseg.millennium.level2replay.mitch.v11.9.side", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.statistic_type = ProtoField.new("Statistic Type", "lseg.millennium.level2replay.mitch.v11.9.statistictype", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.statistics_reserved = ProtoField.new("Statistics Reserved", "lseg.millennium.level2replay.mitch.v11.9.statisticsreserved", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.sub_book = ProtoField.new("Sub Book", "lseg.millennium.level2replay.mitch.v11.9.subbook", ftypes.UINT8)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_status = ProtoField.new("Symbol Status", "lseg.millennium.level2replay.mitch.v11.9.symbolstatus", ftypes.STRING, nil, nil, nil, "This field will contain a space if the instrument is active.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_status_flags = ProtoField.new("Symbol Status Flags", "lseg.millennium.level2replay.mitch.v11.9.symbolstatusflags", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.tcp_unit = ProtoField.new("Tcp Unit", "lseg.millennium.level2replay.mitch.v11.9.tcpunit", ftypes.STRING, nil, nil, nil, "One unit on the tcp stream: the unit header and its payload messages")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.trade_match_id = ProtoField.new("Trade Match Id", "lseg.millennium.level2replay.mitch.v11.9.tradematchid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the trade.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.trading_status = ProtoField.new("Trading Status", "lseg.millennium.level2replay.mitch.v11.9.tradingstatus", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.underlying = ProtoField.new("Underlying", "lseg.millennium.level2replay.mitch.v11.9.underlying", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_1 = ProtoField.new("Unused 1", "lseg.millennium.level2replay.mitch.v11.9.unused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Unused")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_2 = ProtoField.new("Unused 2", "lseg.millennium.level2replay.mitch.v11.9.unused2", ftypes.UINT8, nil, base.DEC, 0xC0, "Unused")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_4 = ProtoField.new("Unused 4", "lseg.millennium.level2replay.mitch.v11.9.unused4", ftypes.UINT8, nil, base.DEC, 0x0F, "Unused")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_5 = ProtoField.new("Unused 5", "lseg.millennium.level2replay.mitch.v11.9.unused5", ftypes.UINT8, nil, base.DEC, 0x1F, "Unused")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_6 = ProtoField.new("Unused 6", "lseg.millennium.level2replay.mitch.v11.9.unused6", ftypes.UINT64, nil, base.DEC, 0xFC, "Unused")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_8 = ProtoField.new("Unused 8", "lseg.millennium.level2replay.mitch.v11.9.unused8", ftypes.UINT8, nil, base.DEC, 0xFF, "Unused")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.username = ProtoField.new("Username", "lseg.millennium.level2replay.mitch.v11.9.username", ftypes.STRING, nil, nil, nil, "CompID assigned to the client.")

-- Lseg Millennium Level2Replay Mitch 11.9 Framing
omi_lseg_millennium_level2replay_mitch_v11_9.fields.message = ProtoField.new("Message", "lseg.millennium.level2replay.mitch.v11.9.message", ftypes.STRING)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_header = ProtoField.new("Message Header", "lseg.millennium.level2replay.mitch.v11.9.messageheader", ftypes.STRING, nil, nil, nil, "Mitch Tcp Message Header")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.packet = ProtoField.new("Packet", "lseg.millennium.level2replay.mitch.v11.9.packet", ftypes.STRING, nil, nil, nil, "Mitch Tcp Packet")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.unit_header = ProtoField.new("Unit Header", "lseg.millennium.level2replay.mitch.v11.9.unitheader", ftypes.STRING)

-- Lseg Millennium Level2Replay 11.9 Application Messages
omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_attributed_order_message = ProtoField.new("Add Attributed Order Message", "lseg.millennium.level2replay.mitch.v11.9.addattributedordermessage", ftypes.STRING, nil, nil, nil, "Indicates that a named order is added to the order book.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_order_message = ProtoField.new("Add Order Message", "lseg.millennium.level2replay.mitch.v11.9.addordermessage", ftypes.STRING, nil, nil, nil, "Sent to indicate that an anonymous limit or market order is added to the order book.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.auction_info_message = ProtoField.new("Auction Info Message", "lseg.millennium.level2replay.mitch.v11.9.auctioninfomessage", ftypes.STRING, nil, nil, nil, "9 Used to disseminate the indicative auction price and the tradable quantity and imbalance at this price.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "lseg.millennium.level2replay.mitch.v11.9.auctiontrademessage", ftypes.STRING, nil, nil, nil, "Sent to report details of an auction")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.login_request_message = ProtoField.new("Login Request Message", "lseg.millennium.level2replay.mitch.v11.9.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to log in to the replay channel.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.login_response_message = ProtoField.new("Login Response Message", "lseg.millennium.level2replay.mitch.v11.9.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to accept or reject a login request.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.logout_request_message = ProtoField.new("Logout Request Message", "lseg.millennium.level2replay.mitch.v11.9.logoutrequestmessage", ftypes.BYTES, nil, nil, nil, "Used by the client to log out of the replay channel.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "lseg.millennium.level2replay.mitch.v11.9.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct recipients to remove all orders from the order book for the specified instrument.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "lseg.millennium.level2replay.mitch.v11.9.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate that the remainder of a displayed order is cancelled.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_executed_message = ProtoField.new("Order Executed Message", "lseg.millennium.level2replay.mitch.v11.9.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Indicates that the displayed portion of an order is fully or partially filled at its displayed price.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_executed_with_price_size_message = ProtoField.new("Order Executed With Price Size Message", "lseg.millennium.level2replay.mitch.v11.9.orderexecutedwithpricesizemessage", ftypes.STRING, nil, nil, nil, "Sent if a displayed order is fully or partially filled at a price that is different from its displayed price.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_modified_message = ProtoField.new("Order Modified Message", "lseg.millennium.level2replay.mitch.v11.9.ordermodifiedmessage", ftypes.STRING, nil, nil, nil, "Indicates that the displayed quantity or price of a displayed order has been updated.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.replay_request_message = ProtoField.new("Replay Request Message", "lseg.millennium.level2replay.mitch.v11.9.replayrequestmessage", ftypes.STRING, nil, nil, nil, "Used by the client to request the retransmission of messages published on the multicast channel.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.replay_response_message = ProtoField.new("Replay Response Message", "lseg.millennium.level2replay.mitch.v11.9.replayresponsemessage", ftypes.STRING, nil, nil, nil, "Used by the server to accept or reject a replay request.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.statistics_message = ProtoField.new("Statistics Message", "lseg.millennium.level2replay.mitch.v11.9.statisticsmessage", ftypes.STRING, nil, nil, nil, "Used to disseminate official Opening and Closing prices")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_directory_message = ProtoField.new("Symbol Directory Message", "lseg.millennium.level2replay.mitch.v11.9.symboldirectorymessage", ftypes.STRING, nil, nil, nil, "Used to disseminate information (symbol, segment, ISIN, underlying, etc.) on each instrument")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_status_message = ProtoField.new("Symbol Status Message", "lseg.millennium.level2replay.mitch.v11.9.symbolstatusmessage", ftypes.STRING, nil, nil, nil, "Indicates the trading session (pre-opening, regular trading, etc.) that currently applies to an instrument.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.system_event_message = ProtoField.new("System Event Message", "lseg.millennium.level2replay.mitch.v11.9.systemeventmessage", ftypes.STRING, nil, nil, nil, "Sent to indicate the start and end of the day.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.time_message = ProtoField.new("Time Message", "lseg.millennium.level2replay.mitch.v11.9.timemessage", ftypes.STRING, nil, nil, nil, "Sent by the server for every second for which at least one application message is generated.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.top_of_book_message = ProtoField.new("Top Of Book Message", "lseg.millennium.level2replay.mitch.v11.9.topofbookmessage", ftypes.STRING, nil, nil, nil, "Used to disseminate top of book changes when the instrument is in a scheduled level 1 only auction.")
omi_lseg_millennium_level2replay_mitch_v11_9.fields.trade_message = ProtoField.new("Trade Message", "lseg.millennium.level2replay.mitch.v11.9.trademessage", ftypes.STRING, nil, nil, nil, "Sent if a non-display order is fully or partially filled.")

-- Lseg Millennium Level2Replay Mitch 11.9 Generated Fields
omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_index = ProtoField.new("Message Index", "lseg.millennium.level2replay.mitch.v11.9.messageindex", ftypes.UINT16)
omi_lseg_millennium_level2replay_mitch_v11_9.fields.timestamp = ProtoField.new("Timestamp", "lseg.millennium.level2replay.mitch.v11.9.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_millennium_level2replay_mitch_v11_9.experts.undecoded = ProtoExpert.new("lseg.millennium.level2replay.mitch.v11.9.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_millennium_level2replay_mitch_v11_9.experts.trailing_bytes = ProtoExpert.new("lseg.millennium.level2replay.mitch.v11.9.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_millennium_level2replay_mitch_v11_9.experts.length_too_small = ProtoExpert.new("lseg.millennium.level2replay.mitch.v11.9.lengthtoosmall", "Length too small to reach the end of its Unit Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_millennium_level2replay_mitch_v11_9.experts.message_length_too_small = ProtoExpert.new("lseg.millennium.level2replay.mitch.v11.9.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_millennium_level2replay_mitch_v11_9.experts.uncounted = ProtoExpert.new("lseg.millennium.level2replay.mitch.v11.9.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Lseg Millennium Level2Replay Mitch 11.9 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_millennium_level2replay_mitch_v11_9.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg Millennium Level2Replay Mitch 11.9 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Lseg Millennium Level2Replay Mitch 11.9 Show Options
omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lseg_millennium_level2replay_mitch_v11_9.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_millennium_level2replay_mitch_v11_9.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_application_messages then
    show.application_messages = omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_headers then
    show.headers = omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_headers
  end
  if show.padding ~= omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_padding then
    show.padding = omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_padding
  end
  if show.structs ~= omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_structs then
    show.structs = omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_indexes then
    show.indexes = omi_lseg_millennium_level2replay_mitch_v11_9.prefs.show_indexes
  end
  if lseg_millennium_level2replay_mitch_v11_9.timestamp_format ~= omi_lseg_millennium_level2replay_mitch_v11_9.prefs.timestamp_format then
    lseg_millennium_level2replay_mitch_v11_9.timestamp_format = omi_lseg_millennium_level2replay_mitch_v11_9.prefs.timestamp_format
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
lseg_millennium_level2replay_mitch_v11_9.conversation = {}
lseg_millennium_level2replay_mitch_v11_9.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
lseg_millennium_level2replay_mitch_v11_9.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
lseg_millennium_level2replay_mitch_v11_9.conversation.data = function(packet)
  local key = lseg_millennium_level2replay_mitch_v11_9.conversation.key(packet)
  local data = lseg_millennium_level2replay_mitch_v11_9.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    lseg_millennium_level2replay_mitch_v11_9.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
lseg_millennium_level2replay_mitch_v11_9.conversation.current = nil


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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Lseg Millennium Level2Replay Mitch 11.9 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Attribution: Identity of firm that submitted the order.

lseg_millennium_level2replay_mitch_v11_9.attribution = {}

-- Size: Attribution
lseg_millennium_level2replay_mitch_v11_9.attribution.size = 11

-- Display: Attribution
lseg_millennium_level2replay_mitch_v11_9.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
lseg_millennium_level2replay_mitch_v11_9.attribution.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

lseg_millennium_level2replay_mitch_v11_9.auction_type = {}

-- Size: Auction Type
lseg_millennium_level2replay_mitch_v11_9.auction_type.size = 1

-- Parse: Auction Type
lseg_millennium_level2replay_mitch_v11_9.auction_type.parse = TvbRange.string

-- Display: Auction Type
lseg_millennium_level2replay_mitch_v11_9.auction_type.labels = {
  ["C"] = "Auction Type: Closing Auction (C)",
  ["O"] = "Auction Type: Opening Auction (O)",
  ["A"] = "Auction Type: Aesp (A)",
  ["B"] = "Auction Type: Edsp (B)",
  ["E"] = "Auction Type: Resume Auction (E)",
  ["F"] = "Auction Type: Periodic Auction (F)",
  ["G"] = "Auction Type: Scheduled Level 1 Only Auction (G)",
}

lseg_millennium_level2replay_mitch_v11_9.auction_type.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
lseg_millennium_level2replay_mitch_v11_9.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.auction_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.auction_type.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book Type

lseg_millennium_level2replay_mitch_v11_9.book_type = {}

-- Size: Book Type
lseg_millennium_level2replay_mitch_v11_9.book_type.size = 1

-- Parse: Book Type
lseg_millennium_level2replay_mitch_v11_9.book_type.parse = TvbRange.uint

-- Display: Book Type
lseg_millennium_level2replay_mitch_v11_9.book_type.labels = {
  [1] = "Book Type: On Book (1)",
  [2] = "Book Type: Off Book (2)",
  [3] = "Book Type: Private Rfq (3)",
}

lseg_millennium_level2replay_mitch_v11_9.book_type.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
lseg_millennium_level2replay_mitch_v11_9.book_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.book_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.book_type.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Limit Price: Best bid price. Will contain zero if there are no visible limit orders on the
-- buy side

lseg_millennium_level2replay_mitch_v11_9.buy_limit_price = {}

-- Size: Buy Limit Price
lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.size = 8

-- Parse: Buy Limit Price
lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.parse = TvbRange.le_int64

-- Display: Buy Limit Price
lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.display = function(value)
  return "Buy Limit Price: "..value
end

-- Translate: Buy Limit Price
lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Buy Limit Price
lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.parse(range)
  local value = lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.translate(raw)
  local display = lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.buy_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Limit Size: Cumulative visible size at best bid price. Will contain zero if there are no
-- visible limit orders on the buy side

lseg_millennium_level2replay_mitch_v11_9.buy_limit_size = {}

-- Size: Buy Limit Size
lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.size = 4

-- Parse: Buy Limit Size
lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.parse = TvbRange.le_uint

-- Display: Buy Limit Size
lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.display = function(value)
  return "Buy Limit Size: "..value
end

-- Dissect: Buy Limit Size
lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.buy_limit_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count: Number of messages to be resent.

lseg_millennium_level2replay_mitch_v11_9.count = {}

-- Size: Count
lseg_millennium_level2replay_mitch_v11_9.count.size = 2

-- Parse: Count
lseg_millennium_level2replay_mitch_v11_9.count.parse = TvbRange.le_uint

-- Display: Count
lseg_millennium_level2replay_mitch_v11_9.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
lseg_millennium_level2replay_mitch_v11_9.count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.count.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.count.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: The type of the Cross/BTF Order.

lseg_millennium_level2replay_mitch_v11_9.cross_type = {}

-- Size: Cross Type
lseg_millennium_level2replay_mitch_v11_9.cross_type.size = 1

-- Parse: Cross Type
lseg_millennium_level2replay_mitch_v11_9.cross_type.parse = TvbRange.uint

-- Display: Cross Type
lseg_millennium_level2replay_mitch_v11_9.cross_type.display = function(value)
  if value == 5 then
    return "Cross Type: Internal Cross (5)"
  end
  if value == 6 then
    return "Cross Type: Internal Btf (6)"
  end
  if value == 7 then
    return "Cross Type: Committed Cross (7)"
  end
  if value == 8 then
    return "Cross Type: Committed Btf (8)"
  end
  if value == 0 then
    return "Cross Type: No Value"
  end

  return "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
lseg_millennium_level2replay_mitch_v11_9.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.cross_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.cross_type.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: ISO Currency Code

lseg_millennium_level2replay_mitch_v11_9.currency = {}

-- Size: Currency
lseg_millennium_level2replay_mitch_v11_9.currency.size = 3

-- Display: Currency
lseg_millennium_level2replay_mitch_v11_9.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
lseg_millennium_level2replay_mitch_v11_9.currency.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Quantity: Displayed quantity of the order after the execution.

lseg_millennium_level2replay_mitch_v11_9.display_quantity = {}

-- Size: Display Quantity
lseg_millennium_level2replay_mitch_v11_9.display_quantity.size = 4

-- Parse: Display Quantity
lseg_millennium_level2replay_mitch_v11_9.display_quantity.parse = TvbRange.le_uint

-- Display: Display Quantity
lseg_millennium_level2replay_mitch_v11_9.display_quantity.display = function(value)
  return "Display Quantity: "..value
end

-- Dissect: Display Quantity
lseg_millennium_level2replay_mitch_v11_9.display_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.display_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.display_quantity.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.display_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.display_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

lseg_millennium_level2replay_mitch_v11_9.event_code = {}

-- Size: Event Code
lseg_millennium_level2replay_mitch_v11_9.event_code.size = 1

-- Parse: Event Code
lseg_millennium_level2replay_mitch_v11_9.event_code.parse = TvbRange.string

-- Display: Event Code
lseg_millennium_level2replay_mitch_v11_9.event_code.labels = {
  ["C"] = "Event Code: End Of Day (C)",
  ["O"] = "Event Code: Start Of Day (O)",
}

lseg_millennium_level2replay_mitch_v11_9.event_code.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
lseg_millennium_level2replay_mitch_v11_9.event_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.event_code.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.event_code.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Quantity executed.

lseg_millennium_level2replay_mitch_v11_9.executed_quantity = {}

-- Size: Executed Quantity
lseg_millennium_level2replay_mitch_v11_9.executed_quantity.size = 4

-- Parse: Executed Quantity
lseg_millennium_level2replay_mitch_v11_9.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
lseg_millennium_level2replay_mitch_v11_9.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
lseg_millennium_level2replay_mitch_v11_9.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.executed_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.executed_quantity.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Message: Sequence number of the first message in range to be retransmitted.

lseg_millennium_level2replay_mitch_v11_9.first_message = {}

-- Size: First Message
lseg_millennium_level2replay_mitch_v11_9.first_message.size = 4

-- Parse: First Message
lseg_millennium_level2replay_mitch_v11_9.first_message.parse = TvbRange.le_uint

-- Display: First Message
lseg_millennium_level2replay_mitch_v11_9.first_message.display = function(value)
  return "First Message: "..value
end

-- Dissect: First Message
lseg_millennium_level2replay_mitch_v11_9.first_message.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.first_message.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.first_message.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.first_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.first_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Instrument's symbol.

lseg_millennium_level2replay_mitch_v11_9.instrument_id = {}

-- Size: Instrument Id
lseg_millennium_level2replay_mitch_v11_9.instrument_id.size = 4

-- Parse: Instrument Id
lseg_millennium_level2replay_mitch_v11_9.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
lseg_millennium_level2replay_mitch_v11_9.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.instrument_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.instrument_id.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: Instrument identification number

lseg_millennium_level2replay_mitch_v11_9.isin = {}

-- Size: Isin
lseg_millennium_level2replay_mitch_v11_9.isin.size = 12

-- Display: Isin
lseg_millennium_level2replay_mitch_v11_9.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
lseg_millennium_level2replay_mitch_v11_9.isin.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of the message block including the header and all payload messages

lseg_millennium_level2replay_mitch_v11_9.length = {}

-- Size: Length
lseg_millennium_level2replay_mitch_v11_9.length.size = 2

-- Parse: Length
lseg_millennium_level2replay_mitch_v11_9.length.parse = TvbRange.le_uint

-- Display: Length
lseg_millennium_level2replay_mitch_v11_9.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
lseg_millennium_level2replay_mitch_v11_9.length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.length.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.length.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Status: Status of the login request.

lseg_millennium_level2replay_mitch_v11_9.login_status = {}

-- Size: Login Status
lseg_millennium_level2replay_mitch_v11_9.login_status.size = 1

-- Parse: Login Status
lseg_millennium_level2replay_mitch_v11_9.login_status.parse = TvbRange.string

-- Display: Login Status
lseg_millennium_level2replay_mitch_v11_9.login_status.labels = {
  ["A"] = "Login Status: Login Accepted (A)",
  ["a"] = "Login Status: Comp Id Inactive Locked (a)",
  ["b"] = "Login Status: Login Limit Reached (b)",
  ["c"] = "Login Status: Service Unavailable (c)",
  ["d"] = "Login Status: Concurrent Limit Reached (d)",
  ["e"] = "Login Status: Failed Other (e)",
}

lseg_millennium_level2replay_mitch_v11_9.login_status.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.login_status.labels[value] or "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
lseg_millennium_level2replay_mitch_v11_9.login_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.login_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.login_status.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: Identity of the market data group the replay request relates to.

lseg_millennium_level2replay_mitch_v11_9.market_data_group = {}

-- Size: Market Data Group
lseg_millennium_level2replay_mitch_v11_9.market_data_group.size = 1

-- Parse: Market Data Group
lseg_millennium_level2replay_mitch_v11_9.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
lseg_millennium_level2replay_mitch_v11_9.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
lseg_millennium_level2replay_mitch_v11_9.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.market_data_group.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.market_data_group.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of payload messages that will follow the header

lseg_millennium_level2replay_mitch_v11_9.message_count = {}

-- Size: Message Count
lseg_millennium_level2replay_mitch_v11_9.message_count.size = 1

-- Parse: Message Count
lseg_millennium_level2replay_mitch_v11_9.message_count.parse = TvbRange.uint

-- Display: Message Count
lseg_millennium_level2replay_mitch_v11_9.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
lseg_millennium_level2replay_mitch_v11_9.message_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.message_count.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.message_count.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message including this field

lseg_millennium_level2replay_mitch_v11_9.message_length = {}

-- Size: Message Length
lseg_millennium_level2replay_mitch_v11_9.message_length.size = 1

-- Parse: Message Length
lseg_millennium_level2replay_mitch_v11_9.message_length.parse = TvbRange.uint

-- Display: Message Length
lseg_millennium_level2replay_mitch_v11_9.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_millennium_level2replay_mitch_v11_9.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.message_length.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.message_length.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

lseg_millennium_level2replay_mitch_v11_9.message_type = {}

-- Size: Message Type
lseg_millennium_level2replay_mitch_v11_9.message_type.size = 1

-- Parse: Message Type
lseg_millennium_level2replay_mitch_v11_9.message_type.parse = TvbRange.uint

-- Display: Message Type
lseg_millennium_level2replay_mitch_v11_9.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Request Message (0x01)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x03 then
    return "Message Type: Replay Request Message (0x03)"
  end
  if value == 0x04 then
    return "Message Type: Replay Response Message (0x04)"
  end
  if value == 0x05 then
    return "Message Type: Logout Request Message (0x05)"
  end
  if value == 0x54 then
    return "Message Type: Time Message (0x54)"
  end
  if value == 0x53 then
    return "Message Type: System Event Message (0x53)"
  end
  if value == 0x52 then
    return "Message Type: Symbol Directory Message (0x52)"
  end
  if value == 0x48 then
    return "Message Type: Symbol Status Message (0x48)"
  end
  if value == 0x41 then
    return "Message Type: Add Order Message (0x41)"
  end
  if value == 0x46 then
    return "Message Type: Add Attributed Order Message (0x46)"
  end
  if value == 0x44 then
    return "Message Type: Order Deleted Message (0x44)"
  end
  if value == 0x55 then
    return "Message Type: Order Modified Message (0x55)"
  end
  if value == 0x79 then
    return "Message Type: Order Book Clear Message (0x79)"
  end
  if value == 0x45 then
    return "Message Type: Order Executed Message (0x45)"
  end
  if value == 0x43 then
    return "Message Type: Order Executed With Price Size Message (0x43)"
  end
  if value == 0x50 then
    return "Message Type: Trade Message (0x50)"
  end
  if value == 0x51 then
    return "Message Type: Auction Trade Message (0x51)"
  end
  if value == 0x49 then
    return "Message Type: Auction Info Message (0x49)"
  end
  if value == 0x77 then
    return "Message Type: Statistics Message (0x77)"
  end
  if value == 0x71 then
    return "Message Type: Top Of Book Message (0x71)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
lseg_millennium_level2replay_mitch_v11_9.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.message_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.message_type.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanosecond: Nanoseconds since last message, accurate to the nearest microsecond.

lseg_millennium_level2replay_mitch_v11_9.nanosecond = {}

-- Size: Nanosecond
lseg_millennium_level2replay_mitch_v11_9.nanosecond.size = 4

-- Parse: Nanosecond
lseg_millennium_level2replay_mitch_v11_9.nanosecond.parse = TvbRange.le_uint

-- Display: Nanosecond
lseg_millennium_level2replay_mitch_v11_9.nanosecond.display = function(value)
  return "Nanosecond: "..value
end

-- Dissect: Nanosecond
lseg_millennium_level2replay_mitch_v11_9.nanosecond.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.nanosecond.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.nanosecond.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.nanosecond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.nanosecond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New End Time: New time the session will end. Will only be stamped if the session change was not
-- in the original schedule e.g. AESP auction call or unscheduled session.

lseg_millennium_level2replay_mitch_v11_9.new_end_time = {}

-- Size: New End Time
lseg_millennium_level2replay_mitch_v11_9.new_end_time.size = 8

-- Parse: New End Time
lseg_millennium_level2replay_mitch_v11_9.new_end_time.parse = TvbRange.string

-- Display: New End Time
lseg_millennium_level2replay_mitch_v11_9.new_end_time.display = function(value)
  return "New End Time: "..value
end

-- Dissect: New End Time
lseg_millennium_level2replay_mitch_v11_9.new_end_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.new_end_time.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.new_end_time.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.new_end_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.new_end_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Price: New limit price of the order.

lseg_millennium_level2replay_mitch_v11_9.new_price = {}

-- Size: New Price
lseg_millennium_level2replay_mitch_v11_9.new_price.size = 8

-- Parse: New Price
lseg_millennium_level2replay_mitch_v11_9.new_price.parse = TvbRange.le_int64

-- Display: New Price
lseg_millennium_level2replay_mitch_v11_9.new_price.display = function(value)
  return "New Price: "..value
end

-- Translate: New Price
lseg_millennium_level2replay_mitch_v11_9.new_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: New Price
lseg_millennium_level2replay_mitch_v11_9.new_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.new_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_level2replay_mitch_v11_9.new_price.parse(range)
  local value = lseg_millennium_level2replay_mitch_v11_9.new_price.translate(raw)
  local display = lseg_millennium_level2replay_mitch_v11_9.new_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.new_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Quantity: New displayed quantity of the order.

lseg_millennium_level2replay_mitch_v11_9.new_quantity = {}

-- Size: New Quantity
lseg_millennium_level2replay_mitch_v11_9.new_quantity.size = 4

-- Parse: New Quantity
lseg_millennium_level2replay_mitch_v11_9.new_quantity.parse = TvbRange.le_uint

-- Display: New Quantity
lseg_millennium_level2replay_mitch_v11_9.new_quantity.display = function(value)
  return "New Quantity: "..value
end

-- Dissect: New Quantity
lseg_millennium_level2replay_mitch_v11_9.new_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.new_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.new_quantity.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.new_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.new_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Price Indicator

lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator = {}

-- Size: Open Close Price Indicator
lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.size = 1

-- Parse: Open Close Price Indicator
lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.parse = TvbRange.string

-- Display: Open Close Price Indicator
lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.labels = {
  ["A"] = "Open Close Price Indicator: Ut (A)",
  ["B"] = "Open Close Price Indicator: At (B)",
  ["C"] = "Open Close Price Indicator: Mid Of Bbo (C)",
  ["D"] = "Open Close Price Indicator: Last At (D)",
  ["E"] = "Open Close Price Indicator: Last Ut (E)",
  ["F"] = "Open Close Price Indicator: Manual (F)",
  ["I"] = "Open Close Price Indicator: Derived From Previous Close (I)",
}

lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.labels[value] or "Open Close Price Indicator: Unknown("..value..")"
end

-- Dissect: Open Close Price Indicator
lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.open_close_price_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Unique identifier of the order.

lseg_millennium_level2replay_mitch_v11_9.order_id = {}

-- Size: Order Id
lseg_millennium_level2replay_mitch_v11_9.order_id.size = 8

-- Parse: Order Id
lseg_millennium_level2replay_mitch_v11_9.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
lseg_millennium_level2replay_mitch_v11_9.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
lseg_millennium_level2replay_mitch_v11_9.order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.order_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.order_id.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Quantity: Quantity that will be matched at the indicative price.

lseg_millennium_level2replay_mitch_v11_9.paired_quantity = {}

-- Size: Paired Quantity
lseg_millennium_level2replay_mitch_v11_9.paired_quantity.size = 4

-- Parse: Paired Quantity
lseg_millennium_level2replay_mitch_v11_9.paired_quantity.parse = TvbRange.le_uint

-- Display: Paired Quantity
lseg_millennium_level2replay_mitch_v11_9.paired_quantity.display = function(value)
  return "Paired Quantity: "..value
end

-- Dissect: Paired Quantity
lseg_millennium_level2replay_mitch_v11_9.paired_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.paired_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.paired_quantity.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.paired_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.paired_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password assigned to the CompID.

lseg_millennium_level2replay_mitch_v11_9.password = {}

-- Size: Password
lseg_millennium_level2replay_mitch_v11_9.password.size = 10

-- Display: Password
lseg_millennium_level2replay_mitch_v11_9.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
lseg_millennium_level2replay_mitch_v11_9.password.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Close Price: Previous Close Price of instrument

lseg_millennium_level2replay_mitch_v11_9.previous_close_price = {}

-- Size: Previous Close Price
lseg_millennium_level2replay_mitch_v11_9.previous_close_price.size = 8

-- Parse: Previous Close Price
lseg_millennium_level2replay_mitch_v11_9.previous_close_price.parse = TvbRange.le_int64

-- Display: Previous Close Price
lseg_millennium_level2replay_mitch_v11_9.previous_close_price.display = function(value)
  return "Previous Close Price: "..value
end

-- Translate: Previous Close Price
lseg_millennium_level2replay_mitch_v11_9.previous_close_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Previous Close Price
lseg_millennium_level2replay_mitch_v11_9.previous_close_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.previous_close_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_level2replay_mitch_v11_9.previous_close_price.parse(range)
  local value = lseg_millennium_level2replay_mitch_v11_9.previous_close_price.translate(raw)
  local display = lseg_millennium_level2replay_mitch_v11_9.previous_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.previous_close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price of the order.

lseg_millennium_level2replay_mitch_v11_9.price = {}

-- Size: Price
lseg_millennium_level2replay_mitch_v11_9.price.size = 8

-- Parse: Price
lseg_millennium_level2replay_mitch_v11_9.price.parse = TvbRange.le_int64

-- Display: Price
lseg_millennium_level2replay_mitch_v11_9.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
lseg_millennium_level2replay_mitch_v11_9.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
lseg_millennium_level2replay_mitch_v11_9.price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_level2replay_mitch_v11_9.price.parse(range)
  local value = lseg_millennium_level2replay_mitch_v11_9.price.translate(raw)
  local display = lseg_millennium_level2replay_mitch_v11_9.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable

lseg_millennium_level2replay_mitch_v11_9.printable = {}

-- Size: Printable
lseg_millennium_level2replay_mitch_v11_9.printable.size = 1

-- Parse: Printable
lseg_millennium_level2replay_mitch_v11_9.printable.parse = TvbRange.string

-- Display: Printable
lseg_millennium_level2replay_mitch_v11_9.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

lseg_millennium_level2replay_mitch_v11_9.printable.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
lseg_millennium_level2replay_mitch_v11_9.printable.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.printable.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.printable.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Displayed quantity of the order.

lseg_millennium_level2replay_mitch_v11_9.quantity = {}

-- Size: Quantity
lseg_millennium_level2replay_mitch_v11_9.quantity.size = 4

-- Parse: Quantity
lseg_millennium_level2replay_mitch_v11_9.quantity.parse = TvbRange.le_uint

-- Display: Quantity
lseg_millennium_level2replay_mitch_v11_9.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
lseg_millennium_level2replay_mitch_v11_9.quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.quantity.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reason for the manual session change or the trading halt.

lseg_millennium_level2replay_mitch_v11_9.reason = {}

-- Size: Reason
lseg_millennium_level2replay_mitch_v11_9.reason.size = 4

-- Display: Reason
lseg_millennium_level2replay_mitch_v11_9.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
lseg_millennium_level2replay_mitch_v11_9.reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replay Status: Status of the replay request.

lseg_millennium_level2replay_mitch_v11_9.replay_status = {}

-- Size: Replay Status
lseg_millennium_level2replay_mitch_v11_9.replay_status.size = 1

-- Parse: Replay Status
lseg_millennium_level2replay_mitch_v11_9.replay_status.parse = TvbRange.string

-- Display: Replay Status
lseg_millennium_level2replay_mitch_v11_9.replay_status.labels = {
  ["A"] = "Replay Status: Request Accepted (A)",
  ["D"] = "Replay Status: Request Limit Reached (D)",
  ["I"] = "Replay Status: Invalid Market Data Group (I)",
  ["O"] = "Replay Status: Out Of Range (O)",
  ["U"] = "Replay Status: Replay Unavailable (U)",
  ["d"] = "Replay Status: Unsupported Message Type (d)",
  ["e"] = "Replay Status: Failed Other (e)",
  ["c"] = "Replay Status: Concurrent Limit Reached (c)",
}

lseg_millennium_level2replay_mitch_v11_9.replay_status.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.replay_status.labels[value] or "Replay Status: Unknown("..value..")"
end

-- Dissect: Replay Status
lseg_millennium_level2replay_mitch_v11_9.replay_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.replay_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.replay_status.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.replay_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.replay_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved field

lseg_millennium_level2replay_mitch_v11_9.reserved_1 = {}

-- Size: Reserved 1
lseg_millennium_level2replay_mitch_v11_9.reserved_1.size = 1

-- Parse: Reserved 1
lseg_millennium_level2replay_mitch_v11_9.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
lseg_millennium_level2replay_mitch_v11_9.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
lseg_millennium_level2replay_mitch_v11_9.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.reserved_1.parse(range):tohex(false, " ")
  local display = lseg_millennium_level2replay_mitch_v11_9.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 10: Reserved field

lseg_millennium_level2replay_mitch_v11_9.reserved_10 = {}

-- Size: Reserved 10
lseg_millennium_level2replay_mitch_v11_9.reserved_10.size = 10

-- Parse: Reserved 10
lseg_millennium_level2replay_mitch_v11_9.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
lseg_millennium_level2replay_mitch_v11_9.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
lseg_millennium_level2replay_mitch_v11_9.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.reserved_10.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.reserved_10.parse(range):tohex(false, " ")
  local display = lseg_millennium_level2replay_mitch_v11_9.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved field

lseg_millennium_level2replay_mitch_v11_9.reserved_4 = {}

-- Size: Reserved 4
lseg_millennium_level2replay_mitch_v11_9.reserved_4.size = 4

-- Parse: Reserved 4
lseg_millennium_level2replay_mitch_v11_9.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
lseg_millennium_level2replay_mitch_v11_9.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
lseg_millennium_level2replay_mitch_v11_9.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.reserved_4.parse(range):tohex(false, " ")
  local display = lseg_millennium_level2replay_mitch_v11_9.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved A: Reserved field

lseg_millennium_level2replay_mitch_v11_9.reserved_a = {}

-- Size: Reserved A
lseg_millennium_level2replay_mitch_v11_9.reserved_a.size = 1

-- Parse: Reserved A
lseg_millennium_level2replay_mitch_v11_9.reserved_a.parse = TvbRange.bytes

-- Display: Reserved A
lseg_millennium_level2replay_mitch_v11_9.reserved_a.display = function(value)
  return "Reserved A: "..value
end

-- Dissect: Reserved A
lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.reserved_a.parse(range):tohex(false, " ")
  local display = lseg_millennium_level2replay_mitch_v11_9.reserved_a.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_a, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved B: Reserved field

lseg_millennium_level2replay_mitch_v11_9.reserved_b = {}

-- Size: Reserved B
lseg_millennium_level2replay_mitch_v11_9.reserved_b.size = 1

-- Parse: Reserved B
lseg_millennium_level2replay_mitch_v11_9.reserved_b.parse = TvbRange.bytes

-- Display: Reserved B
lseg_millennium_level2replay_mitch_v11_9.reserved_b.display = function(value)
  return "Reserved B: "..value
end

-- Dissect: Reserved B
lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.reserved_b.parse(range):tohex(false, " ")
  local display = lseg_millennium_level2replay_mitch_v11_9.reserved_b.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_b, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved Byte: Reserved field

lseg_millennium_level2replay_mitch_v11_9.reserved_byte = {}

-- Size: Reserved Byte
lseg_millennium_level2replay_mitch_v11_9.reserved_byte.size = 1

-- Parse: Reserved Byte
lseg_millennium_level2replay_mitch_v11_9.reserved_byte.parse = TvbRange.bytes

-- Display: Reserved Byte
lseg_millennium_level2replay_mitch_v11_9.reserved_byte.display = function(value)
  return "Reserved Byte: "..value
end

-- Dissect: Reserved Byte
lseg_millennium_level2replay_mitch_v11_9.reserved_byte.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.reserved_byte.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.reserved_byte.parse(range):tohex(false, " ")
  local display = lseg_millennium_level2replay_mitch_v11_9.reserved_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.reserved_byte, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds since midnight. Midnight will be in terms of the local time for the
-- server (i.e. not UTC).

lseg_millennium_level2replay_mitch_v11_9.seconds = {}

-- Size: Seconds
lseg_millennium_level2replay_mitch_v11_9.seconds.size = 4

-- Parse: Seconds
lseg_millennium_level2replay_mitch_v11_9.seconds.parse = TvbRange.le_uint

-- Store: Seconds
lseg_millennium_level2replay_mitch_v11_9.seconds.current = nil

-- Generated: Seconds
lseg_millennium_level2replay_mitch_v11_9.seconds.generated = function(value, range, packet, parent)
  local display = lseg_millennium_level2replay_mitch_v11_9.seconds.display(value)
  local seconds = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.seconds, range, value, display)
  tree.set_generated(seconds)
end

-- Display: Seconds
lseg_millennium_level2replay_mitch_v11_9.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
lseg_millennium_level2replay_mitch_v11_9.seconds.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.seconds.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.seconds.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sedol: Instrument identification number

lseg_millennium_level2replay_mitch_v11_9.sedol = {}

-- Size: Sedol
lseg_millennium_level2replay_mitch_v11_9.sedol.size = 12

-- Display: Sedol
lseg_millennium_level2replay_mitch_v11_9.sedol.display = function(value)
  return "Sedol: "..value
end

-- Dissect: Sedol
lseg_millennium_level2replay_mitch_v11_9.sedol.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.sedol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.sedol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.sedol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Segment: Segment the instrument is assigned to.

lseg_millennium_level2replay_mitch_v11_9.segment = {}

-- Size: Segment
lseg_millennium_level2replay_mitch_v11_9.segment.size = 6

-- Display: Segment
lseg_millennium_level2replay_mitch_v11_9.segment.display = function(value)
  return "Segment: "..value
end

-- Dissect: Segment
lseg_millennium_level2replay_mitch_v11_9.segment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.segment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Limit Price: Best offer price. Will contain zero if there are no visible limit orders on the
-- sell side

lseg_millennium_level2replay_mitch_v11_9.sell_limit_price = {}

-- Size: Sell Limit Price
lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.size = 8

-- Parse: Sell Limit Price
lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.parse = TvbRange.le_int64

-- Display: Sell Limit Price
lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.display = function(value)
  return "Sell Limit Price: "..value
end

-- Translate: Sell Limit Price
lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Sell Limit Price
lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.parse(range)
  local value = lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.translate(raw)
  local display = lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.sell_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Limit Size: Cumulative visible size at best offer price. Will contain zero if there are no
-- visible limit orders on the sell side

lseg_millennium_level2replay_mitch_v11_9.sell_limit_size = {}

-- Size: Sell Limit Size
lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.size = 4

-- Parse: Sell Limit Size
lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.parse = TvbRange.le_uint

-- Display: Sell Limit Size
lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.display = function(value)
  return "Sell Limit Size: "..value
end

-- Dissect: Sell Limit Size
lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.sell_limit_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first payload message

lseg_millennium_level2replay_mitch_v11_9.sequence_number = {}

-- Size: Sequence Number
lseg_millennium_level2replay_mitch_v11_9.sequence_number.size = 4

-- Parse: Sequence Number
lseg_millennium_level2replay_mitch_v11_9.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
lseg_millennium_level2replay_mitch_v11_9.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_millennium_level2replay_mitch_v11_9.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.sequence_number.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Change Reason

lseg_millennium_level2replay_mitch_v11_9.session_change_reason = {}

-- Size: Session Change Reason
lseg_millennium_level2replay_mitch_v11_9.session_change_reason.size = 1

-- Parse: Session Change Reason
lseg_millennium_level2replay_mitch_v11_9.session_change_reason.parse = TvbRange.uint

-- Display: Session Change Reason
lseg_millennium_level2replay_mitch_v11_9.session_change_reason.labels = {
  [0] = "Session Change Reason: Scheduled Transition (0)",
  [1] = "Session Change Reason: Extended By Market Ops (1)",
  [2] = "Session Change Reason: Shortened By Market Ops (2)",
  [3] = "Session Change Reason: Market Order Imbalance (3)",
  [4] = "Session Change Reason: Price Outside Range (4)",
  [9] = "Session Change Reason: Unavailable Recovery Service Only (9)",
}

lseg_millennium_level2replay_mitch_v11_9.session_change_reason.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.session_change_reason.labels[value] or "Session Change Reason: Unknown("..value..")"
end

-- Dissect: Session Change Reason
lseg_millennium_level2replay_mitch_v11_9.session_change_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.session_change_reason.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.session_change_reason.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.session_change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.session_change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

lseg_millennium_level2replay_mitch_v11_9.side = {}

-- Size: Side
lseg_millennium_level2replay_mitch_v11_9.side.size = 1

-- Parse: Side
lseg_millennium_level2replay_mitch_v11_9.side.parse = TvbRange.string

-- Display: Side
lseg_millennium_level2replay_mitch_v11_9.side.labels = {
  ["B"] = "Side: Buy Order (B)",
  ["S"] = "Side: Sell Order (S)",
}

lseg_millennium_level2replay_mitch_v11_9.side.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
lseg_millennium_level2replay_mitch_v11_9.side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.side.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.side.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Type

lseg_millennium_level2replay_mitch_v11_9.statistic_type = {}

-- Size: Statistic Type
lseg_millennium_level2replay_mitch_v11_9.statistic_type.size = 1

-- Parse: Statistic Type
lseg_millennium_level2replay_mitch_v11_9.statistic_type.parse = TvbRange.string

-- Display: Statistic Type
lseg_millennium_level2replay_mitch_v11_9.statistic_type.labels = {
  ["O"] = "Statistic Type: Opening Price (O)",
  ["C"] = "Statistic Type: Closing Price (C)",
}

lseg_millennium_level2replay_mitch_v11_9.statistic_type.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.statistic_type.labels[value] or "Statistic Type: Unknown("..value..")"
end

-- Dissect: Statistic Type
lseg_millennium_level2replay_mitch_v11_9.statistic_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.statistic_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.statistic_type.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.statistic_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.statistic_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Book

lseg_millennium_level2replay_mitch_v11_9.sub_book = {}

-- Size: Sub Book
lseg_millennium_level2replay_mitch_v11_9.sub_book.size = 1

-- Parse: Sub Book
lseg_millennium_level2replay_mitch_v11_9.sub_book.parse = TvbRange.uint

-- Display: Sub Book
lseg_millennium_level2replay_mitch_v11_9.sub_book.labels = {
  [0] = "Sub Book: Regular Trades (0)",
  [11] = "Sub Book: Rfq Trades (11)",
}

lseg_millennium_level2replay_mitch_v11_9.sub_book.display = function(value)
  return lseg_millennium_level2replay_mitch_v11_9.sub_book.labels[value] or "Sub Book: Unknown("..value..")"
end

-- Dissect: Sub Book
lseg_millennium_level2replay_mitch_v11_9.sub_book.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.sub_book.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.sub_book.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.sub_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.sub_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Status: This field will contain a space if the instrument is active.

lseg_millennium_level2replay_mitch_v11_9.symbol_status = {}

-- Size: Symbol Status
lseg_millennium_level2replay_mitch_v11_9.symbol_status.size = 1

-- Parse: Symbol Status
lseg_millennium_level2replay_mitch_v11_9.symbol_status.parse = TvbRange.string

-- Display: Symbol Status
lseg_millennium_level2replay_mitch_v11_9.symbol_status.display = function(value)
  if value == " " then
    return "Symbol Status: Active (<whitespace>)"
  end
  if value == "S" then
    return "Symbol Status: Suspended (S)"
  end
  if value == "a" then
    return "Symbol Status: Inactive (a)"
  end
  if value == "H" then
    return "Symbol Status: Halt (H)"
  end

  return "Symbol Status: Unknown("..value..")"
end

-- Dissect: Symbol Status
lseg_millennium_level2replay_mitch_v11_9.symbol_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.symbol_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.symbol_status.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.symbol_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Match Id: Unique identifier of the trade.

lseg_millennium_level2replay_mitch_v11_9.trade_match_id = {}

-- Size: Trade Match Id
lseg_millennium_level2replay_mitch_v11_9.trade_match_id.size = 8

-- Parse: Trade Match Id
lseg_millennium_level2replay_mitch_v11_9.trade_match_id.parse = TvbRange.le_uint64

-- Display: Trade Match Id
lseg_millennium_level2replay_mitch_v11_9.trade_match_id.display = function(value)
  return "Trade Match Id: "..value
end

-- Dissect: Trade Match Id
lseg_millennium_level2replay_mitch_v11_9.trade_match_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.trade_match_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.trade_match_id.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.trade_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.trade_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

lseg_millennium_level2replay_mitch_v11_9.trading_status = {}

-- Size: Trading Status
lseg_millennium_level2replay_mitch_v11_9.trading_status.size = 1

-- Parse: Trading Status
lseg_millennium_level2replay_mitch_v11_9.trading_status.parse = TvbRange.string

-- Display: Trading Status
lseg_millennium_level2replay_mitch_v11_9.trading_status.display = function(value)
  if value == " " then
    return "Trading Status: Active (<whitespace>)"
  end
  if value == "H" then
    return "Trading Status: Halt (H)"
  end
  if value == "T" then
    return "Trading Status: Regular Trading Start Of Trade Reporting (T)"
  end
  if value == "a" then
    return "Trading Status: Opening First Auction Call (a)"
  end
  if value == "b" then
    return "Trading Status: Post Close (b)"
  end
  if value == "c" then
    return "Trading Status: Market Close System Shutdown (c)"
  end
  if value == "d" then
    return "Trading Status: Closing Auction Call (d)"
  end
  if value == "e" then
    return "Trading Status: Aesp Auction Call (e)"
  end
  if value == "f" then
    return "Trading Status: Resume Auction Call (f)"
  end
  if value == "l" then
    return "Trading Status: Pause (l)"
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
  if value == "t" then
    return "Trading Status: End Trade Reporting (t)"
  end
  if value == "w" then
    return "Trading Status: No Active Session (w)"
  end
  if value == "x" then
    return "Trading Status: End Of Post Close (x)"
  end
  if value == "u" then
    return "Trading Status: Closing Price Crossing (u)"
  end
  if value == "G" then
    return "Trading Status: Scheduled Level 1 Only Auction (G)"
  end

  return "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
lseg_millennium_level2replay_mitch_v11_9.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.trading_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_level2replay_mitch_v11_9.trading_status.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Reserved for future use

lseg_millennium_level2replay_mitch_v11_9.underlying = {}

-- Size: Underlying
lseg_millennium_level2replay_mitch_v11_9.underlying.size = 6

-- Display: Underlying
lseg_millennium_level2replay_mitch_v11_9.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
lseg_millennium_level2replay_mitch_v11_9.underlying.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: CompID assigned to the client.

lseg_millennium_level2replay_mitch_v11_9.username = {}

-- Size: Username
lseg_millennium_level2replay_mitch_v11_9.username.size = 6

-- Display: Username
lseg_millennium_level2replay_mitch_v11_9.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
lseg_millennium_level2replay_mitch_v11_9.username.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = lseg_millennium_level2replay_mitch_v11_9.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

lseg_millennium_level2replay_mitch_v11_9.timestamp = {}

-- Translate: Timestamp
lseg_millennium_level2replay_mitch_v11_9.timestamp.translate = function(nanosecond, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanosecond
end

-- Display: Timestamp
lseg_millennium_level2replay_mitch_v11_9.timestamp.display = function(nanosecond, stored_seconds, packet)
  -- Raw display mode
  if lseg_millennium_level2replay_mitch_v11_9.timestamp_format == 0 then
    return "Timestamp: "..(stored_seconds * 1000000000 + nanosecond)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanosecond / 1000000000)
  local fraction = nanosecond % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if lseg_millennium_level2replay_mitch_v11_9.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = lseg_millennium_level2replay_mitch_v11_9.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
lseg_millennium_level2replay_mitch_v11_9.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = lseg_millennium_level2replay_mitch_v11_9.nanosecond.size
  local range = buffer(offset, length)
  local nanosecond = range:le_uint()
  local value = lseg_millennium_level2replay_mitch_v11_9.timestamp.translate(nanosecond, stored_seconds)
  local display = lseg_millennium_level2replay_mitch_v11_9.timestamp.display(nanosecond, stored_seconds, packet)
  parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.timestamp, range, value, display)

  lseg_millennium_level2replay_mitch_v11_9.seconds.generated(stored_seconds, range, packet, parent)

  display = lseg_millennium_level2replay_mitch_v11_9.nanosecond.display(nanosecond)
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.nanosecond, range, nanosecond, display)

  return offset + length, value
end

-- Dissect: Timestamp
lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect = function(buffer, offset, packet, parent)
  if lseg_millennium_level2replay_mitch_v11_9.timestamp_format ~= 0 then
    local stored_seconds = lseg_millennium_level2replay_mitch_v11_9.seconds.current

    if stored_seconds ~= nil then
      return lseg_millennium_level2replay_mitch_v11_9.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return lseg_millennium_level2replay_mitch_v11_9.nanosecond.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Lseg Millennium Level2Replay Mitch 11.9
-----------------------------------------------------------------------

-- ***********************************************************************
-- Top Of Book Message: Used to disseminate top of book changes when the instrument is in a
-- scheduled level 1 only auction.

lseg_millennium_level2replay_mitch_v11_9.top_of_book_message = {}

-- Size: Top Of Book Message
lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.size + 
  lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.size + 
  lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.size + 
  lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.size

-- Display: Top Of Book Message
lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book Message
lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Buy Limit Price: Price
  index, buy_limit_price = lseg_millennium_level2replay_mitch_v11_9.buy_limit_price.dissect(buffer, index, packet, parent)

  -- Buy Limit Size: UInt32
  index, buy_limit_size = lseg_millennium_level2replay_mitch_v11_9.buy_limit_size.dissect(buffer, index, packet, parent)

  -- Sell Limit Price: Price
  index, sell_limit_price = lseg_millennium_level2replay_mitch_v11_9.sell_limit_price.dissect(buffer, index, packet, parent)

  -- Sell Limit Size: UInt32
  index, sell_limit_size = lseg_millennium_level2replay_mitch_v11_9.sell_limit_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Book Message
lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.top_of_book_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Reserved: Reserved for future use

lseg_millennium_level2replay_mitch_v11_9.statistics_reserved = {}

-- Size: Statistics Reserved
lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.size = 1

-- Parse: Statistics Reserved
lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.parse = TvbRange.le_uint

-- Display: Statistics Reserved
lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.display = function(range, value, packet, parent)
  local flags = {}

  -- Unused 8: 8 Bits
  flags[#flags + 1] = "Unused 8: "..bit.rshift(bit.band(value, 0xFF), 0)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Statistics Reserved
lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.bits = function(range, value, packet, parent)

  -- Unused 8: 8 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_8, range, value)
end

-- Dissect: Statistics Reserved
lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.statistics_reserved, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Statistics Message: Used to disseminate official Opening and Closing prices

lseg_millennium_level2replay_mitch_v11_9.statistics_message = {}

-- Size: Statistics Message
lseg_millennium_level2replay_mitch_v11_9.statistics_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.statistic_type.size + 
  lseg_millennium_level2replay_mitch_v11_9.price.size + 
  lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.size + 
  lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.size

-- Display: Statistics Message
lseg_millennium_level2replay_mitch_v11_9.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
lseg_millennium_level2replay_mitch_v11_9.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Statistic Type: Alpha
  index, statistic_type = lseg_millennium_level2replay_mitch_v11_9.statistic_type.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_millennium_level2replay_mitch_v11_9.price.dissect(buffer, index, packet, parent)

  -- Open Close Price Indicator: Alpha
  index, open_close_price_indicator = lseg_millennium_level2replay_mitch_v11_9.open_close_price_indicator.dissect(buffer, index, packet, parent)

  -- Statistics Reserved: Struct of 1 fields
  index, statistics_reserved = lseg_millennium_level2replay_mitch_v11_9.statistics_reserved.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
lseg_millennium_level2replay_mitch_v11_9.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.statistics_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Info Message: 9 Used to disseminate the indicative auction price and the tradable
-- quantity and imbalance at this price.

lseg_millennium_level2replay_mitch_v11_9.auction_info_message = {}

-- Size: Auction Info Message
lseg_millennium_level2replay_mitch_v11_9.auction_info_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.paired_quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_4.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_1.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.price.size + 
  lseg_millennium_level2replay_mitch_v11_9.auction_type.size

-- Display: Auction Info Message
lseg_millennium_level2replay_mitch_v11_9.auction_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Info Message
lseg_millennium_level2replay_mitch_v11_9.auction_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Paired Quantity: UInt32
  index, paired_quantity = lseg_millennium_level2replay_mitch_v11_9.paired_quantity.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = lseg_millennium_level2replay_mitch_v11_9.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_4.size
  end

  -- Reserved 1: Byte
  if show.padding then
    index, reserved_1 = lseg_millennium_level2replay_mitch_v11_9.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_1.size
  end

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Price: Price
  index, price = lseg_millennium_level2replay_mitch_v11_9.price.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_millennium_level2replay_mitch_v11_9.auction_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Info Message
lseg_millennium_level2replay_mitch_v11_9.auction_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.auction_info_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.auction_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.auction_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.auction_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Pt Mod Flags: Indicates a trade cancellation or amendment

lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags = {}

-- Size: Pt Mod Flags
lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.size = 1

-- Parse: Pt Mod Flags
lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.parse = TvbRange.le_uint

-- Display: Pt Mod Flags
lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Canc flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Canc"
  end
  -- Is Amnd flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Amnd"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Pt Mod Flags
lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.bits = function(range, value, packet, parent)

  -- Canc: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.canc, range, value)

  -- Amnd: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.amnd, range, value)

  -- Unused 6: 6 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_6, range, value)
end

-- Dissect: Pt Mod Flags
lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.pt_mod_flags, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Auction Trade Message: Sent to report details of an auction

lseg_millennium_level2replay_mitch_v11_9.auction_trade_message = {}

-- Size: Auction Trade Message
lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.price.size + 
  lseg_millennium_level2replay_mitch_v11_9.trade_match_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.auction_type.size + 
  lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.size

-- Display: Auction Trade Message
lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Quantity: UInt32
  index, quantity = lseg_millennium_level2replay_mitch_v11_9.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Price: Price
  index, price = lseg_millennium_level2replay_mitch_v11_9.price.dissect(buffer, index, packet, parent)

  -- Trade Match Id: UInt64
  index, trade_match_id = lseg_millennium_level2replay_mitch_v11_9.trade_match_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = lseg_millennium_level2replay_mitch_v11_9.auction_type.dissect(buffer, index, packet, parent)

  -- Pt Mod Flags: Struct of 3 fields
  index, pt_mod_flags = lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.auction_trade_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: Sent if a non-display order is fully or partially filled.

lseg_millennium_level2replay_mitch_v11_9.trade_message = {}

-- Size: Trade Message
lseg_millennium_level2replay_mitch_v11_9.trade_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.executed_quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.price.size + 
  lseg_millennium_level2replay_mitch_v11_9.trade_match_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.cross_type.size + 
  lseg_millennium_level2replay_mitch_v11_9.sub_book.size + 
  lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.size

-- Display: Trade Message
lseg_millennium_level2replay_mitch_v11_9.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
lseg_millennium_level2replay_mitch_v11_9.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = lseg_millennium_level2replay_mitch_v11_9.executed_quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Price: Price
  index, price = lseg_millennium_level2replay_mitch_v11_9.price.dissect(buffer, index, packet, parent)

  -- Trade Match Id: UInt64
  index, trade_match_id = lseg_millennium_level2replay_mitch_v11_9.trade_match_id.dissect(buffer, index, packet, parent)

  -- Cross Type: UInt8
  index, cross_type = lseg_millennium_level2replay_mitch_v11_9.cross_type.dissect(buffer, index, packet, parent)

  -- Sub Book: UInt8
  index, sub_book = lseg_millennium_level2replay_mitch_v11_9.sub_book.dissect(buffer, index, packet, parent)

  -- Pt Mod Flags: Struct of 3 fields
  index, pt_mod_flags = lseg_millennium_level2replay_mitch_v11_9.pt_mod_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
lseg_millennium_level2replay_mitch_v11_9.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.trade_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Size Message: Sent if a displayed order is fully or partially filled at
-- a price that is different from its displayed price.

lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message = {}

-- Size: Order Executed With Price Size Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.executed_quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.display_quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.trade_match_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.printable.size + 
  lseg_millennium_level2replay_mitch_v11_9.price.size

-- Display: Order Executed With Price Size Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Size Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_millennium_level2replay_mitch_v11_9.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = lseg_millennium_level2replay_mitch_v11_9.executed_quantity.dissect(buffer, index, packet, parent)

  -- Display Quantity: UInt32
  index, display_quantity = lseg_millennium_level2replay_mitch_v11_9.display_quantity.dissect(buffer, index, packet, parent)

  -- Trade Match Id: UInt64
  index, trade_match_id = lseg_millennium_level2replay_mitch_v11_9.trade_match_id.dissect(buffer, index, packet, parent)

  -- Printable: Byte
  index, printable = lseg_millennium_level2replay_mitch_v11_9.printable.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_millennium_level2replay_mitch_v11_9.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Size Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_executed_with_price_size_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Indicates that the displayed portion of an order is fully or partially
-- filled at its displayed price.

lseg_millennium_level2replay_mitch_v11_9.order_executed_message = {}

-- Size: Order Executed Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.executed_quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.trade_match_id.size

-- Display: Order Executed Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_millennium_level2replay_mitch_v11_9.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = lseg_millennium_level2replay_mitch_v11_9.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Match Id: UInt64
  index, trade_match_id = lseg_millennium_level2replay_mitch_v11_9.trade_match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
lseg_millennium_level2replay_mitch_v11_9.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_executed_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Clear Flags

lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags = {}

-- Size: Order Book Clear Flags
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.size = 1

-- Parse: Order Book Clear Flags
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.parse = TvbRange.le_uint

-- Display: Order Book Clear Flags
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Firm Quote flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Firm Quote"
  end
  -- Is Private Rfq flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Private Rfq"
  end
  -- Is Unused 1 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Unused 1"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Book Clear Flags
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.bits = function(range, value, packet, parent)

  -- Unused 5: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_5, range, value)

  -- Firm Quote: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.firm_quote, range, value)

  -- Private Rfq: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.private_rfq, range, value)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_1, range, value)
end

-- Dissect: Order Book Clear Flags
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_book_clear_flags, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Book Clear Message: Sent to instruct recipients to remove all orders from the order book
-- for the specified instrument.

lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message = {}

-- Size: Order Book Clear Message
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.size

-- Display: Order Book Clear Message
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Order Book Clear Flags: Struct of 4 fields
  index, order_book_clear_flags = lseg_millennium_level2replay_mitch_v11_9.order_book_clear_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_book_clear_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modified Flags

lseg_millennium_level2replay_mitch_v11_9.order_modified_flags = {}

-- Size: Order Modified Flags
lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.size = 1

-- Parse: Order Modified Flags
lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.parse = TvbRange.le_uint

-- Display: Order Modified Flags
lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Priority Flag flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Priority Flag"
  end
  -- Is Firm Quote flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Firm Quote"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Modified Flags
lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.bits = function(range, value, packet, parent)

  -- Priority Flag: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.priority_flag, range, value)

  -- Unused 4: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_4, range, value)

  -- Firm Quote: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.firm_quote, range, value)

  -- Unused 2: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_2, range, value)
end

-- Dissect: Order Modified Flags
lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_modified_flags, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Modified Message: Indicates that the displayed quantity or price of a displayed order has
-- been updated.

lseg_millennium_level2replay_mitch_v11_9.order_modified_message = {}

-- Size: Order Modified Message
lseg_millennium_level2replay_mitch_v11_9.order_modified_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.new_quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.new_price.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.size

-- Display: Order Modified Message
lseg_millennium_level2replay_mitch_v11_9.order_modified_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Message
lseg_millennium_level2replay_mitch_v11_9.order_modified_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_millennium_level2replay_mitch_v11_9.order_id.dissect(buffer, index, packet, parent)

  -- New Quantity: UInt32
  index, new_quantity = lseg_millennium_level2replay_mitch_v11_9.new_quantity.dissect(buffer, index, packet, parent)

  -- New Price: Price
  index, new_price = lseg_millennium_level2replay_mitch_v11_9.new_price.dissect(buffer, index, packet, parent)

  -- Order Modified Flags: Struct of 4 fields
  index, order_modified_flags = lseg_millennium_level2replay_mitch_v11_9.order_modified_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modified Message
lseg_millennium_level2replay_mitch_v11_9.order_modified_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_modified_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.order_modified_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.order_modified_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.order_modified_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Flags

lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags = {}

-- Size: Order Deleted Flags
lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.size = 1

-- Parse: Order Deleted Flags
lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.parse = TvbRange.le_uint

-- Display: Order Deleted Flags
lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Firm Quote flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Firm Quote"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Deleted Flags
lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.bits = function(range, value, packet, parent)

  -- Unused 5: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_5, range, value)

  -- Firm Quote: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.firm_quote, range, value)

  -- Unused 2: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_2, range, value)
end

-- Dissect: Order Deleted Flags
lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_deleted_flags, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Deleted Message: Sent to indicate that the remainder of a displayed order is cancelled.

lseg_millennium_level2replay_mitch_v11_9.order_deleted_message = {}

-- Size: Order Deleted Message
lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size

-- Display: Order Deleted Message
lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_millennium_level2replay_mitch_v11_9.order_id.dissect(buffer, index, packet, parent)

  -- Order Deleted Flags: Struct of 3 fields
  index, order_deleted_flags = lseg_millennium_level2replay_mitch_v11_9.order_deleted_flags.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.order_deleted_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Attributed Order Flags

lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags = {}

-- Size: Add Attributed Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.size = 1

-- Parse: Add Attributed Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.parse = TvbRange.le_uint

-- Display: Add Attributed Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Named Market Order flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Named Market Order"
  end
  -- Is Firm Quote flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Firm Quote"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Attributed Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.bits = function(range, value, packet, parent)

  -- Unused 4: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_4, range, value)

  -- Named Market Order: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.named_market_order, range, value)

  -- Firm Quote: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.firm_quote, range, value)

  -- Unused 2: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_2, range, value)
end

-- Dissect: Add Attributed Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_attributed_order_flags, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Attributed Order Message: Indicates that a named order is added to the order book.

lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message = {}

-- Size: Add Attributed Order Message
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.side.size + 
  lseg_millennium_level2replay_mitch_v11_9.quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.price.size + 
  lseg_millennium_level2replay_mitch_v11_9.attribution.size + 
  lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.size

-- Display: Add Attributed Order Message
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Attributed Order Message
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_millennium_level2replay_mitch_v11_9.order_id.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = lseg_millennium_level2replay_mitch_v11_9.side.dissect(buffer, index, packet, parent)

  -- Quantity: UInt32
  index, quantity = lseg_millennium_level2replay_mitch_v11_9.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Price: Price
  index, price = lseg_millennium_level2replay_mitch_v11_9.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha
  index, attribution = lseg_millennium_level2replay_mitch_v11_9.attribution.dissect(buffer, index, packet, parent)

  -- Add Attributed Order Flags: Struct of 4 fields
  index, add_attributed_order_flags = lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Attributed Order Message
lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_attributed_order_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Flags

lseg_millennium_level2replay_mitch_v11_9.add_order_flags = {}

-- Size: Add Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_order_flags.size = 1

-- Parse: Add Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_order_flags.parse = TvbRange.le_uint

-- Display: Add Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Market Order flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Market Order"
  end
  -- Is Unused 1 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Unused 1"
  end
  -- Is Private Rfq flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Private Rfq"
  end
  -- Is Second Unused 1 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Second Unused 1"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_order_flags.bits = function(range, value, packet, parent)

  -- Unused 4: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_4, range, value)

  -- Market Order: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.market_order, range, value)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_1, range, value)

  -- Private Rfq: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.private_rfq, range, value)

  -- Second Unused 1: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.second_unused_1, range, value)
end

-- Dissect: Add Order Flags
lseg_millennium_level2replay_mitch_v11_9.add_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.add_order_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.add_order_flags.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.add_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_order_flags, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.add_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Message: Sent to indicate that an anonymous limit or market order is added to the order
-- book.

lseg_millennium_level2replay_mitch_v11_9.add_order_message = {}

-- Size: Add Order Message
lseg_millennium_level2replay_mitch_v11_9.add_order_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.order_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.side.size + 
  lseg_millennium_level2replay_mitch_v11_9.quantity.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.price.size + 
  lseg_millennium_level2replay_mitch_v11_9.add_order_flags.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_10.size

-- Display: Add Order Message
lseg_millennium_level2replay_mitch_v11_9.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
lseg_millennium_level2replay_mitch_v11_9.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = lseg_millennium_level2replay_mitch_v11_9.order_id.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = lseg_millennium_level2replay_mitch_v11_9.side.dissect(buffer, index, packet, parent)

  -- Quantity: UInt32
  index, quantity = lseg_millennium_level2replay_mitch_v11_9.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Price: Price
  index, price = lseg_millennium_level2replay_mitch_v11_9.price.dissect(buffer, index, packet, parent)

  -- Add Order Flags: Struct of 5 fields
  index, add_order_flags = lseg_millennium_level2replay_mitch_v11_9.add_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 10: Alpha
  if show.padding then
    index, reserved_10 = lseg_millennium_level2replay_mitch_v11_9.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_10.size
  end

  return index
end

-- Dissect: Add Order Message
lseg_millennium_level2replay_mitch_v11_9.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.add_order_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Status Flags

lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags = {}

-- Size: Symbol Status Flags
lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.size = 1

-- Parse: Symbol Status Flags
lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.parse = TvbRange.le_uint

-- Display: Symbol Status Flags
lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Firm Quote flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Firm Quote"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Symbol Status Flags
lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.bits = function(range, value, packet, parent)

  -- Unused 5: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_5, range, value)

  -- Firm Quote: 1 Bit
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.firm_quote, range, value)

  -- Unused 2: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unused_2, range, value)
end

-- Dissect: Symbol Status Flags
lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.parse(range)
  local display = lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_status_flags, range, display)

  if show.structs then
    lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Symbol Status Message: Indicates the trading session (pre-opening, regular trading, etc.) that
-- currently applies to an instrument.

lseg_millennium_level2replay_mitch_v11_9.symbol_status_message = {}

-- Size: Symbol Status Message
lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.trading_status.size + 
  lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.size + 
  lseg_millennium_level2replay_mitch_v11_9.reason.size + 
  lseg_millennium_level2replay_mitch_v11_9.session_change_reason.size + 
  lseg_millennium_level2replay_mitch_v11_9.new_end_time.size + 
  lseg_millennium_level2replay_mitch_v11_9.book_type.size

-- Display: Symbol Status Message
lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Status Message
lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Trading Status: Byte
  index, trading_status = lseg_millennium_level2replay_mitch_v11_9.trading_status.dissect(buffer, index, packet, parent)

  -- Symbol Status Flags: Struct of 3 fields
  index, symbol_status_flags = lseg_millennium_level2replay_mitch_v11_9.symbol_status_flags.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = lseg_millennium_level2replay_mitch_v11_9.reason.dissect(buffer, index, packet, parent)

  -- Session Change Reason: UInt8
  index, session_change_reason = lseg_millennium_level2replay_mitch_v11_9.session_change_reason.dissect(buffer, index, packet, parent)

  -- New End Time: Time
  index, new_end_time = lseg_millennium_level2replay_mitch_v11_9.new_end_time.dissect(buffer, index, packet, parent)

  -- Book Type: UInt8
  index, book_type = lseg_millennium_level2replay_mitch_v11_9.book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Status Message
lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_status_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Directory Message: Used to disseminate information (symbol, segment, ISIN, underlying,
-- etc.) on each instrument

lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message = {}

-- Size: Symbol Directory Message
lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.instrument_id.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_a.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_b.size + 
  lseg_millennium_level2replay_mitch_v11_9.symbol_status.size + 
  lseg_millennium_level2replay_mitch_v11_9.isin.size + 
  lseg_millennium_level2replay_mitch_v11_9.sedol.size + 
  lseg_millennium_level2replay_mitch_v11_9.segment.size + 
  lseg_millennium_level2replay_mitch_v11_9.underlying.size + 
  lseg_millennium_level2replay_mitch_v11_9.currency.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_byte.size + 
  lseg_millennium_level2replay_mitch_v11_9.reserved_4.size + 
  lseg_millennium_level2replay_mitch_v11_9.previous_close_price.size

-- Display: Symbol Directory Message
lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Directory Message
lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = lseg_millennium_level2replay_mitch_v11_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = lseg_millennium_level2replay_mitch_v11_9.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = lseg_millennium_level2replay_mitch_v11_9.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_b.size
  end

  -- Symbol Status: Alpha
  index, symbol_status = lseg_millennium_level2replay_mitch_v11_9.symbol_status.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = lseg_millennium_level2replay_mitch_v11_9.isin.dissect(buffer, index, packet, parent)

  -- Sedol: Alpha
  index, sedol = lseg_millennium_level2replay_mitch_v11_9.sedol.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = lseg_millennium_level2replay_mitch_v11_9.segment.dissect(buffer, index, packet, parent)

  -- Underlying: Alpha
  index, underlying = lseg_millennium_level2replay_mitch_v11_9.underlying.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = lseg_millennium_level2replay_mitch_v11_9.currency.dissect(buffer, index, packet, parent)

  -- Reserved Byte: Byte
  if show.padding then
    index, reserved_byte = lseg_millennium_level2replay_mitch_v11_9.reserved_byte.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_byte.size
  end

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = lseg_millennium_level2replay_mitch_v11_9.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_level2replay_mitch_v11_9.reserved_4.size
  end

  -- Previous Close Price: Price
  index, previous_close_price = lseg_millennium_level2replay_mitch_v11_9.previous_close_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Directory Message
lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.symbol_directory_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Sent to indicate the start and end of the day.

lseg_millennium_level2replay_mitch_v11_9.system_event_message = {}

-- Size: System Event Message
lseg_millennium_level2replay_mitch_v11_9.system_event_message.size =
  lseg_millennium_level2replay_mitch_v11_9.nanosecond.size + 
  lseg_millennium_level2replay_mitch_v11_9.event_code.size

-- Display: System Event Message
lseg_millennium_level2replay_mitch_v11_9.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
lseg_millennium_level2replay_mitch_v11_9.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = lseg_millennium_level2replay_mitch_v11_9.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Byte
  index, event_code = lseg_millennium_level2replay_mitch_v11_9.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
lseg_millennium_level2replay_mitch_v11_9.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.system_event_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: Sent by the server for every second for which at least one application message is
-- generated.

lseg_millennium_level2replay_mitch_v11_9.time_message = {}

-- Size: Time Message
lseg_millennium_level2replay_mitch_v11_9.time_message.size =
  lseg_millennium_level2replay_mitch_v11_9.seconds.size

-- Display: Time Message
lseg_millennium_level2replay_mitch_v11_9.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
lseg_millennium_level2replay_mitch_v11_9.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: UInt32
  index, seconds = lseg_millennium_level2replay_mitch_v11_9.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  lseg_millennium_level2replay_mitch_v11_9.seconds.current = seconds

  if not packet.visited then
    lseg_millennium_level2replay_mitch_v11_9.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: Time Message
lseg_millennium_level2replay_mitch_v11_9.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.time_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request Message: Used by the client to log out of the replay channel.

lseg_millennium_level2replay_mitch_v11_9.logout_request_message = {}

-- Display: Logout Request Message
lseg_millennium_level2replay_mitch_v11_9.logout_request_message.display = function(packet, parent, length)
  return "Logout Request Message"
end


-- Dissect: Logout Request Message
lseg_millennium_level2replay_mitch_v11_9.logout_request_message.dissect = function(buffer, offset, packet, parent)
  local display = lseg_millennium_level2replay_mitch_v11_9.logout_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Replay Response Message: Used by the server to accept or reject a replay request.

lseg_millennium_level2replay_mitch_v11_9.replay_response_message = {}

-- Size: Replay Response Message
lseg_millennium_level2replay_mitch_v11_9.replay_response_message.size =
  lseg_millennium_level2replay_mitch_v11_9.market_data_group.size + 
  lseg_millennium_level2replay_mitch_v11_9.first_message.size + 
  lseg_millennium_level2replay_mitch_v11_9.count.size + 
  lseg_millennium_level2replay_mitch_v11_9.replay_status.size

-- Display: Replay Response Message
lseg_millennium_level2replay_mitch_v11_9.replay_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Response Message
lseg_millennium_level2replay_mitch_v11_9.replay_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Data Group: Byte
  index, market_data_group = lseg_millennium_level2replay_mitch_v11_9.market_data_group.dissect(buffer, index, packet, parent)

  -- First Message: UInt32
  index, first_message = lseg_millennium_level2replay_mitch_v11_9.first_message.dissect(buffer, index, packet, parent)

  -- Count: UInt16
  index, count = lseg_millennium_level2replay_mitch_v11_9.count.dissect(buffer, index, packet, parent)

  -- Replay Status: Byte
  index, replay_status = lseg_millennium_level2replay_mitch_v11_9.replay_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Response Message
lseg_millennium_level2replay_mitch_v11_9.replay_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.replay_response_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.replay_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.replay_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.replay_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Message: Used by the client to request the retransmission of messages published on
-- the multicast channel.

lseg_millennium_level2replay_mitch_v11_9.replay_request_message = {}

-- Size: Replay Request Message
lseg_millennium_level2replay_mitch_v11_9.replay_request_message.size =
  lseg_millennium_level2replay_mitch_v11_9.market_data_group.size + 
  lseg_millennium_level2replay_mitch_v11_9.first_message.size + 
  lseg_millennium_level2replay_mitch_v11_9.count.size

-- Display: Replay Request Message
lseg_millennium_level2replay_mitch_v11_9.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
lseg_millennium_level2replay_mitch_v11_9.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Data Group: Byte
  index, market_data_group = lseg_millennium_level2replay_mitch_v11_9.market_data_group.dissect(buffer, index, packet, parent)

  -- First Message: UInt32
  index, first_message = lseg_millennium_level2replay_mitch_v11_9.first_message.dissect(buffer, index, packet, parent)

  -- Count: UInt16
  index, count = lseg_millennium_level2replay_mitch_v11_9.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
lseg_millennium_level2replay_mitch_v11_9.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.replay_request_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: Used by the server to accept or reject a login request.

lseg_millennium_level2replay_mitch_v11_9.login_response_message = {}

-- Size: Login Response Message
lseg_millennium_level2replay_mitch_v11_9.login_response_message.size =
  lseg_millennium_level2replay_mitch_v11_9.login_status.size

-- Display: Login Response Message
lseg_millennium_level2replay_mitch_v11_9.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
lseg_millennium_level2replay_mitch_v11_9.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: Byte
  index, login_status = lseg_millennium_level2replay_mitch_v11_9.login_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
lseg_millennium_level2replay_mitch_v11_9.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.login_response_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Message: Used by the client to log in to the replay channel.

lseg_millennium_level2replay_mitch_v11_9.login_request_message = {}

-- Size: Login Request Message
lseg_millennium_level2replay_mitch_v11_9.login_request_message.size =
  lseg_millennium_level2replay_mitch_v11_9.username.size + 
  lseg_millennium_level2replay_mitch_v11_9.password.size

-- Display: Login Request Message
lseg_millennium_level2replay_mitch_v11_9.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
lseg_millennium_level2replay_mitch_v11_9.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: Alpha
  index, username = lseg_millennium_level2replay_mitch_v11_9.username.dissect(buffer, index, packet, parent)

  -- Password: Alpha
  index, password = lseg_millennium_level2replay_mitch_v11_9.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
lseg_millennium_level2replay_mitch_v11_9.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.login_request_message, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

lseg_millennium_level2replay_mitch_v11_9.payload = {}

-- Dissect: Payload
lseg_millennium_level2replay_mitch_v11_9.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Request Message
  if message_type == 0x01 then
    return lseg_millennium_level2replay_mitch_v11_9.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return lseg_millennium_level2replay_mitch_v11_9.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Request Message
  if message_type == 0x03 then
    return lseg_millennium_level2replay_mitch_v11_9.replay_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Response Message
  if message_type == 0x04 then
    return lseg_millennium_level2replay_mitch_v11_9.replay_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Request Message
  if message_type == 0x05 then
    return lseg_millennium_level2replay_mitch_v11_9.logout_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x54 then
    return lseg_millennium_level2replay_mitch_v11_9.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect System Event Message
  if message_type == 0x53 then
    return lseg_millennium_level2replay_mitch_v11_9.system_event_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Directory Message
  if message_type == 0x52 then
    return lseg_millennium_level2replay_mitch_v11_9.symbol_directory_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Status Message
  if message_type == 0x48 then
    return lseg_millennium_level2replay_mitch_v11_9.symbol_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Message
  if message_type == 0x41 then
    return lseg_millennium_level2replay_mitch_v11_9.add_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Attributed Order Message
  if message_type == 0x46 then
    return lseg_millennium_level2replay_mitch_v11_9.add_attributed_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Deleted Message
  if message_type == 0x44 then
    return lseg_millennium_level2replay_mitch_v11_9.order_deleted_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modified Message
  if message_type == 0x55 then
    return lseg_millennium_level2replay_mitch_v11_9.order_modified_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x79 then
    return lseg_millennium_level2replay_mitch_v11_9.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x45 then
    return lseg_millennium_level2replay_mitch_v11_9.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed With Price Size Message
  if message_type == 0x43 then
    return lseg_millennium_level2replay_mitch_v11_9.order_executed_with_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Message
  if message_type == 0x50 then
    return lseg_millennium_level2replay_mitch_v11_9.trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0x51 then
    return lseg_millennium_level2replay_mitch_v11_9.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Info Message
  if message_type == 0x49 then
    return lseg_millennium_level2replay_mitch_v11_9.auction_info_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x77 then
    return lseg_millennium_level2replay_mitch_v11_9.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Of Book Message
  if message_type == 0x71 then
    return lseg_millennium_level2replay_mitch_v11_9.top_of_book_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mitch Tcp Message Header

lseg_millennium_level2replay_mitch_v11_9.message_header = {}

-- Size: Message Header
lseg_millennium_level2replay_mitch_v11_9.message_header.size =
  lseg_millennium_level2replay_mitch_v11_9.message_length.size + 
  lseg_millennium_level2replay_mitch_v11_9.message_type.size

-- Display: Message Header
lseg_millennium_level2replay_mitch_v11_9.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_millennium_level2replay_mitch_v11_9.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = lseg_millennium_level2replay_mitch_v11_9.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 21 values
  index, message_type = lseg_millennium_level2replay_mitch_v11_9.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_millennium_level2replay_mitch_v11_9.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_header, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

lseg_millennium_level2replay_mitch_v11_9.message = {}

-- Display: Message
lseg_millennium_level2replay_mitch_v11_9.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_millennium_level2replay_mitch_v11_9.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lseg_millennium_level2replay_mitch_v11_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 21 branches
  index = lseg_millennium_level2replay_mitch_v11_9.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
lseg_millennium_level2replay_mitch_v11_9.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_millennium_level2replay_mitch_v11_9.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_level2replay_mitch_v11_9.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_millennium_level2replay_mitch_v11_9.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_millennium_level2replay_mitch_v11_9.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_level2replay_mitch_v11_9.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Unit Header

lseg_millennium_level2replay_mitch_v11_9.unit_header = {}

-- Size: Unit Header
lseg_millennium_level2replay_mitch_v11_9.unit_header.size =
  lseg_millennium_level2replay_mitch_v11_9.length.size + 
  lseg_millennium_level2replay_mitch_v11_9.message_count.size + 
  lseg_millennium_level2replay_mitch_v11_9.market_data_group.size + 
  lseg_millennium_level2replay_mitch_v11_9.sequence_number.size

-- Display: Unit Header
lseg_millennium_level2replay_mitch_v11_9.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
lseg_millennium_level2replay_mitch_v11_9.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = lseg_millennium_level2replay_mitch_v11_9.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = lseg_millennium_level2replay_mitch_v11_9.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: Byte
  index, market_data_group = lseg_millennium_level2replay_mitch_v11_9.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = lseg_millennium_level2replay_mitch_v11_9.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Header
lseg_millennium_level2replay_mitch_v11_9.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.unit_header, buffer(offset, 0))
    local index = lseg_millennium_level2replay_mitch_v11_9.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_level2replay_mitch_v11_9.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_level2replay_mitch_v11_9.unit_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Unit: One unit on the tcp stream: the unit header and its payload messages

lseg_millennium_level2replay_mitch_v11_9.tcp_unit = {}

-- Display: Tcp Unit
lseg_millennium_level2replay_mitch_v11_9.tcp_unit.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Unit
lseg_millennium_level2replay_mitch_v11_9.tcp_unit.fields = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset

  -- Unit Header: Struct of 4 fields
  index, unit_header = lseg_millennium_level2replay_mitch_v11_9.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = offset + size_of_tcp_unit

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 1):uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 2 then
      parent:add_proto_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_millennium_level2replay_mitch_v11_9.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end

-- Dissect: Tcp Unit
lseg_millennium_level2replay_mitch_v11_9.tcp_unit.dissect = function(buffer, offset, packet, parent, size_of_tcp_unit)
  local index = offset + size_of_tcp_unit

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9.fields.tcp_unit, buffer(offset, 0))
    local decoded, failure = pcall(lseg_millennium_level2replay_mitch_v11_9.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_level2replay_mitch_v11_9.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end
    tree.set_len(parent, size_of_tcp_unit)
    local display = lseg_millennium_level2replay_mitch_v11_9.tcp_unit.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_millennium_level2replay_mitch_v11_9.tcp_unit.fields, bounded, offset, packet, parent, size_of_tcp_unit)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_level2replay_mitch_v11_9.experts.undecoded, "Tcp Unit does not decode within its "..size_of_tcp_unit.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Unit reads "..(failure - offset).." of its "..size_of_tcp_unit.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Unit
local tcp_unit_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < lseg_millennium_level2replay_mitch_v11_9.unit_header.size then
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
-- Packet: Mitch Tcp Packet

lseg_millennium_level2replay_mitch_v11_9.packet = {}

-- Verify required size of Tcp packet
lseg_millennium_level2replay_mitch_v11_9.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_millennium_level2replay_mitch_v11_9.unit_header.size
end

-- Dissect Packet
lseg_millennium_level2replay_mitch_v11_9.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = lseg_millennium_level2replay_mitch_v11_9.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  lseg_millennium_level2replay_mitch_v11_9.seconds.current = data.seconds.frames[packet.number]
  lseg_millennium_level2replay_mitch_v11_9.conversation.current = data

  local index = 0

  -- Dependency for Tcp Unit
  local end_of_payload = buffer:len()

  -- Tcp Unit: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_unit = tcp_unit_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_unit < 8 then
      parent:add_proto_expert_info(omi_lseg_millennium_level2replay_mitch_v11_9.experts.length_too_small, "Tcp Unit of "..size_of_tcp_unit.." bytes ends inside its Unit Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_unit):tvb()
      index = lseg_millennium_level2replay_mitch_v11_9.tcp_unit.dissect(frame, index, packet, parent, size_of_tcp_unit)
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
function omi_lseg_millennium_level2replay_mitch_v11_9.init()
  lseg_millennium_level2replay_mitch_v11_9.seconds.current = nil
  lseg_millennium_level2replay_mitch_v11_9.conversation.current = nil
  lseg_millennium_level2replay_mitch_v11_9.conversation.flows = {}
end

-- Dissector for Lseg Millennium Level2Replay Mitch 11.9
function omi_lseg_millennium_level2replay_mitch_v11_9.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_millennium_level2replay_mitch_v11_9.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_millennium_level2replay_mitch_v11_9, buffer(), omi_lseg_millennium_level2replay_mitch_v11_9.description, "("..buffer:len().." Bytes)")
  return lseg_millennium_level2replay_mitch_v11_9.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_millennium_level2replay_mitch_v11_9.packet.fingerprint = function(buffer)
  if buffer:len() < 10 then
    return false
  end

  local message_type = buffer(9, 1):uint()

  -- Login Request Message
  if message_type == 0x01 then
    return true
  end

  -- Login Response Message
  if message_type == 0x02 then
    return true
  end

  -- Replay Request Message
  if message_type == 0x03 then
    return true
  end

  -- Replay Response Message
  if message_type == 0x04 then
    return true
  end

  -- Logout Request Message
  if message_type == 0x05 then
    return true
  end

  -- Time Message
  if message_type == 0x54 then
    return true
  end

  -- System Event Message
  if message_type == 0x53 then
    return true
  end

  -- Symbol Directory Message
  if message_type == 0x52 then
    return true
  end

  -- Symbol Status Message
  if message_type == 0x48 then
    return true
  end

  -- Add Order Message
  if message_type == 0x41 then
    return true
  end

  -- Add Attributed Order Message
  if message_type == 0x46 then
    return true
  end

  -- Order Deleted Message
  if message_type == 0x44 then
    return true
  end

  -- Order Modified Message
  if message_type == 0x55 then
    return true
  end

  -- Order Book Clear Message
  if message_type == 0x79 then
    return true
  end

  -- Order Executed Message
  if message_type == 0x45 then
    return true
  end

  -- Order Executed With Price Size Message
  if message_type == 0x43 then
    return true
  end

  -- Trade Message
  if message_type == 0x50 then
    return true
  end

  -- Auction Trade Message
  if message_type == 0x51 then
    return true
  end

  -- Auction Info Message
  if message_type == 0x49 then
    return true
  end

  -- Statistics Message
  if message_type == 0x77 then
    return true
  end

  -- Top Of Book Message
  if message_type == 0x71 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg Millennium Level2Replay Mitch 11.9 (Tcp)
local function omi_lseg_millennium_level2replay_mitch_v11_9_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_millennium_level2replay_mitch_v11_9.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not lseg_millennium_level2replay_mitch_v11_9.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_millennium_level2replay_mitch_v11_9
  omi_lseg_millennium_level2replay_mitch_v11_9.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg Millennium Level2Replay Mitch 11.9
omi_lseg_millennium_level2replay_mitch_v11_9:register_heuristic("tcp", omi_lseg_millennium_level2replay_mitch_v11_9_tcp_heuristic)

-- Register Lseg Millennium Level2Replay Mitch 11.9 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_lseg_millennium_level2replay_mitch_v11_9)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 11.9
--   Date: Tuesday, August 28, 2018
--   Specification: mit303issue119.pdf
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
