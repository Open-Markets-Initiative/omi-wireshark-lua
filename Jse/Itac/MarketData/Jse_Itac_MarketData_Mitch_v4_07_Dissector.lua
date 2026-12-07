-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Jse Itac MarketData Mitch 4.07 Protocol
local omi_jse_itac_marketdata_mitch_v4_07 = Proto("Omi.Jse.Itac.MarketData.Mitch.v4.07", "Jse Itac MarketData Mitch 4.07")

-- Protocol table
local jse_itac_marketdata_mitch_v4_07 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Jse Itac MarketData Mitch 4.07 Fields
omi_jse_itac_marketdata_mitch_v4_07.fields.action = ProtoField.new("Action", "jse.itac.marketdata.mitch.v4.07.action", ftypes.STRING, nil, nil, nil, "Whether the update revises or removes the price level.")
omi_jse_itac_marketdata_mitch_v4_07.fields.action_type = ProtoField.new("Action Type", "jse.itac.marketdata.mitch.v4.07.actiontype", ftypes.STRING, nil, nil, nil, "Whether the message reports a trade or the cancellation of one.")
omi_jse_itac_marketdata_mitch_v4_07.fields.add_attributed_order_flags = ProtoField.new("Add Attributed Order Flags", "jse.itac.marketdata.mitch.v4.07.addattributedorderflags", ftypes.STRING, nil, nil, nil, "Order level flags carried on the Add Attributed Order message.")
omi_jse_itac_marketdata_mitch_v4_07.fields.add_order_flags = ProtoField.new("Add Order Flags", "jse.itac.marketdata.mitch.v4.07.addorderflags", ftypes.STRING, nil, nil, nil, "Order level flags carried on the Add Order message.")
omi_jse_itac_marketdata_mitch_v4_07.fields.attribution = ProtoField.new("Attribution", "jse.itac.marketdata.mitch.v4.07.attribution", ftypes.STRING, nil, nil, nil, "Identity of the firm that submitted the order.")
omi_jse_itac_marketdata_mitch_v4_07.fields.auction_type = ProtoField.new("Auction Type", "jse.itac.marketdata.mitch.v4.07.auctiontype", ftypes.STRING, nil, nil, nil, "Type of auction that produced the trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.book_level = ProtoField.new("Book Level", "jse.itac.marketdata.mitch.v4.07.booklevel", ftypes.STRING, nil, nil, nil, "Whether the book being cleared is order by order or top of book.")
omi_jse_itac_marketdata_mitch_v4_07.fields.book_type = ProtoField.new("Book Type", "jse.itac.marketdata.mitch.v4.07.booktype", ftypes.UINT8, nil, nil, nil, "Order book the status applies to.")
omi_jse_itac_marketdata_mitch_v4_07.fields.bulletin_board = ProtoField.new("Bulletin Board", "jse.itac.marketdata.mitch.v4.07.bulletinboard", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_jse_itac_marketdata_mitch_v4_07.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "jse.itac.marketdata.mitch.v4.07.contractmultiplier", ftypes.DOUBLE, nil, nil, nil, "Multiplier of the instrument. Zero if the instrument has no contract multiplier. Derivative market data groups only.")
omi_jse_itac_marketdata_mitch_v4_07.fields.corporate_action = ProtoField.new("Corporate Action", "jse.itac.marketdata.mitch.v4.07.corporateaction", ftypes.STRING, nil, nil, nil, "Ex marker and annotation information associated with the instrument, if any.")
omi_jse_itac_marketdata_mitch_v4_07.fields.count = ProtoField.new("Count", "jse.itac.marketdata.mitch.v4.07.count", ftypes.UINT16, nil, nil, nil, "Number of messages to be resent.")
omi_jse_itac_marketdata_mitch_v4_07.fields.coupon = ProtoField.new("Coupon", "jse.itac.marketdata.mitch.v4.07.coupon", ftypes.DOUBLE, nil, nil, nil, "Rate of interest applied to the face value, as a percentage where 0.05 represents five percent. Zero if the instrument is not a fixed income instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.crossed_order = ProtoField.new("Crossed Order", "jse.itac.marketdata.mitch.v4.07.crossedorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_jse_itac_marketdata_mitch_v4_07.fields.crossed_order_trade = ProtoField.new("Crossed Order Trade", "jse.itac.marketdata.mitch.v4.07.crossedordertrade", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_jse_itac_marketdata_mitch_v4_07.fields.delta = ProtoField.new("Delta", "jse.itac.marketdata.mitch.v4.07.delta", ftypes.DOUBLE, nil, nil, nil, "Delta value of the options trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.display_quantity = ProtoField.new("Display Quantity", "jse.itac.marketdata.mitch.v4.07.displayquantity", ftypes.UINT32, nil, nil, nil, "Displayed quantity of the order after the execution.")
omi_jse_itac_marketdata_mitch_v4_07.fields.event_code = ProtoField.new("Event Code", "jse.itac.marketdata.mitch.v4.07.eventcode", ftypes.STRING, nil, nil, nil, "The system event being signalled.")
omi_jse_itac_marketdata_mitch_v4_07.fields.executed_quantity = ProtoField.new("Executed Quantity", "jse.itac.marketdata.mitch.v4.07.executedquantity", ftypes.UINT32, nil, nil, nil, "Quantity executed.")
omi_jse_itac_marketdata_mitch_v4_07.fields.exercise_style = ProtoField.new("Exercise Style", "jse.itac.marketdata.mitch.v4.07.exercisestyle", ftypes.STRING, nil, nil, nil, "Exercise style of an options instrument. Contains a space if the instrument is not an option. Derivative market data groups only.")
omi_jse_itac_marketdata_mitch_v4_07.fields.expiration_date = ProtoField.new("Expiration Date", "jse.itac.marketdata.mitch.v4.07.expirationdate", ftypes.STRING, nil, nil, nil, "Date the instrument expires or matures. Contains only spaces if the instrument is not a derivative or fixed income instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.first_message = ProtoField.new("First Message", "jse.itac.marketdata.mitch.v4.07.firstmessage", ftypes.UINT32, nil, nil, nil, "Sequence number of the first message in the range to be retransmitted.")
omi_jse_itac_marketdata_mitch_v4_07.fields.fx_auction = ProtoField.new("Fx Auction", "jse.itac.marketdata.mitch.v4.07.fxauction", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_jse_itac_marketdata_mitch_v4_07.fields.fx_auction_trade = ProtoField.new("Fx Auction Trade", "jse.itac.marketdata.mitch.v4.07.fxauctiontrade", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_jse_itac_marketdata_mitch_v4_07.fields.gamma = ProtoField.new("Gamma", "jse.itac.marketdata.mitch.v4.07.gamma", ftypes.DOUBLE, nil, nil, nil, "Gamma value of the options trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.headline = ProtoField.new("Headline", "jse.itac.marketdata.mitch.v4.07.headline", ftypes.STRING, nil, nil, nil, "Headline or subject of the announcement.")
omi_jse_itac_marketdata_mitch_v4_07.fields.high_price = ProtoField.new("High Price", "jse.itac.marketdata.mitch.v4.07.highprice", ftypes.DOUBLE, nil, nil, nil, "High price of the instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "jse.itac.marketdata.mitch.v4.07.imbalancedirection", ftypes.STRING, nil, nil, nil, "Direction of the imbalance, or that there are insufficient orders for the auction.")
omi_jse_itac_marketdata_mitch_v4_07.fields.indicative_bid_price = ProtoField.new("Indicative Bid Price", "jse.itac.marketdata.mitch.v4.07.indicativebidprice", ftypes.DOUBLE, nil, nil, nil, "Indicative price of the quotes on the buy side for the request for quote.")
omi_jse_itac_marketdata_mitch_v4_07.fields.indicative_offer_price = ProtoField.new("Indicative Offer Price", "jse.itac.marketdata.mitch.v4.07.indicativeofferprice", ftypes.DOUBLE, nil, nil, nil, "Indicative price of the quotes on the sell side for the request for quote.")
omi_jse_itac_marketdata_mitch_v4_07.fields.instrument_id = ProtoField.new("Instrument Id", "jse.itac.marketdata.mitch.v4.07.instrumentid", ftypes.UINT32, nil, nil, nil, "Instrument the request relates to. Contains only spaces if it does not relate to an instrument and the Segment field is populated.")
omi_jse_itac_marketdata_mitch_v4_07.fields.instrument_sub_category = ProtoField.new("Instrument Sub Category", "jse.itac.marketdata.mitch.v4.07.instrumentsubcategory", ftypes.STRING, nil, nil, nil, "Instrument sub category the instrument belongs to. Derivative market data groups only.")
omi_jse_itac_marketdata_mitch_v4_07.fields.instruments = ProtoField.new("Instruments", "jse.itac.marketdata.mitch.v4.07.instruments", ftypes.STRING, nil, nil, nil, "Pipe separated list of the instruments the announcement was sent for.")
omi_jse_itac_marketdata_mitch_v4_07.fields.inverse_order_book = ProtoField.new("Inverse Order Book", "jse.itac.marketdata.mitch.v4.07.inverseorderbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_jse_itac_marketdata_mitch_v4_07.fields.isin = ProtoField.new("Isin", "jse.itac.marketdata.mitch.v4.07.isin", ftypes.STRING, nil, nil, nil, "International Securities Identifying Number.")
omi_jse_itac_marketdata_mitch_v4_07.fields.issue_date = ProtoField.new("Issue Date", "jse.itac.marketdata.mitch.v4.07.issuedate", ftypes.STRING, nil, nil, nil, "Date the instrument was issued. Contains all spaces if the instrument is not a fixed income instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.issuer = ProtoField.new("Issuer", "jse.itac.marketdata.mitch.v4.07.issuer", ftypes.STRING, nil, nil, nil, "Issuer of the instrument. Contains all spaces if the instrument is not a fixed income instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.last_opt_px = ProtoField.new("Last Opt Px", "jse.itac.marketdata.mitch.v4.07.lastoptpx", ftypes.DOUBLE, nil, nil, nil, "Converted price of the executed volatility of the options instrument. Blank for equity instruments.")
omi_jse_itac_marketdata_mitch_v4_07.fields.leg_1_symbol = ProtoField.new("Leg 1 Symbol", "jse.itac.marketdata.mitch.v4.07.leg1symbol", ftypes.STRING, nil, nil, nil, "Symbol of the leg 1 instrument. Contains only spaces if the instrument is not multi legged. Derivative market data groups only.")
omi_jse_itac_marketdata_mitch_v4_07.fields.leg_2_symbol = ProtoField.new("Leg 2 Symbol", "jse.itac.marketdata.mitch.v4.07.leg2symbol", ftypes.STRING, nil, nil, nil, "Symbol of the leg 2 instrument. Contains only spaces if the instrument is not multi legged. Derivative market data groups only.")
omi_jse_itac_marketdata_mitch_v4_07.fields.length = ProtoField.new("Length", "jse.itac.marketdata.mitch.v4.07.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_jse_itac_marketdata_mitch_v4_07.fields.low_price = ProtoField.new("Low Price", "jse.itac.marketdata.mitch.v4.07.lowprice", ftypes.DOUBLE, nil, nil, nil, "Low price of the instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.market_data_group = ProtoField.new("Market Data Group", "jse.itac.marketdata.mitch.v4.07.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the replay request relates to.")
omi_jse_itac_marketdata_mitch_v4_07.fields.market_order = ProtoField.new("Market Order", "jse.itac.marketdata.mitch.v4.07.marketorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_jse_itac_marketdata_mitch_v4_07.fields.market_order_quantity = ProtoField.new("Market Order Quantity", "jse.itac.marketdata.mitch.v4.07.marketorderquantity", ftypes.UINT32, nil, nil, nil, "Cumulative visible size of market orders.")
omi_jse_itac_marketdata_mitch_v4_07.fields.message_count = ProtoField.new("Message Count", "jse.itac.marketdata.mitch.v4.07.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that follow the header. Zero marks a heartbeat")
omi_jse_itac_marketdata_mitch_v4_07.fields.message_length = ProtoField.new("Message Length", "jse.itac.marketdata.mitch.v4.07.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message including this field")
omi_jse_itac_marketdata_mitch_v4_07.fields.message_type = ProtoField.new("Message Type", "jse.itac.marketdata.mitch.v4.07.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_jse_itac_marketdata_mitch_v4_07.fields.nanosecond = ProtoField.new("Nanosecond", "jse.itac.marketdata.mitch.v4.07.nanosecond", ftypes.UINT32, nil, nil, nil, "Nanoseconds since the last Time message.")
omi_jse_itac_marketdata_mitch_v4_07.fields.negotiated_trades = ProtoField.new("Negotiated Trades", "jse.itac.marketdata.mitch.v4.07.negotiatedtrades", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_jse_itac_marketdata_mitch_v4_07.fields.new_end_time = ProtoField.new("New End Time", "jse.itac.marketdata.mitch.v4.07.newendtime", ftypes.STRING, nil, nil, nil, "New session end time in local server time, formatted HH:MM:SS:sss. Contains only spaces when Session Change Reason is scheduled transition or unavailable.")
omi_jse_itac_marketdata_mitch_v4_07.fields.new_price = ProtoField.new("New Price", "jse.itac.marketdata.mitch.v4.07.newprice", ftypes.DOUBLE, nil, nil, nil, "New limit price of the order.")
omi_jse_itac_marketdata_mitch_v4_07.fields.new_quantity = ProtoField.new("New Quantity", "jse.itac.marketdata.mitch.v4.07.newquantity", ftypes.UINT32, nil, nil, nil, "New displayed quantity of the order.")
omi_jse_itac_marketdata_mitch_v4_07.fields.notional_delta_exposure = ProtoField.new("Notional Delta Exposure", "jse.itac.marketdata.mitch.v4.07.notionaldeltaexposure", ftypes.DOUBLE, nil, nil, nil, "Notional exposure updated by the delta of the option based on trade executions, carrying four implied decimal places rather than eight.")
omi_jse_itac_marketdata_mitch_v4_07.fields.notional_exposure = ProtoField.new("Notional Exposure", "jse.itac.marketdata.mitch.v4.07.notionalexposure", ftypes.DOUBLE, nil, nil, nil, "Notional exposure, carrying four implied decimal places rather than eight.")
omi_jse_itac_marketdata_mitch_v4_07.fields.number_of_trades = ProtoField.new("Number Of Trades", "jse.itac.marketdata.mitch.v4.07.numberoftrades", ftypes.UINT32, nil, nil, nil, "Number of trades for this instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.off_book = ProtoField.new("Off Book", "jse.itac.marketdata.mitch.v4.07.offbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_jse_itac_marketdata_mitch_v4_07.fields.off_book_rfq_trade_type = ProtoField.new("Off Book Rfq Trade Type", "jse.itac.marketdata.mitch.v4.07.offbookrfqtradetype", ftypes.STRING, nil, nil, nil, "Type of off book or request for quote trade. Contains only spaces for on book trades.")
omi_jse_itac_marketdata_mitch_v4_07.fields.off_book_trade_type = ProtoField.new("Off Book Trade Type", "jse.itac.marketdata.mitch.v4.07.offbooktradetype", ftypes.STRING, nil, nil, nil, "Type of off book trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.open_close_indicator = ProtoField.new("Open Close Indicator", "jse.itac.marketdata.mitch.v4.07.opencloseindicator", ftypes.STRING, nil, nil, nil, "How the opening or closing price was derived.")
omi_jse_itac_marketdata_mitch_v4_07.fields.open_interest = ProtoField.new("Open Interest", "jse.itac.marketdata.mitch.v4.07.openinterest", ftypes.DOUBLE, nil, nil, nil, "Open interest of the specified instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.option_type = ProtoField.new("Option Type", "jse.itac.marketdata.mitch.v4.07.optiontype", ftypes.STRING, nil, nil, nil, "Whether the instrument is a call or a put. Contains a space if the instrument is not an option.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_count = ProtoField.new("Order Count", "jse.itac.marketdata.mitch.v4.07.ordercount", ftypes.UINT32, nil, nil, nil, "Number of orders that will be transmitted. Zero if Status is not A, and ignored if Snapshot Type is not Order Book.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_id = ProtoField.new("Order Id", "jse.itac.marketdata.mitch.v4.07.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the order.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_modified_flags = ProtoField.new("Order Modified Flags", "jse.itac.marketdata.mitch.v4.07.ordermodifiedflags", ftypes.STRING, nil, nil, nil, "Whether the modified order retained its priority.")
omi_jse_itac_marketdata_mitch_v4_07.fields.paired_quantity = ProtoField.new("Paired Quantity", "jse.itac.marketdata.mitch.v4.07.pairedquantity", ftypes.UINT32, nil, nil, nil, "Quantity that will be matched at the indicative price.")
omi_jse_itac_marketdata_mitch_v4_07.fields.password = ProtoField.new("Password", "jse.itac.marketdata.mitch.v4.07.password", ftypes.STRING, nil, nil, nil, "Password assigned to the CompID.")
omi_jse_itac_marketdata_mitch_v4_07.fields.previous_close_price = ProtoField.new("Previous Close Price", "jse.itac.marketdata.mitch.v4.07.previouscloseprice", ftypes.DOUBLE, nil, nil, nil, "Previous close price of the instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.price = ProtoField.new("Price", "jse.itac.marketdata.mitch.v4.07.price", ftypes.DOUBLE, nil, nil, nil, "Limit price of the order.")
omi_jse_itac_marketdata_mitch_v4_07.fields.printable = ProtoField.new("Printable", "jse.itac.marketdata.mitch.v4.07.printable", ftypes.STRING, nil, nil, nil, "Whether the execution should be included in trade statistics.")
omi_jse_itac_marketdata_mitch_v4_07.fields.priority_flag = ProtoField.new("Priority Flag", "jse.itac.marketdata.mitch.v4.07.priorityflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_jse_itac_marketdata_mitch_v4_07.fields.pt_amendment_flag = ProtoField.new("Pt Amendment Flag", "jse.itac.marketdata.mitch.v4.07.ptamendmentflag", ftypes.STRING, nil, nil, nil, "Indicates the trade represented by the message has been amended. Carries AMND when set.")
omi_jse_itac_marketdata_mitch_v4_07.fields.pt_cancellation_flag = ProtoField.new("Pt Cancellation Flag", "jse.itac.marketdata.mitch.v4.07.ptcancellationflag", ftypes.STRING, nil, nil, nil, "Indicates the trade represented by the message has been cancelled. Carries CANC when set.")
omi_jse_itac_marketdata_mitch_v4_07.fields.quantity = ProtoField.new("Quantity", "jse.itac.marketdata.mitch.v4.07.quantity", ftypes.UINT32, nil, nil, nil, "Displayed quantity of the order.")
omi_jse_itac_marketdata_mitch_v4_07.fields.reason = ProtoField.new("Reason", "jse.itac.marketdata.mitch.v4.07.reason", ftypes.STRING, nil, nil, nil, "Reason code for the change in session. Contains only spaces if the reason is unknown.")
omi_jse_itac_marketdata_mitch_v4_07.fields.recover_from_time = ProtoField.new("Recover From Time", "jse.itac.marketdata.mitch.v4.07.recoverfromtime", ftypes.STRING, nil, nil, nil, "Sending time of the last processed trade in local server time for Trades, or the last received announcement for News. Ignored for any other snapshot type.")
omi_jse_itac_marketdata_mitch_v4_07.fields.recovery_trade_flags = ProtoField.new("Recovery Trade Flags", "jse.itac.marketdata.mitch.v4.07.recoverytradeflags", ftypes.STRING, nil, nil, nil, "Trade level flags carried on the Recovery Trade message.")
omi_jse_itac_marketdata_mitch_v4_07.fields.regular = ProtoField.new("Regular", "jse.itac.marketdata.mitch.v4.07.regular", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_jse_itac_marketdata_mitch_v4_07.fields.request_id = ProtoField.new("Request Id", "jse.itac.marketdata.mitch.v4.07.requestid", ftypes.UINT32, nil, nil, nil, "Optional identifier used by the client to track requests sent on the recovery channel.")
omi_jse_itac_marketdata_mitch_v4_07.fields.reserve_field = ProtoField.new("Reserve Field", "jse.itac.marketdata.mitch.v4.07.reservefield", ftypes.UINT16, nil, nil, nil, "Reserved for future use.")
omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_2 = ProtoField.new("Reserved 2", "jse.itac.marketdata.mitch.v4.07.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_4 = ProtoField.new("Reserved 4", "jse.itac.marketdata.mitch.v4.07.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved field.")
omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_8 = ProtoField.new("Reserved 8", "jse.itac.marketdata.mitch.v4.07.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_a = ProtoField.new("Reserved A", "jse.itac.marketdata.mitch.v4.07.reserveda", ftypes.BYTES, nil, nil, nil, "Reserved field.")
omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_b = ProtoField.new("Reserved B", "jse.itac.marketdata.mitch.v4.07.reservedb", ftypes.BYTES, nil, nil, nil, "Reserved field.")
omi_jse_itac_marketdata_mitch_v4_07.fields.rfq_id = ProtoField.new("Rfq Id", "jse.itac.marketdata.mitch.v4.07.rfqid", ftypes.STRING, nil, nil, nil, "Unique identifier assigned to each request for quote in the system.")
omi_jse_itac_marketdata_mitch_v4_07.fields.rho = ProtoField.new("Rho", "jse.itac.marketdata.mitch.v4.07.rho", ftypes.DOUBLE, nil, nil, nil, "Rho value of the options trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.seconds = ProtoField.new("Seconds", "jse.itac.marketdata.mitch.v4.07.seconds", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight, in local server time rather than Utc.")
omi_jse_itac_marketdata_mitch_v4_07.fields.segment = ProtoField.new("Segment", "jse.itac.marketdata.mitch.v4.07.segment", ftypes.STRING, nil, nil, nil, "Segment the request relates to. Contains only spaces if it does not relate to a segment.")
omi_jse_itac_marketdata_mitch_v4_07.fields.sequence_number = ProtoField.new("Sequence Number", "jse.itac.marketdata.mitch.v4.07.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number the snapshot should be synchronised with.")
omi_jse_itac_marketdata_mitch_v4_07.fields.session_change_reason = ProtoField.new("Session Change Reason", "jse.itac.marketdata.mitch.v4.07.sessionchangereason", ftypes.UINT8, nil, nil, nil, "Why the session changed.")
omi_jse_itac_marketdata_mitch_v4_07.fields.settlement_method = ProtoField.new("Settlement Method", "jse.itac.marketdata.mitch.v4.07.settlementmethod", ftypes.STRING, nil, nil, nil, "Settlement method of the underlying contract. Contains only spaces if the instrument has no settlement method. Derivative market data groups only.")
omi_jse_itac_marketdata_mitch_v4_07.fields.side = ProtoField.new("Side", "jse.itac.marketdata.mitch.v4.07.side", ftypes.STRING, nil, nil, nil, "Whether the order is a buy or a sell.")
omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_type = ProtoField.new("Snapshot Type", "jse.itac.marketdata.mitch.v4.07.snapshottype", ftypes.UINT8, nil, nil, nil, "Type of snapshot being requested.")
omi_jse_itac_marketdata_mitch_v4_07.fields.splits = ProtoField.new("Splits", "jse.itac.marketdata.mitch.v4.07.splits", ftypes.UINT32, nil, nil, nil, "Cumulative visible orders at the best price, including all market orders during auctions. Zero on a delete action.")
omi_jse_itac_marketdata_mitch_v4_07.fields.statistic_type = ProtoField.new("Statistic Type", "jse.itac.marketdata.mitch.v4.07.statistictype", ftypes.STRING, nil, nil, nil, "Whether the price is an opening or a closing price.")
omi_jse_itac_marketdata_mitch_v4_07.fields.status = ProtoField.new("Status", "jse.itac.marketdata.mitch.v4.07.status", ftypes.STRING, nil, nil, nil, "Status of the login request.")
omi_jse_itac_marketdata_mitch_v4_07.fields.strike_price = ProtoField.new("Strike Price", "jse.itac.marketdata.mitch.v4.07.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of an option. Zero if the instrument is not an option.")
omi_jse_itac_marketdata_mitch_v4_07.fields.sub_book = ProtoField.new("Sub Book", "jse.itac.marketdata.mitch.v4.07.subbook", ftypes.UINT8, nil, nil, nil, "Order book to be cleared.")
omi_jse_itac_marketdata_mitch_v4_07.fields.sub_book_flags = ProtoField.new("Sub Book Flags", "jse.itac.marketdata.mitch.v4.07.subbookflags", ftypes.STRING, nil, nil, nil, "Order books a message relates to, as a bitmask. The document labels this field Sub Book, the same label it gives the single valued order book code on the trade and statistics messages; the two are different encodings. Bit 0 is the rightmost bit of the byte.")
omi_jse_itac_marketdata_mitch_v4_07.fields.symbol = ProtoField.new("Symbol", "jse.itac.marketdata.mitch.v4.07.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_directory_flags = ProtoField.new("Symbol Directory Flags", "jse.itac.marketdata.mitch.v4.07.symboldirectoryflags", ftypes.STRING, nil, nil, nil, "Instrument level flags carried on the Symbol Directory message.")
omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_status = ProtoField.new("Symbol Status", "jse.itac.marketdata.mitch.v4.07.symbolstatus", ftypes.STRING, nil, nil, nil, "Status of the instrument. Contains a space when the instrument is active.")
omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_status_flags = ProtoField.new("Symbol Status Flags", "jse.itac.marketdata.mitch.v4.07.symbolstatusflags", ftypes.STRING, nil, nil, nil, "Reserved for future use.")
omi_jse_itac_marketdata_mitch_v4_07.fields.text = ProtoField.new("Text", "jse.itac.marketdata.mitch.v4.07.text", ftypes.STRING, nil, nil, nil, "Text of the announcement.")
omi_jse_itac_marketdata_mitch_v4_07.fields.theoretical_price = ProtoField.new("Theoretical Price", "jse.itac.marketdata.mitch.v4.07.theoreticalprice", ftypes.DOUBLE, nil, nil, nil, "Theoretical price of the options trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.theta = ProtoField.new("Theta", "jse.itac.marketdata.mitch.v4.07.theta", ftypes.DOUBLE, nil, nil, nil, "Theta value of the options trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.tidm = ProtoField.new("Tidm", "jse.itac.marketdata.mitch.v4.07.tidm", ftypes.STRING, nil, nil, nil, "Tradable Instrument Display Mnemonic. The revision history records that this field is reclassified as reserved at release 7.8.")
omi_jse_itac_marketdata_mitch_v4_07.fields.time = ProtoField.new("Time", "jse.itac.marketdata.mitch.v4.07.time", ftypes.STRING, nil, nil, nil, "Time the announcement was published, in local server time rather than Utc.")
omi_jse_itac_marketdata_mitch_v4_07.fields.trade_condition_flag = ProtoField.new("Trade Condition Flag", "jse.itac.marketdata.mitch.v4.07.tradeconditionflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_jse_itac_marketdata_mitch_v4_07.fields.trade_date = ProtoField.new("Trade Date", "jse.itac.marketdata.mitch.v4.07.tradedate", ftypes.STRING, nil, nil, nil, "Date the off book trade was agreed between the firms.")
omi_jse_itac_marketdata_mitch_v4_07.fields.trade_flags = ProtoField.new("Trade Flags", "jse.itac.marketdata.mitch.v4.07.tradeflags", ftypes.STRING, nil, nil, nil, "Trade level flags carried on the Trade message.")
omi_jse_itac_marketdata_mitch_v4_07.fields.trade_id = ProtoField.new("Trade Id", "jse.itac.marketdata.mitch.v4.07.tradeid", ftypes.UINT64, nil, nil, nil, "Unique identifier of the trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.trade_sub_type = ProtoField.new("Trade Sub Type", "jse.itac.marketdata.mitch.v4.07.tradesubtype", ftypes.STRING, nil, nil, nil, "Type of request for quote trade. Applicable only when Sub Book is negotiated trades.")
omi_jse_itac_marketdata_mitch_v4_07.fields.trade_time = ProtoField.new("Trade Time", "jse.itac.marketdata.mitch.v4.07.tradetime", ftypes.STRING, nil, nil, nil, "Time the off book trade was agreed between the firms, in local server time.")
omi_jse_itac_marketdata_mitch_v4_07.fields.trading_status = ProtoField.new("Trading Status", "jse.itac.marketdata.mitch.v4.07.tradingstatus", ftypes.STRING, nil, nil, nil, "Indicated only when the message is sent as a book level complete and the Snapshot Type is Order Book or Statistics.")
omi_jse_itac_marketdata_mitch_v4_07.fields.turnover = ProtoField.new("Turnover", "jse.itac.marketdata.mitch.v4.07.turnover", ftypes.DOUBLE, nil, nil, nil, "Turnover of the instrument, carrying four implied decimal places rather than eight.")
omi_jse_itac_marketdata_mitch_v4_07.fields.underlying = ProtoField.new("Underlying", "jse.itac.marketdata.mitch.v4.07.underlying", ftypes.STRING, nil, nil, nil, "Symbol of the underlying instrument. Contains only spaces if the instrument is not a derivative.")
omi_jse_itac_marketdata_mitch_v4_07.fields.underlying_reference_price = ProtoField.new("Underlying Reference Price", "jse.itac.marketdata.mitch.v4.07.underlyingreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Underlying reference price related to the converted value calculated upon an options instrument trade execution. Blank for equity instruments.")
omi_jse_itac_marketdata_mitch_v4_07.fields.underlyings = ProtoField.new("Underlyings", "jse.itac.marketdata.mitch.v4.07.underlyings", ftypes.STRING, nil, nil, nil, "Pipe separated list of the symbols of the underlyings the announcement relates to.")
omi_jse_itac_marketdata_mitch_v4_07.fields.unused_2 = ProtoField.new("Unused 2", "jse.itac.marketdata.mitch.v4.07.unused2", ftypes.UINT8, nil, base.DEC, 0xC0, "Unused")
omi_jse_itac_marketdata_mitch_v4_07.fields.unused_3 = ProtoField.new("Unused 3", "jse.itac.marketdata.mitch.v4.07.unused3", ftypes.UINT8, nil, base.DEC, 0x1C, "Unused")
omi_jse_itac_marketdata_mitch_v4_07.fields.unused_4 = ProtoField.new("Unused 4", "jse.itac.marketdata.mitch.v4.07.unused4", ftypes.UINT8, nil, base.DEC, 0x0F, "Unused")
omi_jse_itac_marketdata_mitch_v4_07.fields.unused_5 = ProtoField.new("Unused 5", "jse.itac.marketdata.mitch.v4.07.unused5", ftypes.UINT8, nil, base.DEC, 0xF8, "Unused")
omi_jse_itac_marketdata_mitch_v4_07.fields.unused_6 = ProtoField.new("Unused 6", "jse.itac.marketdata.mitch.v4.07.unused6", ftypes.UINT64, nil, base.DEC, 0xFC, "Unused")
omi_jse_itac_marketdata_mitch_v4_07.fields.unused_7 = ProtoField.new("Unused 7", "jse.itac.marketdata.mitch.v4.07.unused7", ftypes.UINT8, nil, base.DEC, 0xFE, "Unused")
omi_jse_itac_marketdata_mitch_v4_07.fields.unused_8 = ProtoField.new("Unused 8", "jse.itac.marketdata.mitch.v4.07.unused8", ftypes.UINT8, nil, base.DEC, 0xFF, "Unused")
omi_jse_itac_marketdata_mitch_v4_07.fields.urgency = ProtoField.new("Urgency", "jse.itac.marketdata.mitch.v4.07.urgency", ftypes.STRING, nil, nil, nil, "Priority of the announcement.")
omi_jse_itac_marketdata_mitch_v4_07.fields.username = ProtoField.new("Username", "jse.itac.marketdata.mitch.v4.07.username", ftypes.STRING, nil, nil, nil, "CompID assigned to the client.")
omi_jse_itac_marketdata_mitch_v4_07.fields.vega = ProtoField.new("Vega", "jse.itac.marketdata.mitch.v4.07.vega", ftypes.DOUBLE, nil, nil, nil, "Vega value of the options trade.")
omi_jse_itac_marketdata_mitch_v4_07.fields.venue_of_execution = ProtoField.new("Venue Of Execution", "jse.itac.marketdata.mitch.v4.07.venueofexecution", ftypes.STRING, nil, nil, nil, "Identification of the venue where the trade was executed, derived from the instrument level parameter Security Exchange.")
omi_jse_itac_marketdata_mitch_v4_07.fields.volatility = ProtoField.new("Volatility", "jse.itac.marketdata.mitch.v4.07.volatility", ftypes.DOUBLE, nil, nil, nil, "Converted volatility of the executed price of the options instrument. Blank for equity instruments.")
omi_jse_itac_marketdata_mitch_v4_07.fields.volume = ProtoField.new("Volume", "jse.itac.marketdata.mitch.v4.07.volume", ftypes.UINT32, nil, nil, nil, "Volume of the instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.vwap = ProtoField.new("Vwap", "jse.itac.marketdata.mitch.v4.07.vwap", ftypes.DOUBLE, nil, nil, nil, "Volume weighted average price of the instrument.")

-- Jse Itac MarketData Mitch 4.07 Framing
omi_jse_itac_marketdata_mitch_v4_07.fields.message = ProtoField.new("Message", "jse.itac.marketdata.mitch.v4.07.message", ftypes.STRING, nil, nil, nil, "Jse Mitch Udp Message")
omi_jse_itac_marketdata_mitch_v4_07.fields.message_header = ProtoField.new("Message Header", "jse.itac.marketdata.mitch.v4.07.messageheader", ftypes.STRING, nil, nil, nil, "Jse Mitch Udp Message Header")
omi_jse_itac_marketdata_mitch_v4_07.fields.packet = ProtoField.new("Packet", "jse.itac.marketdata.mitch.v4.07.packet", ftypes.STRING, nil, nil, nil, "Jse Mitch Udp Packet")
omi_jse_itac_marketdata_mitch_v4_07.fields.unit_header = ProtoField.new("Unit Header", "jse.itac.marketdata.mitch.v4.07.unitheader", ftypes.STRING, nil, nil, nil, "Jse Mitch Udp Unit Header")

-- Jse Itac MarketData 4.07 Application Messages
omi_jse_itac_marketdata_mitch_v4_07.fields.add_attributed_order_message = ProtoField.new("Add Attributed Order Message", "jse.itac.marketdata.mitch.v4.07.addattributedordermessage", ftypes.STRING, nil, nil, nil, "Sent when an order carrying the identity of the submitting firm is added to the order book.")
omi_jse_itac_marketdata_mitch_v4_07.fields.add_order_message = ProtoField.new("Add Order Message", "jse.itac.marketdata.mitch.v4.07.addordermessage", ftypes.STRING, nil, nil, nil, "Sent when an order is added to the order book.")
omi_jse_itac_marketdata_mitch_v4_07.fields.auction_info_message = ProtoField.new("Auction Info Message", "jse.itac.marketdata.mitch.v4.07.auctioninfomessage", ftypes.STRING, nil, nil, nil, "Disseminates the indicative price and paired quantity of an instrument in an auction call.")
omi_jse_itac_marketdata_mitch_v4_07.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "jse.itac.marketdata.mitch.v4.07.auctiontrademessage", ftypes.STRING, nil, nil, nil, "Sent for a trade that results from an auction uncrossing.")
omi_jse_itac_marketdata_mitch_v4_07.fields.extended_statistics_message = ProtoField.new("Extended Statistics Message", "jse.itac.marketdata.mitch.v4.07.extendedstatisticsmessage", ftypes.STRING, nil, nil, nil, "Disseminates the intraday statistics of an instrument. Values that are not set or have been withdrawn are negative, except Volume and Number of Trades which are zero.")
omi_jse_itac_marketdata_mitch_v4_07.fields.indicative_quote_info_message = ProtoField.new("Indicative Quote Info Message", "jse.itac.marketdata.mitch.v4.07.indicativequoteinfomessage", ftypes.STRING, nil, nil, nil, "Disseminates the indicative bid and offer of a request for quote.")
omi_jse_itac_marketdata_mitch_v4_07.fields.login_request_message = ProtoField.new("Login Request Message", "jse.itac.marketdata.mitch.v4.07.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by the client to log in to the market data gateway.")
omi_jse_itac_marketdata_mitch_v4_07.fields.login_response_message = ProtoField.new("Login Response Message", "jse.itac.marketdata.mitch.v4.07.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the server in response to a Login Request.")
omi_jse_itac_marketdata_mitch_v4_07.fields.logout_request_message = ProtoField.new("Logout Request Message", "jse.itac.marketdata.mitch.v4.07.logoutrequestmessage", ftypes.BYTES, nil, nil, nil, "Sent by the client to log out of the market data gateway. Carries no fields beyond the message header.")
omi_jse_itac_marketdata_mitch_v4_07.fields.news_message = ProtoField.new("News Message", "jse.itac.marketdata.mitch.v4.07.newsmessage", ftypes.STRING, nil, nil, nil, "Carries an exchange announcement and the instruments it relates to.")
omi_jse_itac_marketdata_mitch_v4_07.fields.off_book_trade_message = ProtoField.new("Off Book Trade Message", "jse.itac.marketdata.mitch.v4.07.offbooktrademessage", ftypes.STRING, nil, nil, nil, "Sent for a trade agreed away from the order book and reported to the exchange.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_book_clear_message = ProtoField.new("Order Book Clear Message", "jse.itac.marketdata.mitch.v4.07.orderbookclearmessage", ftypes.STRING, nil, nil, nil, "Sent to instruct the recipient to discard every order held for an instrument on the named book.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "jse.itac.marketdata.mitch.v4.07.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "Sent when an order is removed from the order book.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_executed_message = ProtoField.new("Order Executed Message", "jse.itac.marketdata.mitch.v4.07.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Sent when an order on the book executes in full or in part at its display price.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_executed_with_price_size_message = ProtoField.new("Order Executed With Price Size Message", "jse.itac.marketdata.mitch.v4.07.orderexecutedwithpricesizemessage", ftypes.STRING, nil, nil, nil, "Sent when an order on the book executes at a price other than its display price, or when the execution is not printable.")
omi_jse_itac_marketdata_mitch_v4_07.fields.order_modified_message = ProtoField.new("Order Modified Message", "jse.itac.marketdata.mitch.v4.07.ordermodifiedmessage", ftypes.STRING, nil, nil, nil, "Sent when the quantity or price of an order on the book changes.")
omi_jse_itac_marketdata_mitch_v4_07.fields.recovery_trade_message = ProtoField.new("Recovery Trade Message", "jse.itac.marketdata.mitch.v4.07.recoverytrademessage", ftypes.STRING, nil, nil, nil, "Sent on the recovery channel in place of the individual trade messages, carrying every trade shape in one layout.")
omi_jse_itac_marketdata_mitch_v4_07.fields.replay_request_message = ProtoField.new("Replay Request Message", "jse.itac.marketdata.mitch.v4.07.replayrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by the client on the replay channel to request retransmission of a range of messages.")
omi_jse_itac_marketdata_mitch_v4_07.fields.replay_response_message = ProtoField.new("Replay Response Message", "jse.itac.marketdata.mitch.v4.07.replayresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the server in response to a Replay Request.")
omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_complete_message = ProtoField.new("Snapshot Complete Message", "jse.itac.marketdata.mitch.v4.07.snapshotcompletemessage", ftypes.STRING, nil, nil, nil, "Sent by the server to mark the end of a snapshot.")
omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_request_message = ProtoField.new("Snapshot Request Message", "jse.itac.marketdata.mitch.v4.07.snapshotrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by the client on the recovery channel to request a snapshot of current state.")
omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_response_message = ProtoField.new("Snapshot Response Message", "jse.itac.marketdata.mitch.v4.07.snapshotresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the server in response to a Snapshot Request.")
omi_jse_itac_marketdata_mitch_v4_07.fields.statistics_message = ProtoField.new("Statistics Message", "jse.itac.marketdata.mitch.v4.07.statisticsmessage", ftypes.STRING, nil, nil, nil, "Disseminates the opening or closing price of an instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_directory_message = ProtoField.new("Symbol Directory Message", "jse.itac.marketdata.mitch.v4.07.symboldirectorymessage", ftypes.STRING, nil, nil, nil, "Disseminates the reference data of each instrument carried on the feed. The six fields from Leg 1 Symbol onward are published only on the derivative market data groups; on the equity market data groups the message ends after Corporate Action.")
omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_status_message = ProtoField.new("Symbol Status Message", "jse.itac.marketdata.mitch.v4.07.symbolstatusmessage", ftypes.STRING, nil, nil, nil, "Disseminates a change in the trading status of an instrument.")
omi_jse_itac_marketdata_mitch_v4_07.fields.system_event_message = ProtoField.new("System Event Message", "jse.itac.marketdata.mitch.v4.07.systemeventmessage", ftypes.STRING, nil, nil, nil, "Sent to signal the start and end of the trading day.")
omi_jse_itac_marketdata_mitch_v4_07.fields.time_message = ProtoField.new("Time Message", "jse.itac.marketdata.mitch.v4.07.timemessage", ftypes.STRING, nil, nil, nil, "Sent for every second in which at least one application message is generated. All subsequent messages carry a nanosecond offset from this time.")
omi_jse_itac_marketdata_mitch_v4_07.fields.top_of_book_message = ProtoField.new("Top Of Book Message", "jse.itac.marketdata.mitch.v4.07.topofbookmessage", ftypes.STRING, nil, nil, nil, "Disseminates the best price on one side of an instrument for recipients that do not maintain an order by order book.")
omi_jse_itac_marketdata_mitch_v4_07.fields.trade_message = ProtoField.new("Trade Message", "jse.itac.marketdata.mitch.v4.07.trademessage", ftypes.STRING, nil, nil, nil, "Sent for a trade that does not result from an order resting on a displayed order book.")

-- Jse Itac MarketData Mitch 4.07 Generated Fields
omi_jse_itac_marketdata_mitch_v4_07.fields.message_index = ProtoField.new("Message Index", "jse.itac.marketdata.mitch.v4.07.messageindex", ftypes.UINT16)
omi_jse_itac_marketdata_mitch_v4_07.fields.timestamp = ProtoField.new("Timestamp", "jse.itac.marketdata.mitch.v4.07.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_jse_itac_marketdata_mitch_v4_07.experts.undecoded = ProtoExpert.new("jse.itac.marketdata.mitch.v4.07.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_jse_itac_marketdata_mitch_v4_07.experts.trailing_bytes = ProtoExpert.new("jse.itac.marketdata.mitch.v4.07.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_jse_itac_marketdata_mitch_v4_07.experts.message_length_too_small = ProtoExpert.new("jse.itac.marketdata.mitch.v4.07.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_jse_itac_marketdata_mitch_v4_07.experts.uncounted = ProtoExpert.new("jse.itac.marketdata.mitch.v4.07.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Jse Itac MarketData Mitch 4.07 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
jse_itac_marketdata_mitch_v4_07.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Jse Itac MarketData Mitch 4.07 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Jse Itac MarketData Mitch 4.07 Show Options
omi_jse_itac_marketdata_mitch_v4_07.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_jse_itac_marketdata_mitch_v4_07.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_jse_itac_marketdata_mitch_v4_07.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_jse_itac_marketdata_mitch_v4_07.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_jse_itac_marketdata_mitch_v4_07.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_jse_itac_marketdata_mitch_v4_07.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_jse_itac_marketdata_mitch_v4_07.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_jse_itac_marketdata_mitch_v4_07.prefs.show_application_messages then
    show.application_messages = omi_jse_itac_marketdata_mitch_v4_07.prefs.show_application_messages
  end
  if show.headers ~= omi_jse_itac_marketdata_mitch_v4_07.prefs.show_headers then
    show.headers = omi_jse_itac_marketdata_mitch_v4_07.prefs.show_headers
  end
  if show.padding ~= omi_jse_itac_marketdata_mitch_v4_07.prefs.show_padding then
    show.padding = omi_jse_itac_marketdata_mitch_v4_07.prefs.show_padding
  end
  if show.structs ~= omi_jse_itac_marketdata_mitch_v4_07.prefs.show_structs then
    show.structs = omi_jse_itac_marketdata_mitch_v4_07.prefs.show_structs
  end
  if show.indexes ~= omi_jse_itac_marketdata_mitch_v4_07.prefs.show_indexes then
    show.indexes = omi_jse_itac_marketdata_mitch_v4_07.prefs.show_indexes
  end
  if jse_itac_marketdata_mitch_v4_07.timestamp_format ~= omi_jse_itac_marketdata_mitch_v4_07.prefs.timestamp_format then
    jse_itac_marketdata_mitch_v4_07.timestamp_format = omi_jse_itac_marketdata_mitch_v4_07.prefs.timestamp_format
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
jse_itac_marketdata_mitch_v4_07.conversation = {}
jse_itac_marketdata_mitch_v4_07.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
jse_itac_marketdata_mitch_v4_07.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
jse_itac_marketdata_mitch_v4_07.conversation.data = function(packet)
  local key = jse_itac_marketdata_mitch_v4_07.conversation.key(packet)
  local data = jse_itac_marketdata_mitch_v4_07.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    jse_itac_marketdata_mitch_v4_07.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
jse_itac_marketdata_mitch_v4_07.conversation.current = nil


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
-- Jse Itac MarketData Mitch 4.07 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Action: Whether the update revises or removes the price level.

jse_itac_marketdata_mitch_v4_07.action = {}

-- Size: Action
jse_itac_marketdata_mitch_v4_07.action.size = 1

-- Parse: Action
jse_itac_marketdata_mitch_v4_07.action.parse = TvbRange.string

-- Display: Action
jse_itac_marketdata_mitch_v4_07.action.labels = {
  ["1"] = "Action: Update (1)",
  ["2"] = "Action: Delete (2)",
}

jse_itac_marketdata_mitch_v4_07.action.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
jse_itac_marketdata_mitch_v4_07.action.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.action.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.action.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Action Type: Whether the message reports a trade or the cancellation of one.

jse_itac_marketdata_mitch_v4_07.action_type = {}

-- Size: Action Type
jse_itac_marketdata_mitch_v4_07.action_type.size = 1

-- Parse: Action Type
jse_itac_marketdata_mitch_v4_07.action_type.parse = TvbRange.string

-- Display: Action Type
jse_itac_marketdata_mitch_v4_07.action_type.labels = {
  ["C"] = "Action Type: Cancelled Trade (C)",
  ["N"] = "Action Type: Trade (N)",
}

jse_itac_marketdata_mitch_v4_07.action_type.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.action_type.labels[value] or "Action Type: Unknown("..value..")"
end

-- Dissect: Action Type
jse_itac_marketdata_mitch_v4_07.action_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.action_type.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.action_type.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.action_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.action_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attribution: Identity of the firm that submitted the order.

jse_itac_marketdata_mitch_v4_07.attribution = {}

-- Size: Attribution
jse_itac_marketdata_mitch_v4_07.attribution.size = 11

-- Display: Attribution
jse_itac_marketdata_mitch_v4_07.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
jse_itac_marketdata_mitch_v4_07.attribution.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Type of auction that produced the trade.

jse_itac_marketdata_mitch_v4_07.auction_type = {}

-- Size: Auction Type
jse_itac_marketdata_mitch_v4_07.auction_type.size = 1

-- Display: Auction Type
jse_itac_marketdata_mitch_v4_07.auction_type.labels = {
  ["C"] = "Auction Type: Closing Auction (C)",
  ["O"] = "Auction Type: Opening Auction (O)",
  ["A"] = "Auction Type: Volatility Auction (A)",
  ["E"] = "Auction Type: Re Opening Auction (E)",
  ["K"] = "Auction Type: Intra Day Auction (K)",
  ["L"] = "Auction Type: Futures Close Out Auction (L)",
  ["D"] = "Auction Type: End Of Day Volume Auction Call (D)",
}

jse_itac_marketdata_mitch_v4_07.auction_type.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
jse_itac_marketdata_mitch_v4_07.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = jse_itac_marketdata_mitch_v4_07.auction_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Auction Type: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book Level: Whether the book being cleared is order by order or top of book.

jse_itac_marketdata_mitch_v4_07.book_level = {}

-- Size: Book Level
jse_itac_marketdata_mitch_v4_07.book_level.size = 1

-- Parse: Book Level
jse_itac_marketdata_mitch_v4_07.book_level.parse = TvbRange.string

-- Display: Book Level
jse_itac_marketdata_mitch_v4_07.book_level.labels = {
  ["0"] = "Book Level: Market By Order (0)",
  ["1"] = "Book Level: Top Of Book (1)",
}

jse_itac_marketdata_mitch_v4_07.book_level.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.book_level.labels[value] or "Book Level: Unknown("..value..")"
end

-- Dissect: Book Level
jse_itac_marketdata_mitch_v4_07.book_level.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.book_level.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.book_level.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.book_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.book_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book Type: Order book the status applies to.

jse_itac_marketdata_mitch_v4_07.book_type = {}

-- Size: Book Type
jse_itac_marketdata_mitch_v4_07.book_type.size = 1

-- Parse: Book Type
jse_itac_marketdata_mitch_v4_07.book_type.parse = TvbRange.uint

-- Display: Book Type
jse_itac_marketdata_mitch_v4_07.book_type.labels = {
  [1] = "Book Type: On Book (1)",
  [2] = "Book Type: Off Book (2)",
  [9] = "Book Type: Bulletin Board (9)",
  [11] = "Book Type: Negotiated Trades (11)",
  [51] = "Book Type: Fx Auction (51)",
}

jse_itac_marketdata_mitch_v4_07.book_type.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
jse_itac_marketdata_mitch_v4_07.book_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.book_type.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.book_type.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Multiplier: Multiplier of the instrument. Zero if the instrument has no contract
-- multiplier. Derivative market data groups only.

jse_itac_marketdata_mitch_v4_07.contract_multiplier = {}

-- Size: Contract Multiplier
jse_itac_marketdata_mitch_v4_07.contract_multiplier.size = 8

-- Parse: Contract Multiplier
jse_itac_marketdata_mitch_v4_07.contract_multiplier.parse = TvbRange.le_int64

-- Display: Contract Multiplier
jse_itac_marketdata_mitch_v4_07.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Translate: Contract Multiplier
jse_itac_marketdata_mitch_v4_07.contract_multiplier.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Contract Multiplier
jse_itac_marketdata_mitch_v4_07.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.contract_multiplier.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.contract_multiplier.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.contract_multiplier.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corporate Action: Ex marker and annotation information associated with the instrument, if any.

jse_itac_marketdata_mitch_v4_07.corporate_action = {}

-- Size: Corporate Action
jse_itac_marketdata_mitch_v4_07.corporate_action.size = 189

-- Display: Corporate Action
jse_itac_marketdata_mitch_v4_07.corporate_action.display = function(value)
  return "Corporate Action: "..value
end

-- Dissect: Corporate Action
jse_itac_marketdata_mitch_v4_07.corporate_action.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.corporate_action.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.corporate_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.corporate_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count: Number of messages to be resent.

jse_itac_marketdata_mitch_v4_07.count = {}

-- Size: Count
jse_itac_marketdata_mitch_v4_07.count.size = 2

-- Parse: Count
jse_itac_marketdata_mitch_v4_07.count.parse = TvbRange.le_uint

-- Display: Count
jse_itac_marketdata_mitch_v4_07.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
jse_itac_marketdata_mitch_v4_07.count.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.count.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.count.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon: Rate of interest applied to the face value, as a percentage where 0.05 represents five
-- percent. Zero if the instrument is not a fixed income instrument.

jse_itac_marketdata_mitch_v4_07.coupon = {}

-- Size: Coupon
jse_itac_marketdata_mitch_v4_07.coupon.size = 8

-- Parse: Coupon
jse_itac_marketdata_mitch_v4_07.coupon.parse = TvbRange.le_int64

-- Display: Coupon
jse_itac_marketdata_mitch_v4_07.coupon.display = function(value)
  return "Coupon: "..value
end

-- Translate: Coupon
jse_itac_marketdata_mitch_v4_07.coupon.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Coupon
jse_itac_marketdata_mitch_v4_07.coupon.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.coupon.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.coupon.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.coupon.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.coupon.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.coupon, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delta: Delta value of the options trade.

jse_itac_marketdata_mitch_v4_07.delta = {}

-- Size: Delta
jse_itac_marketdata_mitch_v4_07.delta.size = 8

-- Parse: Delta
jse_itac_marketdata_mitch_v4_07.delta.parse = TvbRange.le_int64

-- Display: Delta
jse_itac_marketdata_mitch_v4_07.delta.display = function(value)
  return "Delta: "..value
end

-- Translate: Delta
jse_itac_marketdata_mitch_v4_07.delta.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Delta
jse_itac_marketdata_mitch_v4_07.delta.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.delta.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.delta.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.delta.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Quantity: Displayed quantity of the order after the execution.

jse_itac_marketdata_mitch_v4_07.display_quantity = {}

-- Size: Display Quantity
jse_itac_marketdata_mitch_v4_07.display_quantity.size = 4

-- Parse: Display Quantity
jse_itac_marketdata_mitch_v4_07.display_quantity.parse = TvbRange.le_uint

-- Display: Display Quantity
jse_itac_marketdata_mitch_v4_07.display_quantity.display = function(value)
  return "Display Quantity: "..value
end

-- Dissect: Display Quantity
jse_itac_marketdata_mitch_v4_07.display_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.display_quantity.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.display_quantity.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.display_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.display_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: The system event being signalled.

jse_itac_marketdata_mitch_v4_07.event_code = {}

-- Size: Event Code
jse_itac_marketdata_mitch_v4_07.event_code.size = 1

-- Parse: Event Code
jse_itac_marketdata_mitch_v4_07.event_code.parse = TvbRange.string

-- Display: Event Code
jse_itac_marketdata_mitch_v4_07.event_code.labels = {
  ["C"] = "Event Code: End Of Day (C)",
  ["O"] = "Event Code: Start Of Day (O)",
}

jse_itac_marketdata_mitch_v4_07.event_code.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
jse_itac_marketdata_mitch_v4_07.event_code.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.event_code.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.event_code.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Quantity executed.

jse_itac_marketdata_mitch_v4_07.executed_quantity = {}

-- Size: Executed Quantity
jse_itac_marketdata_mitch_v4_07.executed_quantity.size = 4

-- Parse: Executed Quantity
jse_itac_marketdata_mitch_v4_07.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
jse_itac_marketdata_mitch_v4_07.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
jse_itac_marketdata_mitch_v4_07.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.executed_quantity.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.executed_quantity.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Style: Exercise style of an options instrument. Contains a space if the instrument is
-- not an option. Derivative market data groups only.

jse_itac_marketdata_mitch_v4_07.exercise_style = {}

-- Size: Exercise Style
jse_itac_marketdata_mitch_v4_07.exercise_style.size = 1

-- Parse: Exercise Style
jse_itac_marketdata_mitch_v4_07.exercise_style.parse = TvbRange.string

-- Display: Exercise Style
jse_itac_marketdata_mitch_v4_07.exercise_style.display = function(value)
  if value == " " then
    return "Exercise Style: Not An Option (<whitespace>)"
  end
  if value == "A" then
    return "Exercise Style: American (A)"
  end
  if value == "E" then
    return "Exercise Style: European (E)"
  end

  return "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
jse_itac_marketdata_mitch_v4_07.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.exercise_style.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.exercise_style.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Date the instrument expires or matures. Contains only spaces if the instrument
-- is not a derivative or fixed income instrument.

jse_itac_marketdata_mitch_v4_07.expiration_date = {}

-- Size: Expiration Date
jse_itac_marketdata_mitch_v4_07.expiration_date.size = 8

-- Display: Expiration Date
jse_itac_marketdata_mitch_v4_07.expiration_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Expiration Date: No Value"
  end

  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
jse_itac_marketdata_mitch_v4_07.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.expiration_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Expiration Date: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Message: Sequence number of the first message in the range to be retransmitted.

jse_itac_marketdata_mitch_v4_07.first_message = {}

-- Size: First Message
jse_itac_marketdata_mitch_v4_07.first_message.size = 4

-- Parse: First Message
jse_itac_marketdata_mitch_v4_07.first_message.parse = TvbRange.le_uint

-- Display: First Message
jse_itac_marketdata_mitch_v4_07.first_message.display = function(value)
  return "First Message: "..value
end

-- Dissect: First Message
jse_itac_marketdata_mitch_v4_07.first_message.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.first_message.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.first_message.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.first_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.first_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gamma: Gamma value of the options trade.

jse_itac_marketdata_mitch_v4_07.gamma = {}

-- Size: Gamma
jse_itac_marketdata_mitch_v4_07.gamma.size = 8

-- Parse: Gamma
jse_itac_marketdata_mitch_v4_07.gamma.parse = TvbRange.le_int64

-- Display: Gamma
jse_itac_marketdata_mitch_v4_07.gamma.display = function(value)
  return "Gamma: "..value
end

-- Translate: Gamma
jse_itac_marketdata_mitch_v4_07.gamma.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Gamma
jse_itac_marketdata_mitch_v4_07.gamma.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.gamma.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.gamma.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.gamma.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.gamma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.gamma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Headline: Headline or subject of the announcement.

jse_itac_marketdata_mitch_v4_07.headline = {}

-- Size: Headline
jse_itac_marketdata_mitch_v4_07.headline.size = 100

-- Display: Headline
jse_itac_marketdata_mitch_v4_07.headline.display = function(value)
  return "Headline: "..value
end

-- Dissect: Headline
jse_itac_marketdata_mitch_v4_07.headline.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.headline.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.headline.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.headline, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: High price of the instrument.

jse_itac_marketdata_mitch_v4_07.high_price = {}

-- Size: High Price
jse_itac_marketdata_mitch_v4_07.high_price.size = 8

-- Parse: High Price
jse_itac_marketdata_mitch_v4_07.high_price.parse = TvbRange.le_int64

-- Display: High Price
jse_itac_marketdata_mitch_v4_07.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
jse_itac_marketdata_mitch_v4_07.high_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: High Price
jse_itac_marketdata_mitch_v4_07.high_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.high_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.high_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.high_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: Direction of the imbalance, or that there are insufficient orders for the
-- auction.

jse_itac_marketdata_mitch_v4_07.imbalance_direction = {}

-- Size: Imbalance Direction
jse_itac_marketdata_mitch_v4_07.imbalance_direction.size = 1

-- Parse: Imbalance Direction
jse_itac_marketdata_mitch_v4_07.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
jse_itac_marketdata_mitch_v4_07.imbalance_direction.labels = {
  ["O"] = "Imbalance Direction: Insufficient Orders For Auction (O)",
}

jse_itac_marketdata_mitch_v4_07.imbalance_direction.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
jse_itac_marketdata_mitch_v4_07.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.imbalance_direction.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.imbalance_direction.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Bid Price: Indicative price of the quotes on the buy side for the request for quote.

jse_itac_marketdata_mitch_v4_07.indicative_bid_price = {}

-- Size: Indicative Bid Price
jse_itac_marketdata_mitch_v4_07.indicative_bid_price.size = 8

-- Parse: Indicative Bid Price
jse_itac_marketdata_mitch_v4_07.indicative_bid_price.parse = TvbRange.le_int64

-- Display: Indicative Bid Price
jse_itac_marketdata_mitch_v4_07.indicative_bid_price.display = function(value)
  return "Indicative Bid Price: "..value
end

-- Translate: Indicative Bid Price
jse_itac_marketdata_mitch_v4_07.indicative_bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Indicative Bid Price
jse_itac_marketdata_mitch_v4_07.indicative_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.indicative_bid_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.indicative_bid_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.indicative_bid_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.indicative_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.indicative_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Offer Price: Indicative price of the quotes on the sell side for the request for
-- quote.

jse_itac_marketdata_mitch_v4_07.indicative_offer_price = {}

-- Size: Indicative Offer Price
jse_itac_marketdata_mitch_v4_07.indicative_offer_price.size = 8

-- Parse: Indicative Offer Price
jse_itac_marketdata_mitch_v4_07.indicative_offer_price.parse = TvbRange.le_int64

-- Display: Indicative Offer Price
jse_itac_marketdata_mitch_v4_07.indicative_offer_price.display = function(value)
  return "Indicative Offer Price: "..value
end

-- Translate: Indicative Offer Price
jse_itac_marketdata_mitch_v4_07.indicative_offer_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Indicative Offer Price
jse_itac_marketdata_mitch_v4_07.indicative_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.indicative_offer_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.indicative_offer_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.indicative_offer_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.indicative_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.indicative_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Instrument the request relates to. Contains only spaces if it does not relate to
-- an instrument and the Segment field is populated.

jse_itac_marketdata_mitch_v4_07.instrument_id = {}

-- Size: Instrument Id
jse_itac_marketdata_mitch_v4_07.instrument_id.size = 4

-- Parse: Instrument Id
jse_itac_marketdata_mitch_v4_07.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
jse_itac_marketdata_mitch_v4_07.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
jse_itac_marketdata_mitch_v4_07.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.instrument_id.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.instrument_id.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Sub Category: Instrument sub category the instrument belongs to. Derivative market
-- data groups only.

jse_itac_marketdata_mitch_v4_07.instrument_sub_category = {}

-- Size: Instrument Sub Category
jse_itac_marketdata_mitch_v4_07.instrument_sub_category.size = 30

-- Display: Instrument Sub Category
jse_itac_marketdata_mitch_v4_07.instrument_sub_category.display = function(value)
  return "Instrument Sub Category: "..value
end

-- Dissect: Instrument Sub Category
jse_itac_marketdata_mitch_v4_07.instrument_sub_category.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.instrument_sub_category.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.instrument_sub_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.instrument_sub_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instruments: Pipe separated list of the instruments the announcement was sent for.

jse_itac_marketdata_mitch_v4_07.instruments = {}

-- Size: Instruments
jse_itac_marketdata_mitch_v4_07.instruments.size = 100

-- Display: Instruments
jse_itac_marketdata_mitch_v4_07.instruments.display = function(value)
  return "Instruments: "..value
end

-- Dissect: Instruments
jse_itac_marketdata_mitch_v4_07.instruments.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.instruments.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.instruments.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.instruments, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: International Securities Identifying Number.

jse_itac_marketdata_mitch_v4_07.isin = {}

-- Size: Isin
jse_itac_marketdata_mitch_v4_07.isin.size = 12

-- Display: Isin
jse_itac_marketdata_mitch_v4_07.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
jse_itac_marketdata_mitch_v4_07.isin.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Date: Date the instrument was issued. Contains all spaces if the instrument is not a fixed
-- income instrument.

jse_itac_marketdata_mitch_v4_07.issue_date = {}

-- Size: Issue Date
jse_itac_marketdata_mitch_v4_07.issue_date.size = 8

-- Display: Issue Date
jse_itac_marketdata_mitch_v4_07.issue_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issue Date: No Value"
  end

  if #value < 8 then
    return "Issue Date: "..value
  end

  return "Issue Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Issue Date
jse_itac_marketdata_mitch_v4_07.issue_date.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.issue_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.issue_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Issue Date: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.issue_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer: Issuer of the instrument. Contains all spaces if the instrument is not a fixed income
-- instrument.

jse_itac_marketdata_mitch_v4_07.issuer = {}

-- Size: Issuer
jse_itac_marketdata_mitch_v4_07.issuer.size = 6

-- Display: Issuer
jse_itac_marketdata_mitch_v4_07.issuer.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issuer: No Value"
  end

  return "Issuer: "..value
end

-- Dissect: Issuer
jse_itac_marketdata_mitch_v4_07.issuer.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.issuer.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.issuer.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Issuer: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Opt Px: Converted price of the executed volatility of the options instrument. Blank for
-- equity instruments.

jse_itac_marketdata_mitch_v4_07.last_opt_px = {}

-- Size: Last Opt Px
jse_itac_marketdata_mitch_v4_07.last_opt_px.size = 8

-- Parse: Last Opt Px
jse_itac_marketdata_mitch_v4_07.last_opt_px.parse = TvbRange.le_int64

-- Display: Last Opt Px
jse_itac_marketdata_mitch_v4_07.last_opt_px.display = function(value)
  return "Last Opt Px: "..value
end

-- Translate: Last Opt Px
jse_itac_marketdata_mitch_v4_07.last_opt_px.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Opt Px
jse_itac_marketdata_mitch_v4_07.last_opt_px.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.last_opt_px.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.last_opt_px.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.last_opt_px.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.last_opt_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.last_opt_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Symbol: Symbol of the leg 1 instrument. Contains only spaces if the instrument is not multi
-- legged. Derivative market data groups only.

jse_itac_marketdata_mitch_v4_07.leg_1_symbol = {}

-- Size: Leg 1 Symbol
jse_itac_marketdata_mitch_v4_07.leg_1_symbol.size = 25

-- Display: Leg 1 Symbol
jse_itac_marketdata_mitch_v4_07.leg_1_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg 1 Symbol: No Value"
  end

  return "Leg 1 Symbol: "..value
end

-- Dissect: Leg 1 Symbol
jse_itac_marketdata_mitch_v4_07.leg_1_symbol.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.leg_1_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.leg_1_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Leg 1 Symbol: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.leg_1_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Symbol: Symbol of the leg 2 instrument. Contains only spaces if the instrument is not multi
-- legged. Derivative market data groups only.

jse_itac_marketdata_mitch_v4_07.leg_2_symbol = {}

-- Size: Leg 2 Symbol
jse_itac_marketdata_mitch_v4_07.leg_2_symbol.size = 25

-- Display: Leg 2 Symbol
jse_itac_marketdata_mitch_v4_07.leg_2_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg 2 Symbol: No Value"
  end

  return "Leg 2 Symbol: "..value
end

-- Dissect: Leg 2 Symbol
jse_itac_marketdata_mitch_v4_07.leg_2_symbol.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.leg_2_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.leg_2_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Leg 2 Symbol: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.leg_2_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of the message block including the header and all payload messages

jse_itac_marketdata_mitch_v4_07.length = {}

-- Size: Length
jse_itac_marketdata_mitch_v4_07.length.size = 2

-- Parse: Length
jse_itac_marketdata_mitch_v4_07.length.parse = TvbRange.le_uint

-- Display: Length
jse_itac_marketdata_mitch_v4_07.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
jse_itac_marketdata_mitch_v4_07.length.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.length.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.length.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: Low price of the instrument.

jse_itac_marketdata_mitch_v4_07.low_price = {}

-- Size: Low Price
jse_itac_marketdata_mitch_v4_07.low_price.size = 8

-- Parse: Low Price
jse_itac_marketdata_mitch_v4_07.low_price.parse = TvbRange.le_int64

-- Display: Low Price
jse_itac_marketdata_mitch_v4_07.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
jse_itac_marketdata_mitch_v4_07.low_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Low Price
jse_itac_marketdata_mitch_v4_07.low_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.low_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.low_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.low_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: Identity of the market data group the replay request relates to.

jse_itac_marketdata_mitch_v4_07.market_data_group = {}

-- Size: Market Data Group
jse_itac_marketdata_mitch_v4_07.market_data_group.size = 1

-- Parse: Market Data Group
jse_itac_marketdata_mitch_v4_07.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
jse_itac_marketdata_mitch_v4_07.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
jse_itac_marketdata_mitch_v4_07.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.market_data_group.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.market_data_group.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Order Quantity: Cumulative visible size of market orders.

jse_itac_marketdata_mitch_v4_07.market_order_quantity = {}

-- Size: Market Order Quantity
jse_itac_marketdata_mitch_v4_07.market_order_quantity.size = 4

-- Parse: Market Order Quantity
jse_itac_marketdata_mitch_v4_07.market_order_quantity.parse = TvbRange.le_uint

-- Display: Market Order Quantity
jse_itac_marketdata_mitch_v4_07.market_order_quantity.display = function(value)
  return "Market Order Quantity: "..value
end

-- Dissect: Market Order Quantity
jse_itac_marketdata_mitch_v4_07.market_order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.market_order_quantity.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.market_order_quantity.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.market_order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.market_order_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of payload messages that follow the header. Zero marks a heartbeat

jse_itac_marketdata_mitch_v4_07.message_count = {}

-- Size: Message Count
jse_itac_marketdata_mitch_v4_07.message_count.size = 1

-- Parse: Message Count
jse_itac_marketdata_mitch_v4_07.message_count.parse = TvbRange.uint

-- Display: Message Count
jse_itac_marketdata_mitch_v4_07.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
jse_itac_marketdata_mitch_v4_07.message_count.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.message_count.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.message_count.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message including this field

jse_itac_marketdata_mitch_v4_07.message_length = {}

-- Size: Message Length
jse_itac_marketdata_mitch_v4_07.message_length.size = 2

-- Parse: Message Length
jse_itac_marketdata_mitch_v4_07.message_length.parse = TvbRange.le_uint

-- Display: Message Length
jse_itac_marketdata_mitch_v4_07.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
jse_itac_marketdata_mitch_v4_07.message_length.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.message_length.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.message_length.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

jse_itac_marketdata_mitch_v4_07.message_type = {}

-- Size: Message Type
jse_itac_marketdata_mitch_v4_07.message_type.size = 1

-- Parse: Message Type
jse_itac_marketdata_mitch_v4_07.message_type.parse = TvbRange.uint

-- Display: Message Type
jse_itac_marketdata_mitch_v4_07.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Request Message (0x01)"
  end
  if value == 0x03 then
    return "Message Type: Replay Request Message (0x03)"
  end
  if value == 0x81 then
    return "Message Type: Snapshot Request Message (0x81)"
  end
  if value == 0x05 then
    return "Message Type: Logout Request Message (0x05)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x04 then
    return "Message Type: Replay Response Message (0x04)"
  end
  if value == 0x82 then
    return "Message Type: Snapshot Response Message (0x82)"
  end
  if value == 0x83 then
    return "Message Type: Snapshot Complete Message (0x83)"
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
  if value == 0x78 then
    return "Message Type: Off Book Trade Message (0x78)"
  end
  if value == 0x76 then
    return "Message Type: Recovery Trade Message (0x76)"
  end
  if value == 0x49 then
    return "Message Type: Auction Info Message (0x49)"
  end
  if value == 0x77 then
    return "Message Type: Statistics Message (0x77)"
  end
  if value == 0x80 then
    return "Message Type: Extended Statistics Message (0x80)"
  end
  if value == 0x75 then
    return "Message Type: News Message (0x75)"
  end
  if value == 0x71 then
    return "Message Type: Top Of Book Message (0x71)"
  end
  if value == 0x69 then
    return "Message Type: Indicative Quote Info Message (0x69)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
jse_itac_marketdata_mitch_v4_07.message_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.message_type.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.message_type.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanosecond: Nanoseconds since the last Time message.

jse_itac_marketdata_mitch_v4_07.nanosecond = {}

-- Size: Nanosecond
jse_itac_marketdata_mitch_v4_07.nanosecond.size = 4

-- Parse: Nanosecond
jse_itac_marketdata_mitch_v4_07.nanosecond.parse = TvbRange.le_uint

-- Display: Nanosecond
jse_itac_marketdata_mitch_v4_07.nanosecond.display = function(value)
  return "Nanosecond: "..value
end

-- Dissect: Nanosecond
jse_itac_marketdata_mitch_v4_07.nanosecond.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.nanosecond.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.nanosecond.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.nanosecond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.nanosecond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New End Time: New session end time in local server time, formatted HH:MM:SS:sss. Contains only
-- spaces when Session Change Reason is scheduled transition or unavailable.

jse_itac_marketdata_mitch_v4_07.new_end_time = {}

-- Size: New End Time
jse_itac_marketdata_mitch_v4_07.new_end_time.size = 12

-- Parse: New End Time
jse_itac_marketdata_mitch_v4_07.new_end_time.parse = TvbRange.string

-- Display: New End Time
jse_itac_marketdata_mitch_v4_07.new_end_time.display = function(value)
  return "New End Time: "..value
end

-- Dissect: New End Time
jse_itac_marketdata_mitch_v4_07.new_end_time.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.new_end_time.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.new_end_time.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.new_end_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.new_end_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Price: New limit price of the order.

jse_itac_marketdata_mitch_v4_07.new_price = {}

-- Size: New Price
jse_itac_marketdata_mitch_v4_07.new_price.size = 8

-- Parse: New Price
jse_itac_marketdata_mitch_v4_07.new_price.parse = TvbRange.le_int64

-- Display: New Price
jse_itac_marketdata_mitch_v4_07.new_price.display = function(value)
  return "New Price: "..value
end

-- Translate: New Price
jse_itac_marketdata_mitch_v4_07.new_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: New Price
jse_itac_marketdata_mitch_v4_07.new_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.new_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.new_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.new_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.new_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.new_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Quantity: New displayed quantity of the order.

jse_itac_marketdata_mitch_v4_07.new_quantity = {}

-- Size: New Quantity
jse_itac_marketdata_mitch_v4_07.new_quantity.size = 4

-- Parse: New Quantity
jse_itac_marketdata_mitch_v4_07.new_quantity.parse = TvbRange.le_uint

-- Display: New Quantity
jse_itac_marketdata_mitch_v4_07.new_quantity.display = function(value)
  return "New Quantity: "..value
end

-- Dissect: New Quantity
jse_itac_marketdata_mitch_v4_07.new_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.new_quantity.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.new_quantity.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.new_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.new_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Delta Exposure: Notional exposure updated by the delta of the option based on trade
-- executions, carrying four implied decimal places rather than eight.

jse_itac_marketdata_mitch_v4_07.notional_delta_exposure = {}

-- Size: Notional Delta Exposure
jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.size = 8

-- Parse: Notional Delta Exposure
jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.parse = TvbRange.le_int64

-- Display: Notional Delta Exposure
jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.display = function(value)
  return "Notional Delta Exposure: "..value
end

-- Translate: Notional Delta Exposure
jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Notional Delta Exposure
jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.notional_delta_exposure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Exposure: Notional exposure, carrying four implied decimal places rather than eight.

jse_itac_marketdata_mitch_v4_07.notional_exposure = {}

-- Size: Notional Exposure
jse_itac_marketdata_mitch_v4_07.notional_exposure.size = 8

-- Parse: Notional Exposure
jse_itac_marketdata_mitch_v4_07.notional_exposure.parse = TvbRange.le_int64

-- Display: Notional Exposure
jse_itac_marketdata_mitch_v4_07.notional_exposure.display = function(value)
  return "Notional Exposure: "..value
end

-- Translate: Notional Exposure
jse_itac_marketdata_mitch_v4_07.notional_exposure.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Notional Exposure
jse_itac_marketdata_mitch_v4_07.notional_exposure.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.notional_exposure.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.notional_exposure.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.notional_exposure.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.notional_exposure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.notional_exposure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Trades: Number of trades for this instrument.

jse_itac_marketdata_mitch_v4_07.number_of_trades = {}

-- Size: Number Of Trades
jse_itac_marketdata_mitch_v4_07.number_of_trades.size = 4

-- Parse: Number Of Trades
jse_itac_marketdata_mitch_v4_07.number_of_trades.parse = TvbRange.le_uint

-- Display: Number Of Trades
jse_itac_marketdata_mitch_v4_07.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
jse_itac_marketdata_mitch_v4_07.number_of_trades.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.number_of_trades.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.number_of_trades.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.number_of_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.number_of_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Book Rfq Trade Type: Type of off book or request for quote trade. Contains only spaces for on
-- book trades.

jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type = {}

-- Size: Off Book Rfq Trade Type
jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type.size = 4

-- Display: Off Book Rfq Trade Type
jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Off Book Rfq Trade Type: No Value"
  end

  return "Off Book Rfq Trade Type: "..value
end

-- Dissect: Off Book Rfq Trade Type
jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Off Book Rfq Trade Type: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.off_book_rfq_trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Book Trade Type: Type of off book trade.

jse_itac_marketdata_mitch_v4_07.off_book_trade_type = {}

-- Size: Off Book Trade Type
jse_itac_marketdata_mitch_v4_07.off_book_trade_type.size = 4

-- Display: Off Book Trade Type
jse_itac_marketdata_mitch_v4_07.off_book_trade_type.labels = {
  ["17"] = "Off Book Trade Type: Off Book Post Contra Trade (17)",
  ["24"] = "Off Book Trade Type: On Book Post Contra Trade (24)",
  ["2001"] = "Off Book Trade Type: Block Trade (2001)",
  ["2002"] = "Off Book Trade Type: Corporate Finance Trade (2002)",
  ["2003"] = "Off Book Trade Type: Late Trade (2003)",
  ["2004"] = "Off Book Trade Type: Namibia Trade (2004)",
  ["2005"] = "Off Book Trade Type: Delta Trade (2005)",
  ["2006"] = "Off Book Trade Type: Off Order Book Principal Trade (2006)",
  ["2007"] = "Off Book Trade Type: Option Exercised (2007)",
  ["2008"] = "Off Book Trade Type: Trade Option Exercised (2008)",
  ["2009"] = "Off Book Trade Type: Portfolio Trade (2009)",
  ["2011"] = "Off Book Trade Type: Warrant Exercised (2011)",
  ["2013"] = "Off Book Trade Type: Give Up Trade (2013)",
  ["3001"] = "Off Book Trade Type: Book Build (3001)",
  ["3015"] = "Off Book Trade Type: Off Book Post Contra Trade Non Published (3015)",
  ["4001"] = "Off Book Trade Type: Generic Reported Trade (4001)",
  ["4004"] = "Off Book Trade Type: Back To Back With An Otc Transaction (4004)",
  ["4006"] = "Off Book Trade Type: Member Is Buyer And Seller For Two Different Clients (4006)",
  ["4007"] = "Off Book Trade Type: Repurchase Agreement Or Sell Buy Back (4007)",
  ["4008"] = "Off Book Trade Type: Reverse Repurchase Agreement (4008)",
  ["4009"] = "Off Book Trade Type: Single Equity Security Transaction (4009)",
}

jse_itac_marketdata_mitch_v4_07.off_book_trade_type.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.off_book_trade_type.labels[value] or "Off Book Trade Type: Unknown("..value..")"
end

-- Dissect: Off Book Trade Type
jse_itac_marketdata_mitch_v4_07.off_book_trade_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.off_book_trade_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.off_book_trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.off_book_trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Indicator: How the opening or closing price was derived.

jse_itac_marketdata_mitch_v4_07.open_close_indicator = {}

-- Size: Open Close Indicator
jse_itac_marketdata_mitch_v4_07.open_close_indicator.size = 1

-- Parse: Open Close Indicator
jse_itac_marketdata_mitch_v4_07.open_close_indicator.parse = TvbRange.string

-- Display: Open Close Indicator
jse_itac_marketdata_mitch_v4_07.open_close_indicator.labels = {
  ["A"] = "Open Close Indicator: Ut (A)",
  ["B"] = "Open Close Indicator: At (B)",
  ["C"] = "Open Close Indicator: Mid Of Bbo (C)",
  ["D"] = "Open Close Indicator: Last At (D)",
  ["E"] = "Open Close Indicator: Last Ut (E)",
  ["F"] = "Open Close Indicator: Manual (F)",
  ["H"] = "Open Close Indicator: Vwap (H)",
  ["I"] = "Open Close Indicator: Previous Close (I)",
  ["J"] = "Open Close Indicator: Zero (J)",
  ["L"] = "Open Close Indicator: Vwap Of N Volume (L)",
  ["U"] = "Open Close Indicator: Best Bid (U)",
  ["V"] = "Open Close Indicator: Best Offer (V)",
  ["Y"] = "Open Close Indicator: Reference Price (Y)",
}

jse_itac_marketdata_mitch_v4_07.open_close_indicator.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.open_close_indicator.labels[value] or "Open Close Indicator: Unknown("..value..")"
end

-- Dissect: Open Close Indicator
jse_itac_marketdata_mitch_v4_07.open_close_indicator.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.open_close_indicator.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.open_close_indicator.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.open_close_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.open_close_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest: Open interest of the specified instrument.

jse_itac_marketdata_mitch_v4_07.open_interest = {}

-- Size: Open Interest
jse_itac_marketdata_mitch_v4_07.open_interest.size = 8

-- Parse: Open Interest
jse_itac_marketdata_mitch_v4_07.open_interest.parse = TvbRange.le_int64

-- Display: Open Interest
jse_itac_marketdata_mitch_v4_07.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Translate: Open Interest
jse_itac_marketdata_mitch_v4_07.open_interest.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Open Interest
jse_itac_marketdata_mitch_v4_07.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.open_interest.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.open_interest.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.open_interest.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: Whether the instrument is a call or a put. Contains a space if the instrument is not
-- an option.

jse_itac_marketdata_mitch_v4_07.option_type = {}

-- Size: Option Type
jse_itac_marketdata_mitch_v4_07.option_type.size = 1

-- Parse: Option Type
jse_itac_marketdata_mitch_v4_07.option_type.parse = TvbRange.string

-- Display: Option Type
jse_itac_marketdata_mitch_v4_07.option_type.display = function(value)
  if value == " " then
    return "Option Type: Not An Option (<whitespace>)"
  end
  if value == "C" then
    return "Option Type: Call Option (C)"
  end
  if value == "P" then
    return "Option Type: Put Option (P)"
  end

  return "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
jse_itac_marketdata_mitch_v4_07.option_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.option_type.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.option_type.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count: Number of orders that will be transmitted. Zero if Status is not A, and ignored if
-- Snapshot Type is not Order Book.

jse_itac_marketdata_mitch_v4_07.order_count = {}

-- Size: Order Count
jse_itac_marketdata_mitch_v4_07.order_count.size = 4

-- Parse: Order Count
jse_itac_marketdata_mitch_v4_07.order_count.parse = TvbRange.le_uint

-- Display: Order Count
jse_itac_marketdata_mitch_v4_07.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
jse_itac_marketdata_mitch_v4_07.order_count.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.order_count.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.order_count.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Unique identifier of the order.

jse_itac_marketdata_mitch_v4_07.order_id = {}

-- Size: Order Id
jse_itac_marketdata_mitch_v4_07.order_id.size = 8

-- Parse: Order Id
jse_itac_marketdata_mitch_v4_07.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
jse_itac_marketdata_mitch_v4_07.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
jse_itac_marketdata_mitch_v4_07.order_id.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.order_id.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.order_id.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Quantity: Quantity that will be matched at the indicative price.

jse_itac_marketdata_mitch_v4_07.paired_quantity = {}

-- Size: Paired Quantity
jse_itac_marketdata_mitch_v4_07.paired_quantity.size = 4

-- Parse: Paired Quantity
jse_itac_marketdata_mitch_v4_07.paired_quantity.parse = TvbRange.le_uint

-- Display: Paired Quantity
jse_itac_marketdata_mitch_v4_07.paired_quantity.display = function(value)
  return "Paired Quantity: "..value
end

-- Dissect: Paired Quantity
jse_itac_marketdata_mitch_v4_07.paired_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.paired_quantity.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.paired_quantity.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.paired_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.paired_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password assigned to the CompID.

jse_itac_marketdata_mitch_v4_07.password = {}

-- Size: Password
jse_itac_marketdata_mitch_v4_07.password.size = 10

-- Display: Password
jse_itac_marketdata_mitch_v4_07.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
jse_itac_marketdata_mitch_v4_07.password.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Close Price: Previous close price of the instrument.

jse_itac_marketdata_mitch_v4_07.previous_close_price = {}

-- Size: Previous Close Price
jse_itac_marketdata_mitch_v4_07.previous_close_price.size = 8

-- Parse: Previous Close Price
jse_itac_marketdata_mitch_v4_07.previous_close_price.parse = TvbRange.le_int64

-- Display: Previous Close Price
jse_itac_marketdata_mitch_v4_07.previous_close_price.display = function(value)
  return "Previous Close Price: "..value
end

-- Translate: Previous Close Price
jse_itac_marketdata_mitch_v4_07.previous_close_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Previous Close Price
jse_itac_marketdata_mitch_v4_07.previous_close_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.previous_close_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.previous_close_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.previous_close_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.previous_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.previous_close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price of the order.

jse_itac_marketdata_mitch_v4_07.price = {}

-- Size: Price
jse_itac_marketdata_mitch_v4_07.price.size = 8

-- Parse: Price
jse_itac_marketdata_mitch_v4_07.price.parse = TvbRange.le_int64

-- Display: Price
jse_itac_marketdata_mitch_v4_07.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
jse_itac_marketdata_mitch_v4_07.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
jse_itac_marketdata_mitch_v4_07.price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Whether the execution should be included in trade statistics.

jse_itac_marketdata_mitch_v4_07.printable = {}

-- Size: Printable
jse_itac_marketdata_mitch_v4_07.printable.size = 1

-- Parse: Printable
jse_itac_marketdata_mitch_v4_07.printable.parse = TvbRange.string

-- Display: Printable
jse_itac_marketdata_mitch_v4_07.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

jse_itac_marketdata_mitch_v4_07.printable.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
jse_itac_marketdata_mitch_v4_07.printable.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.printable.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.printable.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pt Amendment Flag: Indicates the trade represented by the message has been amended. Carries AMND
-- when set.

jse_itac_marketdata_mitch_v4_07.pt_amendment_flag = {}

-- Size: Pt Amendment Flag
jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.size = 4

-- Display: Pt Amendment Flag
jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.display = function(value)
  return "Pt Amendment Flag: "..value
end

-- Dissect: Pt Amendment Flag
jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.pt_amendment_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pt Cancellation Flag: Indicates the trade represented by the message has been cancelled. Carries
-- CANC when set.

jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag = {}

-- Size: Pt Cancellation Flag
jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.size = 4

-- Display: Pt Cancellation Flag
jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.display = function(value)
  return "Pt Cancellation Flag: "..value
end

-- Dissect: Pt Cancellation Flag
jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.pt_cancellation_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Displayed quantity of the order.

jse_itac_marketdata_mitch_v4_07.quantity = {}

-- Size: Quantity
jse_itac_marketdata_mitch_v4_07.quantity.size = 4

-- Parse: Quantity
jse_itac_marketdata_mitch_v4_07.quantity.parse = TvbRange.le_uint

-- Display: Quantity
jse_itac_marketdata_mitch_v4_07.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
jse_itac_marketdata_mitch_v4_07.quantity.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.quantity.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.quantity.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reason code for the change in session. Contains only spaces if the reason is unknown.

jse_itac_marketdata_mitch_v4_07.reason = {}

-- Size: Reason
jse_itac_marketdata_mitch_v4_07.reason.size = 4

-- Display: Reason
jse_itac_marketdata_mitch_v4_07.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
jse_itac_marketdata_mitch_v4_07.reason.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Recover From Time: Sending time of the last processed trade in local server time for Trades, or
-- the last received announcement for News. Ignored for any other snapshot type.

jse_itac_marketdata_mitch_v4_07.recover_from_time = {}

-- Size: Recover From Time
jse_itac_marketdata_mitch_v4_07.recover_from_time.size = 8

-- Parse: Recover From Time
jse_itac_marketdata_mitch_v4_07.recover_from_time.parse = TvbRange.string

-- Display: Recover From Time
jse_itac_marketdata_mitch_v4_07.recover_from_time.display = function(value)
  return "Recover From Time: "..value
end

-- Dissect: Recover From Time
jse_itac_marketdata_mitch_v4_07.recover_from_time.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.recover_from_time.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.recover_from_time.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.recover_from_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.recover_from_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Id: Optional identifier used by the client to track requests sent on the recovery
-- channel.

jse_itac_marketdata_mitch_v4_07.request_id = {}

-- Size: Request Id
jse_itac_marketdata_mitch_v4_07.request_id.size = 4

-- Parse: Request Id
jse_itac_marketdata_mitch_v4_07.request_id.parse = TvbRange.le_uint

-- Display: Request Id
jse_itac_marketdata_mitch_v4_07.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
jse_itac_marketdata_mitch_v4_07.request_id.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.request_id.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.request_id.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserve Field: Reserved for future use.

jse_itac_marketdata_mitch_v4_07.reserve_field = {}

-- Size: Reserve Field
jse_itac_marketdata_mitch_v4_07.reserve_field.size = 2

-- Parse: Reserve Field
jse_itac_marketdata_mitch_v4_07.reserve_field.parse = TvbRange.le_uint

-- Display: Reserve Field
jse_itac_marketdata_mitch_v4_07.reserve_field.display = function(value)
  return "Reserve Field: "..value
end

-- Dissect: Reserve Field
jse_itac_marketdata_mitch_v4_07.reserve_field.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.reserve_field.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.reserve_field.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.reserve_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.reserve_field, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved for future use.

jse_itac_marketdata_mitch_v4_07.reserved_2 = {}

-- Size: Reserved 2
jse_itac_marketdata_mitch_v4_07.reserved_2.size = 2

-- Parse: Reserved 2
jse_itac_marketdata_mitch_v4_07.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
jse_itac_marketdata_mitch_v4_07.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
jse_itac_marketdata_mitch_v4_07.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.reserved_2.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.reserved_2.parse(range):tohex(false, " ")
  local display = jse_itac_marketdata_mitch_v4_07.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved field.

jse_itac_marketdata_mitch_v4_07.reserved_4 = {}

-- Size: Reserved 4
jse_itac_marketdata_mitch_v4_07.reserved_4.size = 4

-- Parse: Reserved 4
jse_itac_marketdata_mitch_v4_07.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
jse_itac_marketdata_mitch_v4_07.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
jse_itac_marketdata_mitch_v4_07.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.reserved_4.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.reserved_4.parse(range):tohex(false, " ")
  local display = jse_itac_marketdata_mitch_v4_07.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use.

jse_itac_marketdata_mitch_v4_07.reserved_8 = {}

-- Size: Reserved 8
jse_itac_marketdata_mitch_v4_07.reserved_8.size = 8

-- Parse: Reserved 8
jse_itac_marketdata_mitch_v4_07.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
jse_itac_marketdata_mitch_v4_07.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
jse_itac_marketdata_mitch_v4_07.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.reserved_8.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.reserved_8.parse(range):tohex(false, " ")
  local display = jse_itac_marketdata_mitch_v4_07.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved A: Reserved field.

jse_itac_marketdata_mitch_v4_07.reserved_a = {}

-- Size: Reserved A
jse_itac_marketdata_mitch_v4_07.reserved_a.size = 1

-- Parse: Reserved A
jse_itac_marketdata_mitch_v4_07.reserved_a.parse = TvbRange.bytes

-- Display: Reserved A
jse_itac_marketdata_mitch_v4_07.reserved_a.display = function(value)
  return "Reserved A: "..value
end

-- Dissect: Reserved A
jse_itac_marketdata_mitch_v4_07.reserved_a.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.reserved_a.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.reserved_a.parse(range):tohex(false, " ")
  local display = jse_itac_marketdata_mitch_v4_07.reserved_a.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_a, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved B: Reserved field.

jse_itac_marketdata_mitch_v4_07.reserved_b = {}

-- Size: Reserved B
jse_itac_marketdata_mitch_v4_07.reserved_b.size = 1

-- Parse: Reserved B
jse_itac_marketdata_mitch_v4_07.reserved_b.parse = TvbRange.bytes

-- Display: Reserved B
jse_itac_marketdata_mitch_v4_07.reserved_b.display = function(value)
  return "Reserved B: "..value
end

-- Dissect: Reserved B
jse_itac_marketdata_mitch_v4_07.reserved_b.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.reserved_b.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.reserved_b.parse(range):tohex(false, " ")
  local display = jse_itac_marketdata_mitch_v4_07.reserved_b.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.reserved_b, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Rfq Id: Unique identifier assigned to each request for quote in the system.

jse_itac_marketdata_mitch_v4_07.rfq_id = {}

-- Size: Rfq Id
jse_itac_marketdata_mitch_v4_07.rfq_id.size = 10

-- Display: Rfq Id
jse_itac_marketdata_mitch_v4_07.rfq_id.display = function(value)
  return "Rfq Id: "..value
end

-- Dissect: Rfq Id
jse_itac_marketdata_mitch_v4_07.rfq_id.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.rfq_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.rfq_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.rfq_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rho: Rho value of the options trade.

jse_itac_marketdata_mitch_v4_07.rho = {}

-- Size: Rho
jse_itac_marketdata_mitch_v4_07.rho.size = 8

-- Parse: Rho
jse_itac_marketdata_mitch_v4_07.rho.parse = TvbRange.le_int64

-- Display: Rho
jse_itac_marketdata_mitch_v4_07.rho.display = function(value)
  return "Rho: "..value
end

-- Translate: Rho
jse_itac_marketdata_mitch_v4_07.rho.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Rho
jse_itac_marketdata_mitch_v4_07.rho.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.rho.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.rho.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.rho.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.rho.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.rho, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds since midnight, in local server time rather than Utc.

jse_itac_marketdata_mitch_v4_07.seconds = {}

-- Size: Seconds
jse_itac_marketdata_mitch_v4_07.seconds.size = 4

-- Parse: Seconds
jse_itac_marketdata_mitch_v4_07.seconds.parse = TvbRange.le_uint

-- Store: Seconds
jse_itac_marketdata_mitch_v4_07.seconds.current = nil

-- Generated: Seconds
jse_itac_marketdata_mitch_v4_07.seconds.generated = function(value, range, packet, parent)
  local display = jse_itac_marketdata_mitch_v4_07.seconds.display(value)
  local seconds = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.seconds, range, value, display)
  tree.set_generated(seconds)
end

-- Display: Seconds
jse_itac_marketdata_mitch_v4_07.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
jse_itac_marketdata_mitch_v4_07.seconds.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.seconds.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.seconds.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Segment: Segment the request relates to. Contains only spaces if it does not relate to a segment.

jse_itac_marketdata_mitch_v4_07.segment = {}

-- Size: Segment
jse_itac_marketdata_mitch_v4_07.segment.size = 6

-- Display: Segment
jse_itac_marketdata_mitch_v4_07.segment.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Segment: No Value"
  end

  return "Segment: "..value
end

-- Dissect: Segment
jse_itac_marketdata_mitch_v4_07.segment.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.segment.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Segment: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number the snapshot should be synchronised with.

jse_itac_marketdata_mitch_v4_07.sequence_number = {}

-- Size: Sequence Number
jse_itac_marketdata_mitch_v4_07.sequence_number.size = 4

-- Parse: Sequence Number
jse_itac_marketdata_mitch_v4_07.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
jse_itac_marketdata_mitch_v4_07.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
jse_itac_marketdata_mitch_v4_07.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.sequence_number.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.sequence_number.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Change Reason: Why the session changed.

jse_itac_marketdata_mitch_v4_07.session_change_reason = {}

-- Size: Session Change Reason
jse_itac_marketdata_mitch_v4_07.session_change_reason.size = 1

-- Parse: Session Change Reason
jse_itac_marketdata_mitch_v4_07.session_change_reason.parse = TvbRange.uint

-- Display: Session Change Reason
jse_itac_marketdata_mitch_v4_07.session_change_reason.labels = {
  [0] = "Session Change Reason: Scheduled Transition (0)",
  [1] = "Session Change Reason: Extended By Market Ops (1)",
  [2] = "Session Change Reason: Shortened By Market Ops (2)",
  [3] = "Session Change Reason: Market Order Imbalance (3)",
  [4] = "Session Change Reason: Price Outside Range (4)",
  [5] = "Session Change Reason: Circuit Breaker Tripped (5)",
  [9] = "Session Change Reason: Unavailable Recovery Service Only (9)",
}

jse_itac_marketdata_mitch_v4_07.session_change_reason.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.session_change_reason.labels[value] or "Session Change Reason: Unknown("..value..")"
end

-- Dissect: Session Change Reason
jse_itac_marketdata_mitch_v4_07.session_change_reason.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.session_change_reason.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.session_change_reason.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.session_change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.session_change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Method: Settlement method of the underlying contract. Contains only spaces if the
-- instrument has no settlement method. Derivative market data groups only.

jse_itac_marketdata_mitch_v4_07.settlement_method = {}

-- Size: Settlement Method
jse_itac_marketdata_mitch_v4_07.settlement_method.size = 1

-- Parse: Settlement Method
jse_itac_marketdata_mitch_v4_07.settlement_method.parse = TvbRange.string

-- Display: Settlement Method
jse_itac_marketdata_mitch_v4_07.settlement_method.display = function(value)
  if value == " " then
    return "Settlement Method: No Settlement Method (<whitespace>)"
  end
  if value == "C" then
    return "Settlement Method: Cash (C)"
  end
  if value == "P" then
    return "Settlement Method: Physical (P)"
  end

  return "Settlement Method: Unknown("..value..")"
end

-- Dissect: Settlement Method
jse_itac_marketdata_mitch_v4_07.settlement_method.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.settlement_method.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.settlement_method.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.settlement_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.settlement_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Whether the order is a buy or a sell.

jse_itac_marketdata_mitch_v4_07.side = {}

-- Size: Side
jse_itac_marketdata_mitch_v4_07.side.size = 1

-- Parse: Side
jse_itac_marketdata_mitch_v4_07.side.parse = TvbRange.string

-- Display: Side
jse_itac_marketdata_mitch_v4_07.side.labels = {
  ["B"] = "Side: Buy Order (B)",
  ["S"] = "Side: Sell Order (S)",
}

jse_itac_marketdata_mitch_v4_07.side.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
jse_itac_marketdata_mitch_v4_07.side.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.side.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.side.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Type: Type of snapshot being requested.

jse_itac_marketdata_mitch_v4_07.snapshot_type = {}

-- Size: Snapshot Type
jse_itac_marketdata_mitch_v4_07.snapshot_type.size = 1

-- Parse: Snapshot Type
jse_itac_marketdata_mitch_v4_07.snapshot_type.parse = TvbRange.uint

-- Display: Snapshot Type
jse_itac_marketdata_mitch_v4_07.snapshot_type.labels = {
  [0] = "Snapshot Type: Order Book (0)",
  [1] = "Snapshot Type: Instrument Status (1)",
  [2] = "Snapshot Type: Instrument (2)",
  [3] = "Snapshot Type: Trades (3)",
  [4] = "Snapshot Type: Statistics (4)",
  [5] = "Snapshot Type: News (5)",
  [8] = "Snapshot Type: Top Of Book (8)",
}

jse_itac_marketdata_mitch_v4_07.snapshot_type.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.snapshot_type.labels[value] or "Snapshot Type: Unknown("..value..")"
end

-- Dissect: Snapshot Type
jse_itac_marketdata_mitch_v4_07.snapshot_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.snapshot_type.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.snapshot_type.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.snapshot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Splits: Cumulative visible orders at the best price, including all market orders during auctions.
-- Zero on a delete action.

jse_itac_marketdata_mitch_v4_07.splits = {}

-- Size: Splits
jse_itac_marketdata_mitch_v4_07.splits.size = 4

-- Parse: Splits
jse_itac_marketdata_mitch_v4_07.splits.parse = TvbRange.le_uint

-- Display: Splits
jse_itac_marketdata_mitch_v4_07.splits.display = function(value)
  return "Splits: "..value
end

-- Dissect: Splits
jse_itac_marketdata_mitch_v4_07.splits.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.splits.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.splits.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.splits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.splits, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Type: Whether the price is an opening or a closing price.

jse_itac_marketdata_mitch_v4_07.statistic_type = {}

-- Size: Statistic Type
jse_itac_marketdata_mitch_v4_07.statistic_type.size = 1

-- Parse: Statistic Type
jse_itac_marketdata_mitch_v4_07.statistic_type.parse = TvbRange.string

-- Display: Statistic Type
jse_itac_marketdata_mitch_v4_07.statistic_type.labels = {
  ["O"] = "Statistic Type: Opening Price (O)",
  ["C"] = "Statistic Type: Closing Price (C)",
}

jse_itac_marketdata_mitch_v4_07.statistic_type.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.statistic_type.labels[value] or "Statistic Type: Unknown("..value..")"
end

-- Dissect: Statistic Type
jse_itac_marketdata_mitch_v4_07.statistic_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.statistic_type.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.statistic_type.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.statistic_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.statistic_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Status of the login request.

jse_itac_marketdata_mitch_v4_07.status = {}

-- Size: Status
jse_itac_marketdata_mitch_v4_07.status.size = 1

-- Parse: Status
jse_itac_marketdata_mitch_v4_07.status.parse = TvbRange.string

-- Display: Status
jse_itac_marketdata_mitch_v4_07.status.display = function(value)
  return "Status: "..value
end

-- Dissect: Status
jse_itac_marketdata_mitch_v4_07.status.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.status.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.status.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike price of an option. Zero if the instrument is not an option.

jse_itac_marketdata_mitch_v4_07.strike_price = {}

-- Size: Strike Price
jse_itac_marketdata_mitch_v4_07.strike_price.size = 8

-- Parse: Strike Price
jse_itac_marketdata_mitch_v4_07.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
jse_itac_marketdata_mitch_v4_07.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
jse_itac_marketdata_mitch_v4_07.strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
jse_itac_marketdata_mitch_v4_07.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.strike_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.strike_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.strike_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Book: Order book to be cleared.

jse_itac_marketdata_mitch_v4_07.sub_book = {}

-- Size: Sub Book
jse_itac_marketdata_mitch_v4_07.sub_book.size = 1

-- Parse: Sub Book
jse_itac_marketdata_mitch_v4_07.sub_book.parse = TvbRange.uint

-- Display: Sub Book
jse_itac_marketdata_mitch_v4_07.sub_book.labels = {
  [1] = "Sub Book: Regular (1)",
  [2] = "Sub Book: Off Book (2)",
  [9] = "Sub Book: Bulletin Board (9)",
  [11] = "Sub Book: Negotiated Trades (11)",
  [51] = "Sub Book: Fx Auction (51)",
}

jse_itac_marketdata_mitch_v4_07.sub_book.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.sub_book.labels[value] or "Sub Book: Unknown("..value..")"
end

-- Dissect: Sub Book
jse_itac_marketdata_mitch_v4_07.sub_book.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.sub_book.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.sub_book.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.sub_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.sub_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol of the instrument.

jse_itac_marketdata_mitch_v4_07.symbol = {}

-- Size: Symbol
jse_itac_marketdata_mitch_v4_07.symbol.size = 25

-- Display: Symbol
jse_itac_marketdata_mitch_v4_07.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
jse_itac_marketdata_mitch_v4_07.symbol.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Status: Status of the instrument. Contains a space when the instrument is active.

jse_itac_marketdata_mitch_v4_07.symbol_status = {}

-- Size: Symbol Status
jse_itac_marketdata_mitch_v4_07.symbol_status.size = 1

-- Parse: Symbol Status
jse_itac_marketdata_mitch_v4_07.symbol_status.parse = TvbRange.string

-- Display: Symbol Status
jse_itac_marketdata_mitch_v4_07.symbol_status.display = function(value)
  if value == " " then
    return "Symbol Status: Active (<whitespace>)"
  end
  if value == "H" then
    return "Symbol Status: Halted (H)"
  end
  if value == "S" then
    return "Symbol Status: Suspended (S)"
  end
  if value == "a" then
    return "Symbol Status: Inactive (a)"
  end

  return "Symbol Status: Unknown("..value..")"
end

-- Dissect: Symbol Status
jse_itac_marketdata_mitch_v4_07.symbol_status.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.symbol_status.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.symbol_status.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.symbol_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Text of the announcement.

jse_itac_marketdata_mitch_v4_07.text = {}

-- Size: Text
jse_itac_marketdata_mitch_v4_07.text.size = 750

-- Display: Text
jse_itac_marketdata_mitch_v4_07.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
jse_itac_marketdata_mitch_v4_07.text.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Theoretical Price: Theoretical price of the options trade.

jse_itac_marketdata_mitch_v4_07.theoretical_price = {}

-- Size: Theoretical Price
jse_itac_marketdata_mitch_v4_07.theoretical_price.size = 8

-- Parse: Theoretical Price
jse_itac_marketdata_mitch_v4_07.theoretical_price.parse = TvbRange.le_int64

-- Display: Theoretical Price
jse_itac_marketdata_mitch_v4_07.theoretical_price.display = function(value)
  return "Theoretical Price: "..value
end

-- Translate: Theoretical Price
jse_itac_marketdata_mitch_v4_07.theoretical_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Theoretical Price
jse_itac_marketdata_mitch_v4_07.theoretical_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.theoretical_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.theoretical_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.theoretical_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.theoretical_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.theoretical_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Theta: Theta value of the options trade.

jse_itac_marketdata_mitch_v4_07.theta = {}

-- Size: Theta
jse_itac_marketdata_mitch_v4_07.theta.size = 8

-- Parse: Theta
jse_itac_marketdata_mitch_v4_07.theta.parse = TvbRange.le_int64

-- Display: Theta
jse_itac_marketdata_mitch_v4_07.theta.display = function(value)
  return "Theta: "..value
end

-- Translate: Theta
jse_itac_marketdata_mitch_v4_07.theta.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Theta
jse_itac_marketdata_mitch_v4_07.theta.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.theta.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.theta.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.theta.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.theta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.theta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tidm: Tradable Instrument Display Mnemonic. The revision history records that this field is
-- reclassified as reserved at release 7.8.

jse_itac_marketdata_mitch_v4_07.tidm = {}

-- Size: Tidm
jse_itac_marketdata_mitch_v4_07.tidm.size = 12

-- Display: Tidm
jse_itac_marketdata_mitch_v4_07.tidm.display = function(value)
  return "Tidm: "..value
end

-- Dissect: Tidm
jse_itac_marketdata_mitch_v4_07.tidm.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.tidm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.tidm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.tidm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Time the announcement was published, in local server time rather than Utc.

jse_itac_marketdata_mitch_v4_07.time = {}

-- Size: Time
jse_itac_marketdata_mitch_v4_07.time.size = 8

-- Parse: Time
jse_itac_marketdata_mitch_v4_07.time.parse = TvbRange.string

-- Display: Time
jse_itac_marketdata_mitch_v4_07.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
jse_itac_marketdata_mitch_v4_07.time.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.time.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.time.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Date the off book trade was agreed between the firms.

jse_itac_marketdata_mitch_v4_07.trade_date = {}

-- Size: Trade Date
jse_itac_marketdata_mitch_v4_07.trade_date.size = 8

-- Display: Trade Date
jse_itac_marketdata_mitch_v4_07.trade_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Date: No Value"
  end

  if #value < 8 then
    return "Trade Date: "..value
  end

  return "Trade Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Trade Date
jse_itac_marketdata_mitch_v4_07.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.trade_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.trade_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trade Date: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique identifier of the trade.

jse_itac_marketdata_mitch_v4_07.trade_id = {}

-- Size: Trade Id
jse_itac_marketdata_mitch_v4_07.trade_id.size = 8

-- Parse: Trade Id
jse_itac_marketdata_mitch_v4_07.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
jse_itac_marketdata_mitch_v4_07.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
jse_itac_marketdata_mitch_v4_07.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.trade_id.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.trade_id.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Sub Type: Type of request for quote trade. Applicable only when Sub Book is negotiated
-- trades.

jse_itac_marketdata_mitch_v4_07.trade_sub_type = {}

-- Size: Trade Sub Type
jse_itac_marketdata_mitch_v4_07.trade_sub_type.size = 4

-- Display: Trade Sub Type
jse_itac_marketdata_mitch_v4_07.trade_sub_type.labels = {
  ["0001"] = "Trade Sub Type: Regular (0001)",
  ["0002"] = "Trade Sub Type: Exchange For Physical (0002)",
  ["0003"] = "Trade Sub Type: Repo (0003)",
  ["0004"] = "Trade Sub Type: Sharia (0004)",
}

jse_itac_marketdata_mitch_v4_07.trade_sub_type.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.trade_sub_type.labels[value] or "Trade Sub Type: Unknown("..value..")"
end

-- Dissect: Trade Sub Type
jse_itac_marketdata_mitch_v4_07.trade_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.trade_sub_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.trade_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Time: Time the off book trade was agreed between the firms, in local server time.

jse_itac_marketdata_mitch_v4_07.trade_time = {}

-- Size: Trade Time
jse_itac_marketdata_mitch_v4_07.trade_time.size = 8

-- Parse: Trade Time
jse_itac_marketdata_mitch_v4_07.trade_time.parse = TvbRange.string

-- Display: Trade Time
jse_itac_marketdata_mitch_v4_07.trade_time.display = function(value)
  return "Trade Time: "..value
end

-- Dissect: Trade Time
jse_itac_marketdata_mitch_v4_07.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.trade_time.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.trade_time.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.trade_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Indicated only when the message is sent as a book level complete and the Snapshot
-- Type is Order Book or Statistics.

jse_itac_marketdata_mitch_v4_07.trading_status = {}

-- Size: Trading Status
jse_itac_marketdata_mitch_v4_07.trading_status.size = 1

-- Parse: Trading Status
jse_itac_marketdata_mitch_v4_07.trading_status.parse = TvbRange.string

-- Display: Trading Status
jse_itac_marketdata_mitch_v4_07.trading_status.labels = {
  ["H"] = "Trading Status: Halt (H)",
  ["T"] = "Trading Status: Regular Trading Or Start Trade Reporting (T)",
  ["a"] = "Trading Status: Opening Auction Call (a)",
  ["b"] = "Trading Status: Post Close (b)",
  ["c"] = "Trading Status: Market Close (c)",
  ["d"] = "Trading Status: Closing Auction Call (d)",
  ["e"] = "Trading Status: Volatility Auction Call (e)",
  ["E"] = "Trading Status: End Of Day Volume Auction Call (E)",
  ["f"] = "Trading Status: Re Opening Auction Call (f)",
  ["l"] = "Trading Status: Pause (l)",
  ["p"] = "Trading Status: Futures Close Out (p)",
  ["s"] = "Trading Status: Closing Price Cross (s)",
  ["u"] = "Trading Status: Intra Day Auction Call (u)",
  ["v"] = "Trading Status: End Trade Reporting (v)",
  ["w"] = "Trading Status: No Active Session (w)",
  ["x"] = "Trading Status: End Of Post Close (x)",
  ["y"] = "Trading Status: Start Of Trading (y)",
  ["z"] = "Trading Status: Closing Price Publication (z)",
  ["Z"] = "Trading Status: Fx Auction Call (Z)",
}

jse_itac_marketdata_mitch_v4_07.trading_status.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
jse_itac_marketdata_mitch_v4_07.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.trading_status.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.trading_status.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Turnover: Turnover of the instrument, carrying four implied decimal places rather than eight.

jse_itac_marketdata_mitch_v4_07.turnover = {}

-- Size: Turnover
jse_itac_marketdata_mitch_v4_07.turnover.size = 8

-- Parse: Turnover
jse_itac_marketdata_mitch_v4_07.turnover.parse = TvbRange.le_int64

-- Display: Turnover
jse_itac_marketdata_mitch_v4_07.turnover.display = function(value)
  return "Turnover: "..value
end

-- Translate: Turnover
jse_itac_marketdata_mitch_v4_07.turnover.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Turnover
jse_itac_marketdata_mitch_v4_07.turnover.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.turnover.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.turnover.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.turnover.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.turnover, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Symbol of the underlying instrument. Contains only spaces if the instrument is not a
-- derivative.

jse_itac_marketdata_mitch_v4_07.underlying = {}

-- Size: Underlying
jse_itac_marketdata_mitch_v4_07.underlying.size = 25

-- Display: Underlying
jse_itac_marketdata_mitch_v4_07.underlying.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying: No Value"
  end

  return "Underlying: "..value
end

-- Dissect: Underlying
jse_itac_marketdata_mitch_v4_07.underlying.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.underlying.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Underlying: No Value"
  end

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Reference Price: Underlying reference price related to the converted value calculated
-- upon an options instrument trade execution. Blank for equity instruments.

jse_itac_marketdata_mitch_v4_07.underlying_reference_price = {}

-- Size: Underlying Reference Price
jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size = 8

-- Parse: Underlying Reference Price
jse_itac_marketdata_mitch_v4_07.underlying_reference_price.parse = TvbRange.le_int64

-- Display: Underlying Reference Price
jse_itac_marketdata_mitch_v4_07.underlying_reference_price.display = function(value)
  return "Underlying Reference Price: "..value
end

-- Translate: Underlying Reference Price
jse_itac_marketdata_mitch_v4_07.underlying_reference_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Underlying Reference Price
jse_itac_marketdata_mitch_v4_07.underlying_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.underlying_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlyings: Pipe separated list of the symbols of the underlyings the announcement relates to.

jse_itac_marketdata_mitch_v4_07.underlyings = {}

-- Size: Underlyings
jse_itac_marketdata_mitch_v4_07.underlyings.size = 100

-- Display: Underlyings
jse_itac_marketdata_mitch_v4_07.underlyings.display = function(value)
  return "Underlyings: "..value
end

-- Dissect: Underlyings
jse_itac_marketdata_mitch_v4_07.underlyings.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.underlyings.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.underlyings.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.underlyings, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Urgency: Priority of the announcement.

jse_itac_marketdata_mitch_v4_07.urgency = {}

-- Size: Urgency
jse_itac_marketdata_mitch_v4_07.urgency.size = 1

-- Parse: Urgency
jse_itac_marketdata_mitch_v4_07.urgency.parse = TvbRange.string

-- Display: Urgency
jse_itac_marketdata_mitch_v4_07.urgency.labels = {
  ["0"] = "Urgency: Regular (0)",
  ["1"] = "Urgency: High Priority (1)",
  ["2"] = "Urgency: Low Priority (2)",
}

jse_itac_marketdata_mitch_v4_07.urgency.display = function(value)
  return jse_itac_marketdata_mitch_v4_07.urgency.labels[value] or "Urgency: Unknown("..value..")"
end

-- Dissect: Urgency
jse_itac_marketdata_mitch_v4_07.urgency.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.urgency.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.urgency.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.urgency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.urgency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: CompID assigned to the client.

jse_itac_marketdata_mitch_v4_07.username = {}

-- Size: Username
jse_itac_marketdata_mitch_v4_07.username.size = 6

-- Display: Username
jse_itac_marketdata_mitch_v4_07.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
jse_itac_marketdata_mitch_v4_07.username.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vega: Vega value of the options trade.

jse_itac_marketdata_mitch_v4_07.vega = {}

-- Size: Vega
jse_itac_marketdata_mitch_v4_07.vega.size = 8

-- Parse: Vega
jse_itac_marketdata_mitch_v4_07.vega.parse = TvbRange.le_int64

-- Display: Vega
jse_itac_marketdata_mitch_v4_07.vega.display = function(value)
  return "Vega: "..value
end

-- Translate: Vega
jse_itac_marketdata_mitch_v4_07.vega.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Vega
jse_itac_marketdata_mitch_v4_07.vega.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.vega.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.vega.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.vega.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.vega.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.vega, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Venue Of Execution: Identification of the venue where the trade was executed, derived from the
-- instrument level parameter Security Exchange.

jse_itac_marketdata_mitch_v4_07.venue_of_execution = {}

-- Size: Venue Of Execution
jse_itac_marketdata_mitch_v4_07.venue_of_execution.size = 4

-- Display: Venue Of Execution
jse_itac_marketdata_mitch_v4_07.venue_of_execution.display = function(value)
  return "Venue Of Execution: "..value
end

-- Dissect: Venue Of Execution
jse_itac_marketdata_mitch_v4_07.venue_of_execution.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.venue_of_execution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jse_itac_marketdata_mitch_v4_07.venue_of_execution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.venue_of_execution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volatility: Converted volatility of the executed price of the options instrument. Blank for
-- equity instruments.

jse_itac_marketdata_mitch_v4_07.volatility = {}

-- Size: Volatility
jse_itac_marketdata_mitch_v4_07.volatility.size = 8

-- Parse: Volatility
jse_itac_marketdata_mitch_v4_07.volatility.parse = TvbRange.le_int64

-- Display: Volatility
jse_itac_marketdata_mitch_v4_07.volatility.display = function(value)
  return "Volatility: "..value
end

-- Translate: Volatility
jse_itac_marketdata_mitch_v4_07.volatility.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Volatility
jse_itac_marketdata_mitch_v4_07.volatility.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.volatility.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.volatility.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.volatility.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.volatility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Volume of the instrument.

jse_itac_marketdata_mitch_v4_07.volume = {}

-- Size: Volume
jse_itac_marketdata_mitch_v4_07.volume.size = 4

-- Parse: Volume
jse_itac_marketdata_mitch_v4_07.volume.parse = TvbRange.le_uint

-- Display: Volume
jse_itac_marketdata_mitch_v4_07.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
jse_itac_marketdata_mitch_v4_07.volume.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.volume.size
  local range = buffer(offset, length)
  local value = jse_itac_marketdata_mitch_v4_07.volume.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap: Volume weighted average price of the instrument.

jse_itac_marketdata_mitch_v4_07.vwap = {}

-- Size: Vwap
jse_itac_marketdata_mitch_v4_07.vwap.size = 8

-- Parse: Vwap
jse_itac_marketdata_mitch_v4_07.vwap.parse = TvbRange.le_int64

-- Display: Vwap
jse_itac_marketdata_mitch_v4_07.vwap.display = function(value)
  return "Vwap: "..value
end

-- Translate: Vwap
jse_itac_marketdata_mitch_v4_07.vwap.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Vwap
jse_itac_marketdata_mitch_v4_07.vwap.dissect = function(buffer, offset, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.vwap.size
  local range = buffer(offset, length)
  local raw = jse_itac_marketdata_mitch_v4_07.vwap.parse(range)
  local value = jse_itac_marketdata_mitch_v4_07.vwap.translate(raw)
  local display = jse_itac_marketdata_mitch_v4_07.vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.vwap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

jse_itac_marketdata_mitch_v4_07.timestamp = {}

-- Translate: Timestamp
jse_itac_marketdata_mitch_v4_07.timestamp.translate = function(nanosecond, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanosecond
end

-- Display: Timestamp
jse_itac_marketdata_mitch_v4_07.timestamp.display = function(nanosecond, stored_seconds, packet)
  -- Raw display mode
  if jse_itac_marketdata_mitch_v4_07.timestamp_format == 0 then
    return "Timestamp: "..(stored_seconds * 1000000000 + nanosecond)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanosecond / 1000000000)
  local fraction = nanosecond % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if jse_itac_marketdata_mitch_v4_07.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = jse_itac_marketdata_mitch_v4_07.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
jse_itac_marketdata_mitch_v4_07.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = jse_itac_marketdata_mitch_v4_07.nanosecond.size
  local range = buffer(offset, length)
  local nanosecond = range:le_uint()
  local value = jse_itac_marketdata_mitch_v4_07.timestamp.translate(nanosecond, stored_seconds)
  local display = jse_itac_marketdata_mitch_v4_07.timestamp.display(nanosecond, stored_seconds, packet)
  parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.timestamp, range, value, display)

  jse_itac_marketdata_mitch_v4_07.seconds.generated(stored_seconds, range, packet, parent)

  display = jse_itac_marketdata_mitch_v4_07.nanosecond.display(nanosecond)
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.nanosecond, range, nanosecond, display)

  return offset + length, value
end

-- Dissect: Timestamp
jse_itac_marketdata_mitch_v4_07.timestamp.dissect = function(buffer, offset, packet, parent)
  if jse_itac_marketdata_mitch_v4_07.timestamp_format ~= 0 then
    local stored_seconds = jse_itac_marketdata_mitch_v4_07.seconds.current

    if stored_seconds ~= nil then
      return jse_itac_marketdata_mitch_v4_07.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return jse_itac_marketdata_mitch_v4_07.nanosecond.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Jse Itac MarketData Mitch 4.07
-----------------------------------------------------------------------

-- ***********************************************************************
-- Indicative Quote Info Message: Disseminates the indicative bid and offer of a request for quote.

jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message = {}

-- Size: Indicative Quote Info Message
jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.rfq_id.size + 
  jse_itac_marketdata_mitch_v4_07.indicative_bid_price.size + 
  jse_itac_marketdata_mitch_v4_07.indicative_offer_price.size

-- Display: Indicative Quote Info Message
jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indicative Quote Info Message
jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Rfq Id: Alpha
  index, rfq_id = jse_itac_marketdata_mitch_v4_07.rfq_id.dissect(buffer, index, packet, parent)

  -- Indicative Bid Price: Price
  index, indicative_bid_price = jse_itac_marketdata_mitch_v4_07.indicative_bid_price.dissect(buffer, index, packet, parent)

  -- Indicative Offer Price: Price
  index, indicative_offer_price = jse_itac_marketdata_mitch_v4_07.indicative_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indicative Quote Info Message
jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.indicative_quote_info_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sub Book Flags: Order books a message relates to, as a bitmask. The document labels this field
-- Sub Book, the same label it gives the single valued order book code on the trade and statistics
-- messages; the two are different encodings. Bit 0 is the rightmost bit of the byte.

jse_itac_marketdata_mitch_v4_07.sub_book_flags = {}

-- Size: Sub Book Flags
jse_itac_marketdata_mitch_v4_07.sub_book_flags.size = 1

-- Parse: Sub Book Flags
jse_itac_marketdata_mitch_v4_07.sub_book_flags.parse = TvbRange.le_uint

-- Display: Sub Book Flags
jse_itac_marketdata_mitch_v4_07.sub_book_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Regular flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Regular"
  end
  -- Is Off Book flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Off Book"
  end
  -- Is Bulletin Board flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Bulletin Board"
  end
  -- Is Negotiated Trades flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Negotiated Trades"
  end
  -- Is Fx Auction flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Fx Auction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Sub Book Flags
jse_itac_marketdata_mitch_v4_07.sub_book_flags.bits = function(range, value, packet, parent)

  -- Regular: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.regular, range, value)

  -- Off Book: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.off_book, range, value)

  -- Unused 3: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_3, range, value)

  -- Bulletin Board: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.bulletin_board, range, value)

  -- Negotiated Trades: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.negotiated_trades, range, value)

  -- Fx Auction: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.fx_auction, range, value)
end

-- Dissect: Sub Book Flags
jse_itac_marketdata_mitch_v4_07.sub_book_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.sub_book_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.sub_book_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.sub_book_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.sub_book_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.sub_book_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Top Of Book Message: Disseminates the best price on one side of an instrument for recipients that
-- do not maintain an order by order book.

jse_itac_marketdata_mitch_v4_07.top_of_book_message = {}

-- Size: Top Of Book Message
jse_itac_marketdata_mitch_v4_07.top_of_book_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserve_field.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book_flags.size + 
  jse_itac_marketdata_mitch_v4_07.action.size + 
  jse_itac_marketdata_mitch_v4_07.side.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.quantity.size + 
  jse_itac_marketdata_mitch_v4_07.market_order_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_2.size + 
  jse_itac_marketdata_mitch_v4_07.splits.size

-- Display: Top Of Book Message
jse_itac_marketdata_mitch_v4_07.top_of_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book Message
jse_itac_marketdata_mitch_v4_07.top_of_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserve Field: UInt16
  index, reserve_field = jse_itac_marketdata_mitch_v4_07.reserve_field.dissect(buffer, index, packet, parent)

  -- Sub Book Flags: Struct of 6 fields
  index, sub_book_flags = jse_itac_marketdata_mitch_v4_07.sub_book_flags.dissect(buffer, index, packet, parent)

  -- Action: Byte
  index, action = jse_itac_marketdata_mitch_v4_07.action.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = jse_itac_marketdata_mitch_v4_07.side.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Quantity: UInt32
  index, quantity = jse_itac_marketdata_mitch_v4_07.quantity.dissect(buffer, index, packet, parent)

  -- Market Order Quantity: UInt32
  index, market_order_quantity = jse_itac_marketdata_mitch_v4_07.market_order_quantity.dissect(buffer, index, packet, parent)

  -- Reserved 2: Byte
  if show.padding then
    index, reserved_2 = jse_itac_marketdata_mitch_v4_07.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_2.size
  end

  -- Splits: UInt32
  index, splits = jse_itac_marketdata_mitch_v4_07.splits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Of Book Message
jse_itac_marketdata_mitch_v4_07.top_of_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.top_of_book_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.top_of_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.top_of_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.top_of_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- News Message: Carries an exchange announcement and the instruments it relates to.

jse_itac_marketdata_mitch_v4_07.news_message = {}

-- Size: News Message
jse_itac_marketdata_mitch_v4_07.news_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.time.size + 
  jse_itac_marketdata_mitch_v4_07.urgency.size + 
  jse_itac_marketdata_mitch_v4_07.headline.size + 
  jse_itac_marketdata_mitch_v4_07.text.size + 
  jse_itac_marketdata_mitch_v4_07.instruments.size + 
  jse_itac_marketdata_mitch_v4_07.underlyings.size

-- Display: News Message
jse_itac_marketdata_mitch_v4_07.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
jse_itac_marketdata_mitch_v4_07.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Time: Time
  index, time = jse_itac_marketdata_mitch_v4_07.time.dissect(buffer, index, packet, parent)

  -- Urgency: Byte
  index, urgency = jse_itac_marketdata_mitch_v4_07.urgency.dissect(buffer, index, packet, parent)

  -- Headline: Alpha
  index, headline = jse_itac_marketdata_mitch_v4_07.headline.dissect(buffer, index, packet, parent)

  -- Text: Alpha
  index, text = jse_itac_marketdata_mitch_v4_07.text.dissect(buffer, index, packet, parent)

  -- Instruments: Alpha
  index, instruments = jse_itac_marketdata_mitch_v4_07.instruments.dissect(buffer, index, packet, parent)

  -- Underlyings: Alpha
  index, underlyings = jse_itac_marketdata_mitch_v4_07.underlyings.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Message
jse_itac_marketdata_mitch_v4_07.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.news_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.news_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Statistics Message: Disseminates the intraday statistics of an instrument. Values that
-- are not set or have been withdrawn are negative, except Volume and Number of Trades which are
-- zero.

jse_itac_marketdata_mitch_v4_07.extended_statistics_message = {}

-- Size: Extended Statistics Message
jse_itac_marketdata_mitch_v4_07.extended_statistics_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.high_price.size + 
  jse_itac_marketdata_mitch_v4_07.low_price.size + 
  jse_itac_marketdata_mitch_v4_07.vwap.size + 
  jse_itac_marketdata_mitch_v4_07.volume.size + 
  jse_itac_marketdata_mitch_v4_07.turnover.size + 
  jse_itac_marketdata_mitch_v4_07.number_of_trades.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_8.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book.size + 
  jse_itac_marketdata_mitch_v4_07.notional_exposure.size + 
  jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.size + 
  jse_itac_marketdata_mitch_v4_07.open_interest.size + 
  jse_itac_marketdata_mitch_v4_07.theoretical_price.size + 
  jse_itac_marketdata_mitch_v4_07.delta.size + 
  jse_itac_marketdata_mitch_v4_07.gamma.size + 
  jse_itac_marketdata_mitch_v4_07.vega.size + 
  jse_itac_marketdata_mitch_v4_07.theta.size + 
  jse_itac_marketdata_mitch_v4_07.rho.size + 
  jse_itac_marketdata_mitch_v4_07.volatility.size

-- Display: Extended Statistics Message
jse_itac_marketdata_mitch_v4_07.extended_statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Statistics Message
jse_itac_marketdata_mitch_v4_07.extended_statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- High Price: Price
  index, high_price = jse_itac_marketdata_mitch_v4_07.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Price
  index, low_price = jse_itac_marketdata_mitch_v4_07.low_price.dissect(buffer, index, packet, parent)

  -- Vwap: Price
  index, vwap = jse_itac_marketdata_mitch_v4_07.vwap.dissect(buffer, index, packet, parent)

  -- Volume: UInt32
  index, volume = jse_itac_marketdata_mitch_v4_07.volume.dissect(buffer, index, packet, parent)

  -- Turnover: Price i4
  index, turnover = jse_itac_marketdata_mitch_v4_07.turnover.dissect(buffer, index, packet, parent)

  -- Number Of Trades: UInt32
  index, number_of_trades = jse_itac_marketdata_mitch_v4_07.number_of_trades.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = jse_itac_marketdata_mitch_v4_07.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_8.size
  end

  -- Sub Book: UInt8
  index, sub_book = jse_itac_marketdata_mitch_v4_07.sub_book.dissect(buffer, index, packet, parent)

  -- Notional Exposure: Price i4
  index, notional_exposure = jse_itac_marketdata_mitch_v4_07.notional_exposure.dissect(buffer, index, packet, parent)

  -- Notional Delta Exposure: Price i4
  index, notional_delta_exposure = jse_itac_marketdata_mitch_v4_07.notional_delta_exposure.dissect(buffer, index, packet, parent)

  -- Open Interest: Price
  index, open_interest = jse_itac_marketdata_mitch_v4_07.open_interest.dissect(buffer, index, packet, parent)

  -- Theoretical Price: Price
  index, theoretical_price = jse_itac_marketdata_mitch_v4_07.theoretical_price.dissect(buffer, index, packet, parent)

  -- Delta: Price
  index, delta = jse_itac_marketdata_mitch_v4_07.delta.dissect(buffer, index, packet, parent)

  -- Gamma: Price
  index, gamma = jse_itac_marketdata_mitch_v4_07.gamma.dissect(buffer, index, packet, parent)

  -- Vega: Price
  index, vega = jse_itac_marketdata_mitch_v4_07.vega.dissect(buffer, index, packet, parent)

  -- Theta: Price
  index, theta = jse_itac_marketdata_mitch_v4_07.theta.dissect(buffer, index, packet, parent)

  -- Rho: Price
  index, rho = jse_itac_marketdata_mitch_v4_07.rho.dissect(buffer, index, packet, parent)

  -- Volatility: Price
  index, volatility = jse_itac_marketdata_mitch_v4_07.volatility.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Statistics Message
jse_itac_marketdata_mitch_v4_07.extended_statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.extended_statistics_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.extended_statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.extended_statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.extended_statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Message: Disseminates the opening or closing price of an instrument.

jse_itac_marketdata_mitch_v4_07.statistics_message = {}

-- Size: Statistics Message
jse_itac_marketdata_mitch_v4_07.statistics_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.statistic_type.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.open_close_indicator.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book.size

-- Display: Statistics Message
jse_itac_marketdata_mitch_v4_07.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
jse_itac_marketdata_mitch_v4_07.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Statistic Type: Alpha
  index, statistic_type = jse_itac_marketdata_mitch_v4_07.statistic_type.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Open Close Indicator: Alpha
  index, open_close_indicator = jse_itac_marketdata_mitch_v4_07.open_close_indicator.dissect(buffer, index, packet, parent)

  -- Sub Book: UInt8
  index, sub_book = jse_itac_marketdata_mitch_v4_07.sub_book.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
jse_itac_marketdata_mitch_v4_07.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.statistics_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Info Message: Disseminates the indicative price and paired quantity of an instrument in
-- an auction call.

jse_itac_marketdata_mitch_v4_07.auction_info_message = {}

-- Size: Auction Info Message
jse_itac_marketdata_mitch_v4_07.auction_info_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.paired_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_4.size + 
  jse_itac_marketdata_mitch_v4_07.imbalance_direction.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.auction_type.size

-- Display: Auction Info Message
jse_itac_marketdata_mitch_v4_07.auction_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Info Message
jse_itac_marketdata_mitch_v4_07.auction_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Paired Quantity: UInt32
  index, paired_quantity = jse_itac_marketdata_mitch_v4_07.paired_quantity.dissect(buffer, index, packet, parent)

  -- Reserved 4: UInt32
  if show.padding then
    index, reserved_4 = jse_itac_marketdata_mitch_v4_07.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_4.size
  end

  -- Imbalance Direction: Byte
  index, imbalance_direction = jse_itac_marketdata_mitch_v4_07.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = jse_itac_marketdata_mitch_v4_07.auction_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Info Message
jse_itac_marketdata_mitch_v4_07.auction_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.auction_info_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.auction_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.auction_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.auction_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Recovery Trade Flags: Trade level flags carried on the Recovery Trade message.

jse_itac_marketdata_mitch_v4_07.recovery_trade_flags = {}

-- Size: Recovery Trade Flags
jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.size = 1

-- Parse: Recovery Trade Flags
jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.parse = TvbRange.le_uint

-- Display: Recovery Trade Flags
jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trade Condition Flag flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Trade Condition Flag"
  end
  -- Is Crossed Order flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Crossed Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Recovery Trade Flags
jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.bits = function(range, value, packet, parent)

  -- Trade Condition Flag: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_condition_flag, range, value)

  -- Crossed Order: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.crossed_order, range, value)

  -- Unused 6: 6 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_6, range, value)
end

-- Dissect: Recovery Trade Flags
jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.recovery_trade_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Recovery Trade Message: Sent on the recovery channel in place of the individual trade messages,
-- carrying every trade shape in one layout.

jse_itac_marketdata_mitch_v4_07.recovery_trade_message = {}

-- Size: Recovery Trade Message
jse_itac_marketdata_mitch_v4_07.recovery_trade_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.executed_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.trade_id.size + 
  jse_itac_marketdata_mitch_v4_07.auction_type.size + 
  jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type.size + 
  jse_itac_marketdata_mitch_v4_07.trade_time.size + 
  jse_itac_marketdata_mitch_v4_07.trade_date.size + 
  jse_itac_marketdata_mitch_v4_07.action_type.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book.size + 
  jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.size + 
  jse_itac_marketdata_mitch_v4_07.last_opt_px.size + 
  jse_itac_marketdata_mitch_v4_07.volatility.size + 
  jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size + 
  jse_itac_marketdata_mitch_v4_07.venue_of_execution.size + 
  jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.size + 
  jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.size

-- Display: Recovery Trade Message
jse_itac_marketdata_mitch_v4_07.recovery_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Recovery Trade Message
jse_itac_marketdata_mitch_v4_07.recovery_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = jse_itac_marketdata_mitch_v4_07.executed_quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Trade Id: UInt64
  index, trade_id = jse_itac_marketdata_mitch_v4_07.trade_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = jse_itac_marketdata_mitch_v4_07.auction_type.dissect(buffer, index, packet, parent)

  -- Off Book Rfq Trade Type: Alpha
  index, off_book_rfq_trade_type = jse_itac_marketdata_mitch_v4_07.off_book_rfq_trade_type.dissect(buffer, index, packet, parent)

  -- Trade Time: Time
  index, trade_time = jse_itac_marketdata_mitch_v4_07.trade_time.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = jse_itac_marketdata_mitch_v4_07.trade_date.dissect(buffer, index, packet, parent)

  -- Action Type: Byte
  index, action_type = jse_itac_marketdata_mitch_v4_07.action_type.dissect(buffer, index, packet, parent)

  -- Sub Book: UInt8
  index, sub_book = jse_itac_marketdata_mitch_v4_07.sub_book.dissect(buffer, index, packet, parent)

  -- Recovery Trade Flags: Struct of 3 fields
  index, recovery_trade_flags = jse_itac_marketdata_mitch_v4_07.recovery_trade_flags.dissect(buffer, index, packet, parent)

  -- Last Opt Px: Price
  index, last_opt_px = jse_itac_marketdata_mitch_v4_07.last_opt_px.dissect(buffer, index, packet, parent)

  -- Volatility: Price
  index, volatility = jse_itac_marketdata_mitch_v4_07.volatility.dissect(buffer, index, packet, parent)

  -- Underlying Reference Price: Price
  index, underlying_reference_price = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha
  index, venue_of_execution = jse_itac_marketdata_mitch_v4_07.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Pt Cancellation Flag: Alpha
  index, pt_cancellation_flag = jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.dissect(buffer, index, packet, parent)

  -- Pt Amendment Flag: Alpha
  index, pt_amendment_flag = jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Recovery Trade Message
jse_itac_marketdata_mitch_v4_07.recovery_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.recovery_trade_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.recovery_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.recovery_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.recovery_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Off Book Trade Message: Sent for a trade agreed away from the order book and reported to the
-- exchange.

jse_itac_marketdata_mitch_v4_07.off_book_trade_message = {}

-- Size: Off Book Trade Message
jse_itac_marketdata_mitch_v4_07.off_book_trade_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.executed_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.trade_id.size + 
  jse_itac_marketdata_mitch_v4_07.off_book_trade_type.size + 
  jse_itac_marketdata_mitch_v4_07.trade_time.size + 
  jse_itac_marketdata_mitch_v4_07.trade_date.size + 
  jse_itac_marketdata_mitch_v4_07.last_opt_px.size + 
  jse_itac_marketdata_mitch_v4_07.volatility.size + 
  jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size + 
  jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.size

-- Display: Off Book Trade Message
jse_itac_marketdata_mitch_v4_07.off_book_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Off Book Trade Message
jse_itac_marketdata_mitch_v4_07.off_book_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = jse_itac_marketdata_mitch_v4_07.executed_quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Trade Id: UInt64
  index, trade_id = jse_itac_marketdata_mitch_v4_07.trade_id.dissect(buffer, index, packet, parent)

  -- Off Book Trade Type: Alpha
  index, off_book_trade_type = jse_itac_marketdata_mitch_v4_07.off_book_trade_type.dissect(buffer, index, packet, parent)

  -- Trade Time: Time
  index, trade_time = jse_itac_marketdata_mitch_v4_07.trade_time.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = jse_itac_marketdata_mitch_v4_07.trade_date.dissect(buffer, index, packet, parent)

  -- Last Opt Px: Price
  index, last_opt_px = jse_itac_marketdata_mitch_v4_07.last_opt_px.dissect(buffer, index, packet, parent)

  -- Volatility: Price
  index, volatility = jse_itac_marketdata_mitch_v4_07.volatility.dissect(buffer, index, packet, parent)

  -- Underlying Reference Price: Price
  index, underlying_reference_price = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.dissect(buffer, index, packet, parent)

  -- Pt Cancellation Flag: Alpha
  index, pt_cancellation_flag = jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Off Book Trade Message
jse_itac_marketdata_mitch_v4_07.off_book_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.off_book_trade_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.off_book_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.off_book_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.off_book_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message: Sent for a trade that results from an auction uncrossing.

jse_itac_marketdata_mitch_v4_07.auction_trade_message = {}

-- Size: Auction Trade Message
jse_itac_marketdata_mitch_v4_07.auction_trade_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.quantity.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.trade_id.size + 
  jse_itac_marketdata_mitch_v4_07.auction_type.size + 
  jse_itac_marketdata_mitch_v4_07.last_opt_px.size + 
  jse_itac_marketdata_mitch_v4_07.volatility.size + 
  jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size + 
  jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.size + 
  jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.size + 
  jse_itac_marketdata_mitch_v4_07.venue_of_execution.size

-- Display: Auction Trade Message
jse_itac_marketdata_mitch_v4_07.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
jse_itac_marketdata_mitch_v4_07.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Quantity: UInt32
  index, quantity = jse_itac_marketdata_mitch_v4_07.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Trade Id: UInt64
  index, trade_id = jse_itac_marketdata_mitch_v4_07.trade_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Byte
  index, auction_type = jse_itac_marketdata_mitch_v4_07.auction_type.dissect(buffer, index, packet, parent)

  -- Last Opt Px: Price
  index, last_opt_px = jse_itac_marketdata_mitch_v4_07.last_opt_px.dissect(buffer, index, packet, parent)

  -- Volatility: Price
  index, volatility = jse_itac_marketdata_mitch_v4_07.volatility.dissect(buffer, index, packet, parent)

  -- Underlying Reference Price: Price
  index, underlying_reference_price = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.dissect(buffer, index, packet, parent)

  -- Pt Cancellation Flag: Alpha
  index, pt_cancellation_flag = jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.dissect(buffer, index, packet, parent)

  -- Pt Amendment Flag: Alpha
  index, pt_amendment_flag = jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha
  index, venue_of_execution = jse_itac_marketdata_mitch_v4_07.venue_of_execution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
jse_itac_marketdata_mitch_v4_07.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.auction_trade_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags: Trade level flags carried on the Trade message.

jse_itac_marketdata_mitch_v4_07.trade_flags = {}

-- Size: Trade Flags
jse_itac_marketdata_mitch_v4_07.trade_flags.size = 1

-- Parse: Trade Flags
jse_itac_marketdata_mitch_v4_07.trade_flags.parse = TvbRange.le_uint

-- Display: Trade Flags
jse_itac_marketdata_mitch_v4_07.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trade Condition Flag flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Trade Condition Flag"
  end
  -- Is Crossed Order Trade flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Crossed Order Trade"
  end
  -- Is Fx Auction Trade flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Fx Auction Trade"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
jse_itac_marketdata_mitch_v4_07.trade_flags.bits = function(range, value, packet, parent)

  -- Trade Condition Flag: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_condition_flag, range, value)

  -- Crossed Order Trade: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.crossed_order_trade, range, value)

  -- Fx Auction Trade: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.fx_auction_trade, range, value)

  -- Unused 5: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_5, range, value)
end

-- Dissect: Trade Flags
jse_itac_marketdata_mitch_v4_07.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.trade_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.trade_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message: Sent for a trade that does not result from an order resting on a displayed order
-- book.

jse_itac_marketdata_mitch_v4_07.trade_message = {}

-- Size: Trade Message
jse_itac_marketdata_mitch_v4_07.trade_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.executed_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.trade_id.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book.size + 
  jse_itac_marketdata_mitch_v4_07.trade_flags.size + 
  jse_itac_marketdata_mitch_v4_07.trade_sub_type.size + 
  jse_itac_marketdata_mitch_v4_07.last_opt_px.size + 
  jse_itac_marketdata_mitch_v4_07.volatility.size + 
  jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size + 
  jse_itac_marketdata_mitch_v4_07.venue_of_execution.size + 
  jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.size + 
  jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.size

-- Display: Trade Message
jse_itac_marketdata_mitch_v4_07.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
jse_itac_marketdata_mitch_v4_07.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = jse_itac_marketdata_mitch_v4_07.executed_quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Trade Id: UInt64
  index, trade_id = jse_itac_marketdata_mitch_v4_07.trade_id.dissect(buffer, index, packet, parent)

  -- Sub Book: UInt8
  index, sub_book = jse_itac_marketdata_mitch_v4_07.sub_book.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 4 fields
  index, trade_flags = jse_itac_marketdata_mitch_v4_07.trade_flags.dissect(buffer, index, packet, parent)

  -- Trade Sub Type: Alpha
  index, trade_sub_type = jse_itac_marketdata_mitch_v4_07.trade_sub_type.dissect(buffer, index, packet, parent)

  -- Last Opt Px: Price
  index, last_opt_px = jse_itac_marketdata_mitch_v4_07.last_opt_px.dissect(buffer, index, packet, parent)

  -- Volatility: Price
  index, volatility = jse_itac_marketdata_mitch_v4_07.volatility.dissect(buffer, index, packet, parent)

  -- Underlying Reference Price: Price
  index, underlying_reference_price = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha
  index, venue_of_execution = jse_itac_marketdata_mitch_v4_07.venue_of_execution.dissect(buffer, index, packet, parent)

  -- Pt Cancellation Flag: Alpha
  index, pt_cancellation_flag = jse_itac_marketdata_mitch_v4_07.pt_cancellation_flag.dissect(buffer, index, packet, parent)

  -- Pt Amendment Flag: Alpha
  index, pt_amendment_flag = jse_itac_marketdata_mitch_v4_07.pt_amendment_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
jse_itac_marketdata_mitch_v4_07.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.trade_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Size Message: Sent when an order on the book executes at a price other
-- than its display price, or when the execution is not printable.

jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message = {}

-- Size: Order Executed With Price Size Message
jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.order_id.size + 
  jse_itac_marketdata_mitch_v4_07.executed_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.display_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.trade_id.size + 
  jse_itac_marketdata_mitch_v4_07.printable.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.last_opt_px.size + 
  jse_itac_marketdata_mitch_v4_07.volatility.size + 
  jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size + 
  jse_itac_marketdata_mitch_v4_07.venue_of_execution.size

-- Display: Order Executed With Price Size Message
jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Size Message
jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = jse_itac_marketdata_mitch_v4_07.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = jse_itac_marketdata_mitch_v4_07.executed_quantity.dissect(buffer, index, packet, parent)

  -- Display Quantity: UInt32
  index, display_quantity = jse_itac_marketdata_mitch_v4_07.display_quantity.dissect(buffer, index, packet, parent)

  -- Trade Id: UInt64
  index, trade_id = jse_itac_marketdata_mitch_v4_07.trade_id.dissect(buffer, index, packet, parent)

  -- Printable: Byte
  index, printable = jse_itac_marketdata_mitch_v4_07.printable.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Last Opt Px: Price
  index, last_opt_px = jse_itac_marketdata_mitch_v4_07.last_opt_px.dissect(buffer, index, packet, parent)

  -- Volatility: Price
  index, volatility = jse_itac_marketdata_mitch_v4_07.volatility.dissect(buffer, index, packet, parent)

  -- Underlying Reference Price: Price
  index, underlying_reference_price = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha
  index, venue_of_execution = jse_itac_marketdata_mitch_v4_07.venue_of_execution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Size Message
jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_executed_with_price_size_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Sent when an order on the book executes in full or in part at its display
-- price.

jse_itac_marketdata_mitch_v4_07.order_executed_message = {}

-- Size: Order Executed Message
jse_itac_marketdata_mitch_v4_07.order_executed_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.order_id.size + 
  jse_itac_marketdata_mitch_v4_07.executed_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.trade_id.size + 
  jse_itac_marketdata_mitch_v4_07.last_opt_px.size + 
  jse_itac_marketdata_mitch_v4_07.volatility.size + 
  jse_itac_marketdata_mitch_v4_07.underlying_reference_price.size + 
  jse_itac_marketdata_mitch_v4_07.venue_of_execution.size

-- Display: Order Executed Message
jse_itac_marketdata_mitch_v4_07.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
jse_itac_marketdata_mitch_v4_07.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = jse_itac_marketdata_mitch_v4_07.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: UInt32
  index, executed_quantity = jse_itac_marketdata_mitch_v4_07.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Id: UInt64
  index, trade_id = jse_itac_marketdata_mitch_v4_07.trade_id.dissect(buffer, index, packet, parent)

  -- Last Opt Px: Price
  index, last_opt_px = jse_itac_marketdata_mitch_v4_07.last_opt_px.dissect(buffer, index, packet, parent)

  -- Volatility: Price
  index, volatility = jse_itac_marketdata_mitch_v4_07.volatility.dissect(buffer, index, packet, parent)

  -- Underlying Reference Price: Price
  index, underlying_reference_price = jse_itac_marketdata_mitch_v4_07.underlying_reference_price.dissect(buffer, index, packet, parent)

  -- Venue Of Execution: Alpha
  index, venue_of_execution = jse_itac_marketdata_mitch_v4_07.venue_of_execution.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
jse_itac_marketdata_mitch_v4_07.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_executed_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Clear Message: Sent to instruct the recipient to discard every order held for an
-- instrument on the named book.

jse_itac_marketdata_mitch_v4_07.order_book_clear_message = {}

-- Size: Order Book Clear Message
jse_itac_marketdata_mitch_v4_07.order_book_clear_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book.size + 
  jse_itac_marketdata_mitch_v4_07.book_level.size

-- Display: Order Book Clear Message
jse_itac_marketdata_mitch_v4_07.order_book_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Clear Message
jse_itac_marketdata_mitch_v4_07.order_book_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Sub Book: UInt8
  index, sub_book = jse_itac_marketdata_mitch_v4_07.sub_book.dissect(buffer, index, packet, parent)

  -- Book Level: Byte
  index, book_level = jse_itac_marketdata_mitch_v4_07.book_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Clear Message
jse_itac_marketdata_mitch_v4_07.order_book_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_book_clear_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.order_book_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.order_book_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.order_book_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modified Flags: Whether the modified order retained its priority.

jse_itac_marketdata_mitch_v4_07.order_modified_flags = {}

-- Size: Order Modified Flags
jse_itac_marketdata_mitch_v4_07.order_modified_flags.size = 1

-- Parse: Order Modified Flags
jse_itac_marketdata_mitch_v4_07.order_modified_flags.parse = TvbRange.le_uint

-- Display: Order Modified Flags
jse_itac_marketdata_mitch_v4_07.order_modified_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Priority Flag flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Priority Flag"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Modified Flags
jse_itac_marketdata_mitch_v4_07.order_modified_flags.bits = function(range, value, packet, parent)

  -- Priority Flag: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.priority_flag, range, value)

  -- Unused 7: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_7, range, value)
end

-- Dissect: Order Modified Flags
jse_itac_marketdata_mitch_v4_07.order_modified_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.order_modified_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.order_modified_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.order_modified_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_modified_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.order_modified_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Modified Message: Sent when the quantity or price of an order on the book changes.

jse_itac_marketdata_mitch_v4_07.order_modified_message = {}

-- Size: Order Modified Message
jse_itac_marketdata_mitch_v4_07.order_modified_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.order_id.size + 
  jse_itac_marketdata_mitch_v4_07.new_quantity.size + 
  jse_itac_marketdata_mitch_v4_07.new_price.size + 
  jse_itac_marketdata_mitch_v4_07.order_modified_flags.size

-- Display: Order Modified Message
jse_itac_marketdata_mitch_v4_07.order_modified_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Message
jse_itac_marketdata_mitch_v4_07.order_modified_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = jse_itac_marketdata_mitch_v4_07.order_id.dissect(buffer, index, packet, parent)

  -- New Quantity: UInt32
  index, new_quantity = jse_itac_marketdata_mitch_v4_07.new_quantity.dissect(buffer, index, packet, parent)

  -- New Price: Price
  index, new_price = jse_itac_marketdata_mitch_v4_07.new_price.dissect(buffer, index, packet, parent)

  -- Order Modified Flags: Struct of 2 fields
  index, order_modified_flags = jse_itac_marketdata_mitch_v4_07.order_modified_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modified Message
jse_itac_marketdata_mitch_v4_07.order_modified_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_modified_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.order_modified_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.order_modified_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.order_modified_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Message: Sent when an order is removed from the order book.

jse_itac_marketdata_mitch_v4_07.order_deleted_message = {}

-- Size: Order Deleted Message
jse_itac_marketdata_mitch_v4_07.order_deleted_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.order_id.size

-- Display: Order Deleted Message
jse_itac_marketdata_mitch_v4_07.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
jse_itac_marketdata_mitch_v4_07.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = jse_itac_marketdata_mitch_v4_07.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
jse_itac_marketdata_mitch_v4_07.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.order_deleted_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Attributed Order Flags: Order level flags carried on the Add Attributed Order message.

jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags = {}

-- Size: Add Attributed Order Flags
jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.size = 1

-- Parse: Add Attributed Order Flags
jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.parse = TvbRange.le_uint

-- Display: Add Attributed Order Flags
jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Regular flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Regular"
  end
  -- Is Bulletin Board flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Bulletin Board"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Attributed Order Flags
jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.bits = function(range, value, packet, parent)

  -- Regular: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.regular, range, value)

  -- Unused 4: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_4, range, value)

  -- Bulletin Board: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.bulletin_board, range, value)

  -- Unused 2: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_2, range, value)
end

-- Dissect: Add Attributed Order Flags
jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.add_attributed_order_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Attributed Order Message: Sent when an order carrying the identity of the submitting firm is
-- added to the order book.

jse_itac_marketdata_mitch_v4_07.add_attributed_order_message = {}

-- Size: Add Attributed Order Message
jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.order_id.size + 
  jse_itac_marketdata_mitch_v4_07.side.size + 
  jse_itac_marketdata_mitch_v4_07.quantity.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.attribution.size + 
  jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.size

-- Display: Add Attributed Order Message
jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Attributed Order Message
jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = jse_itac_marketdata_mitch_v4_07.order_id.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = jse_itac_marketdata_mitch_v4_07.side.dissect(buffer, index, packet, parent)

  -- Quantity: UInt32
  index, quantity = jse_itac_marketdata_mitch_v4_07.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha
  index, attribution = jse_itac_marketdata_mitch_v4_07.attribution.dissect(buffer, index, packet, parent)

  -- Add Attributed Order Flags: Struct of 4 fields
  index, add_attributed_order_flags = jse_itac_marketdata_mitch_v4_07.add_attributed_order_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Attributed Order Message
jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.add_attributed_order_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Flags: Order level flags carried on the Add Order message.

jse_itac_marketdata_mitch_v4_07.add_order_flags = {}

-- Size: Add Order Flags
jse_itac_marketdata_mitch_v4_07.add_order_flags.size = 1

-- Parse: Add Order Flags
jse_itac_marketdata_mitch_v4_07.add_order_flags.parse = TvbRange.le_uint

-- Display: Add Order Flags
jse_itac_marketdata_mitch_v4_07.add_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Market Order flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Market Order"
  end
  -- Is Bulletin Board flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Bulletin Board"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Order Flags
jse_itac_marketdata_mitch_v4_07.add_order_flags.bits = function(range, value, packet, parent)

  -- Unused 4: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_4, range, value)

  -- Market Order: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.market_order, range, value)

  -- Bulletin Board: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.bulletin_board, range, value)

  -- Unused 2: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_2, range, value)
end

-- Dissect: Add Order Flags
jse_itac_marketdata_mitch_v4_07.add_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.add_order_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.add_order_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.add_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.add_order_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.add_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Message: Sent when an order is added to the order book.

jse_itac_marketdata_mitch_v4_07.add_order_message = {}

-- Size: Add Order Message
jse_itac_marketdata_mitch_v4_07.add_order_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.order_id.size + 
  jse_itac_marketdata_mitch_v4_07.side.size + 
  jse_itac_marketdata_mitch_v4_07.quantity.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.price.size + 
  jse_itac_marketdata_mitch_v4_07.add_order_flags.size + 
  jse_itac_marketdata_mitch_v4_07.rfq_id.size

-- Display: Add Order Message
jse_itac_marketdata_mitch_v4_07.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
jse_itac_marketdata_mitch_v4_07.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: UInt64
  index, order_id = jse_itac_marketdata_mitch_v4_07.order_id.dissect(buffer, index, packet, parent)

  -- Side: Byte
  index, side = jse_itac_marketdata_mitch_v4_07.side.dissect(buffer, index, packet, parent)

  -- Quantity: UInt32
  index, quantity = jse_itac_marketdata_mitch_v4_07.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Price: Price
  index, price = jse_itac_marketdata_mitch_v4_07.price.dissect(buffer, index, packet, parent)

  -- Add Order Flags: Struct of 4 fields
  index, add_order_flags = jse_itac_marketdata_mitch_v4_07.add_order_flags.dissect(buffer, index, packet, parent)

  -- Rfq Id: Alpha
  index, rfq_id = jse_itac_marketdata_mitch_v4_07.rfq_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
jse_itac_marketdata_mitch_v4_07.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.add_order_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Status Flags: Reserved for future use.

jse_itac_marketdata_mitch_v4_07.symbol_status_flags = {}

-- Size: Symbol Status Flags
jse_itac_marketdata_mitch_v4_07.symbol_status_flags.size = 1

-- Parse: Symbol Status Flags
jse_itac_marketdata_mitch_v4_07.symbol_status_flags.parse = TvbRange.le_uint

-- Display: Symbol Status Flags
jse_itac_marketdata_mitch_v4_07.symbol_status_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Unused 8: 8 Bits
  flags[#flags + 1] = "Unused 8: "..bit.rshift(bit.band(value, 0xFF), 0)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Symbol Status Flags
jse_itac_marketdata_mitch_v4_07.symbol_status_flags.bits = function(range, value, packet, parent)

  -- Unused 8: 8 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_8, range, value)
end

-- Dissect: Symbol Status Flags
jse_itac_marketdata_mitch_v4_07.symbol_status_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.symbol_status_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.symbol_status_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.symbol_status_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_status_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.symbol_status_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Symbol Status Message: Disseminates a change in the trading status of an instrument.

jse_itac_marketdata_mitch_v4_07.symbol_status_message = {}

-- Size: Symbol Status Message
jse_itac_marketdata_mitch_v4_07.symbol_status_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.trading_status.size + 
  jse_itac_marketdata_mitch_v4_07.symbol_status_flags.size + 
  jse_itac_marketdata_mitch_v4_07.reason.size + 
  jse_itac_marketdata_mitch_v4_07.session_change_reason.size + 
  jse_itac_marketdata_mitch_v4_07.new_end_time.size + 
  jse_itac_marketdata_mitch_v4_07.book_type.size

-- Display: Symbol Status Message
jse_itac_marketdata_mitch_v4_07.symbol_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Status Message
jse_itac_marketdata_mitch_v4_07.symbol_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Trading Status: Byte
  index, trading_status = jse_itac_marketdata_mitch_v4_07.trading_status.dissect(buffer, index, packet, parent)

  -- Symbol Status Flags: Struct of 1 fields
  index, symbol_status_flags = jse_itac_marketdata_mitch_v4_07.symbol_status_flags.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = jse_itac_marketdata_mitch_v4_07.reason.dissect(buffer, index, packet, parent)

  -- Session Change Reason: UInt8
  index, session_change_reason = jse_itac_marketdata_mitch_v4_07.session_change_reason.dissect(buffer, index, packet, parent)

  -- New End Time: Extended Time
  index, new_end_time = jse_itac_marketdata_mitch_v4_07.new_end_time.dissect(buffer, index, packet, parent)

  -- Book Type: UInt8
  index, book_type = jse_itac_marketdata_mitch_v4_07.book_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Status Message
jse_itac_marketdata_mitch_v4_07.symbol_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_status_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.symbol_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.symbol_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.symbol_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Directory Flags: Instrument level flags carried on the Symbol Directory message.

jse_itac_marketdata_mitch_v4_07.symbol_directory_flags = {}

-- Size: Symbol Directory Flags
jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.size = 1

-- Parse: Symbol Directory Flags
jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.parse = TvbRange.le_uint

-- Display: Symbol Directory Flags
jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Inverse Order Book flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Inverse Order Book"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Symbol Directory Flags
jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.bits = function(range, value, packet, parent)

  -- Inverse Order Book: 1 Bit
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.inverse_order_book, range, value)

  -- Unused 7: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unused_7, range, value)
end

-- Dissect: Symbol Directory Flags
jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.dissect = function(buffer, offset, packet, parent)
  local size = jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.size
  local range = buffer(offset, size)
  local value = jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.parse(range)
  local display = jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_directory_flags, range, display)

  if show.structs then
    jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Symbol Directory Message: Disseminates the reference data of each instrument carried on the feed.
-- The six fields from Leg 1 Symbol onward are published only on the derivative market data groups;
-- on the equity market data groups the message ends after Corporate Action.

jse_itac_marketdata_mitch_v4_07.symbol_directory_message = {}

-- Calculate size of: Symbol Directory Message
jse_itac_marketdata_mitch_v4_07.symbol_directory_message.size = function(buffer, offset)
  local index = 0

  index = index + jse_itac_marketdata_mitch_v4_07.nanosecond.size

  index = index + jse_itac_marketdata_mitch_v4_07.instrument_id.size

  index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size

  index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size

  index = index + jse_itac_marketdata_mitch_v4_07.symbol_status.size

  index = index + jse_itac_marketdata_mitch_v4_07.isin.size

  index = index + jse_itac_marketdata_mitch_v4_07.symbol.size

  index = index + jse_itac_marketdata_mitch_v4_07.tidm.size

  index = index + jse_itac_marketdata_mitch_v4_07.segment.size

  index = index + jse_itac_marketdata_mitch_v4_07.previous_close_price.size

  index = index + jse_itac_marketdata_mitch_v4_07.expiration_date.size

  index = index + jse_itac_marketdata_mitch_v4_07.underlying.size

  index = index + jse_itac_marketdata_mitch_v4_07.strike_price.size

  index = index + jse_itac_marketdata_mitch_v4_07.option_type.size

  index = index + jse_itac_marketdata_mitch_v4_07.issuer.size

  index = index + jse_itac_marketdata_mitch_v4_07.issue_date.size

  index = index + jse_itac_marketdata_mitch_v4_07.coupon.size

  index = index + jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.size

  index = index + jse_itac_marketdata_mitch_v4_07.sub_book_flags.size

  index = index + jse_itac_marketdata_mitch_v4_07.corporate_action.size

  local message_length = buffer(offset - 3, 2):le_uint()

  if message_length > 332 then
    index = index + jse_itac_marketdata_mitch_v4_07.leg_1_symbol.size

  end

  local message_length = buffer(offset - 3, 2):le_uint()

  if message_length > 332 then
    index = index + jse_itac_marketdata_mitch_v4_07.leg_2_symbol.size

  end

  local message_length = buffer(offset - 3, 2):le_uint()

  if message_length > 332 then
    index = index + jse_itac_marketdata_mitch_v4_07.contract_multiplier.size

  end

  local message_length = buffer(offset - 3, 2):le_uint()

  if message_length > 332 then
    index = index + jse_itac_marketdata_mitch_v4_07.settlement_method.size

  end

  local message_length = buffer(offset - 3, 2):le_uint()

  if message_length > 332 then
    index = index + jse_itac_marketdata_mitch_v4_07.instrument_sub_category.size

  end

  local message_length = buffer(offset - 3, 2):le_uint()

  if message_length > 332 then
    index = index + jse_itac_marketdata_mitch_v4_07.exercise_style.size

  end

  return index
end

-- Display: Symbol Directory Message
jse_itac_marketdata_mitch_v4_07.symbol_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Directory Message
jse_itac_marketdata_mitch_v4_07.symbol_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Symbol Status: Alpha
  index, symbol_status = jse_itac_marketdata_mitch_v4_07.symbol_status.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = jse_itac_marketdata_mitch_v4_07.isin.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = jse_itac_marketdata_mitch_v4_07.symbol.dissect(buffer, index, packet, parent)

  -- Tidm: Alpha
  index, tidm = jse_itac_marketdata_mitch_v4_07.tidm.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = jse_itac_marketdata_mitch_v4_07.segment.dissect(buffer, index, packet, parent)

  -- Previous Close Price: Price
  index, previous_close_price = jse_itac_marketdata_mitch_v4_07.previous_close_price.dissect(buffer, index, packet, parent)

  -- Expiration Date: Date
  index, expiration_date = jse_itac_marketdata_mitch_v4_07.expiration_date.dissect(buffer, index, packet, parent)

  -- Underlying: Alpha
  index, underlying = jse_itac_marketdata_mitch_v4_07.underlying.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = jse_itac_marketdata_mitch_v4_07.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = jse_itac_marketdata_mitch_v4_07.option_type.dissect(buffer, index, packet, parent)

  -- Issuer: Alpha
  index, issuer = jse_itac_marketdata_mitch_v4_07.issuer.dissect(buffer, index, packet, parent)

  -- Issue Date: Date
  index, issue_date = jse_itac_marketdata_mitch_v4_07.issue_date.dissect(buffer, index, packet, parent)

  -- Coupon: Price
  index, coupon = jse_itac_marketdata_mitch_v4_07.coupon.dissect(buffer, index, packet, parent)

  -- Symbol Directory Flags: Struct of 2 fields
  index, symbol_directory_flags = jse_itac_marketdata_mitch_v4_07.symbol_directory_flags.dissect(buffer, index, packet, parent)

  -- Sub Book Flags: Struct of 6 fields
  index, sub_book_flags = jse_itac_marketdata_mitch_v4_07.sub_book_flags.dissect(buffer, index, packet, parent)

  -- Corporate Action: Alpha
  index, corporate_action = jse_itac_marketdata_mitch_v4_07.corporate_action.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 3, 2):le_uint()

  -- Runtime optional field: Leg 1 Symbol
  local leg_1_symbol = nil

  local leg_1_symbol_exists = message_length > 332

  if leg_1_symbol_exists then
    index, leg_1_symbol = jse_itac_marketdata_mitch_v4_07.leg_1_symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Leg 2 Symbol
  local leg_2_symbol = nil

  local leg_2_symbol_exists = message_length > 332

  if leg_2_symbol_exists then
    index, leg_2_symbol = jse_itac_marketdata_mitch_v4_07.leg_2_symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Contract Multiplier
  local contract_multiplier = nil

  local contract_multiplier_exists = message_length > 332

  if contract_multiplier_exists then
    index, contract_multiplier = jse_itac_marketdata_mitch_v4_07.contract_multiplier.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Settlement Method
  local settlement_method = nil

  local settlement_method_exists = message_length > 332

  if settlement_method_exists then
    index, settlement_method = jse_itac_marketdata_mitch_v4_07.settlement_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Instrument Sub Category
  local instrument_sub_category = nil

  local instrument_sub_category_exists = message_length > 332

  if instrument_sub_category_exists then
    index, instrument_sub_category = jse_itac_marketdata_mitch_v4_07.instrument_sub_category.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exercise Style
  local exercise_style = nil

  local exercise_style_exists = message_length > 332

  if exercise_style_exists then
    index, exercise_style = jse_itac_marketdata_mitch_v4_07.exercise_style.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Symbol Directory Message
jse_itac_marketdata_mitch_v4_07.symbol_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.symbol_directory_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.symbol_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.symbol_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.symbol_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Sent to signal the start and end of the trading day.

jse_itac_marketdata_mitch_v4_07.system_event_message = {}

-- Size: System Event Message
jse_itac_marketdata_mitch_v4_07.system_event_message.size =
  jse_itac_marketdata_mitch_v4_07.nanosecond.size + 
  jse_itac_marketdata_mitch_v4_07.event_code.size

-- Display: System Event Message
jse_itac_marketdata_mitch_v4_07.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
jse_itac_marketdata_mitch_v4_07.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: UInt32
  index, nanosecond = jse_itac_marketdata_mitch_v4_07.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Byte
  index, event_code = jse_itac_marketdata_mitch_v4_07.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
jse_itac_marketdata_mitch_v4_07.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.system_event_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: Sent for every second in which at least one application message is generated. All
-- subsequent messages carry a nanosecond offset from this time.

jse_itac_marketdata_mitch_v4_07.time_message = {}

-- Size: Time Message
jse_itac_marketdata_mitch_v4_07.time_message.size =
  jse_itac_marketdata_mitch_v4_07.seconds.size

-- Display: Time Message
jse_itac_marketdata_mitch_v4_07.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
jse_itac_marketdata_mitch_v4_07.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: UInt32
  index, seconds = jse_itac_marketdata_mitch_v4_07.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  jse_itac_marketdata_mitch_v4_07.seconds.current = seconds

  if not packet.visited then
    jse_itac_marketdata_mitch_v4_07.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: Time Message
jse_itac_marketdata_mitch_v4_07.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.time_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Complete Message: Sent by the server to mark the end of a snapshot.

jse_itac_marketdata_mitch_v4_07.snapshot_complete_message = {}

-- Size: Snapshot Complete Message
jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.size =
  jse_itac_marketdata_mitch_v4_07.sequence_number.size + 
  jse_itac_marketdata_mitch_v4_07.segment.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book_flags.size + 
  jse_itac_marketdata_mitch_v4_07.trading_status.size

-- Display: Snapshot Complete Message
jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Complete Message
jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: UInt32
  index, sequence_number = jse_itac_marketdata_mitch_v4_07.sequence_number.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = jse_itac_marketdata_mitch_v4_07.segment.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Sub Book Flags: Struct of 6 fields
  index, sub_book_flags = jse_itac_marketdata_mitch_v4_07.sub_book_flags.dissect(buffer, index, packet, parent)

  -- Trading Status: Byte
  index, trading_status = jse_itac_marketdata_mitch_v4_07.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Complete Message
jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_complete_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Response Message: Sent by the server in response to a Snapshot Request.

jse_itac_marketdata_mitch_v4_07.snapshot_response_message = {}

-- Size: Snapshot Response Message
jse_itac_marketdata_mitch_v4_07.snapshot_response_message.size =
  jse_itac_marketdata_mitch_v4_07.sequence_number.size + 
  jse_itac_marketdata_mitch_v4_07.order_count.size + 
  jse_itac_marketdata_mitch_v4_07.status.size + 
  jse_itac_marketdata_mitch_v4_07.snapshot_type.size + 
  jse_itac_marketdata_mitch_v4_07.request_id.size

-- Display: Snapshot Response Message
jse_itac_marketdata_mitch_v4_07.snapshot_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Response Message
jse_itac_marketdata_mitch_v4_07.snapshot_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: UInt32
  index, sequence_number = jse_itac_marketdata_mitch_v4_07.sequence_number.dissect(buffer, index, packet, parent)

  -- Order Count: UInt32
  index, order_count = jse_itac_marketdata_mitch_v4_07.order_count.dissect(buffer, index, packet, parent)

  -- Status: Byte
  index, status = jse_itac_marketdata_mitch_v4_07.status.dissect(buffer, index, packet, parent)

  -- Snapshot Type: UInt8
  index, snapshot_type = jse_itac_marketdata_mitch_v4_07.snapshot_type.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = jse_itac_marketdata_mitch_v4_07.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Response Message
jse_itac_marketdata_mitch_v4_07.snapshot_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_response_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.snapshot_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.snapshot_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.snapshot_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Response Message: Sent by the server in response to a Replay Request.

jse_itac_marketdata_mitch_v4_07.replay_response_message = {}

-- Size: Replay Response Message
jse_itac_marketdata_mitch_v4_07.replay_response_message.size =
  jse_itac_marketdata_mitch_v4_07.market_data_group.size + 
  jse_itac_marketdata_mitch_v4_07.first_message.size + 
  jse_itac_marketdata_mitch_v4_07.count.size + 
  jse_itac_marketdata_mitch_v4_07.status.size

-- Display: Replay Response Message
jse_itac_marketdata_mitch_v4_07.replay_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Response Message
jse_itac_marketdata_mitch_v4_07.replay_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Data Group: Byte
  index, market_data_group = jse_itac_marketdata_mitch_v4_07.market_data_group.dissect(buffer, index, packet, parent)

  -- First Message: UInt32
  index, first_message = jse_itac_marketdata_mitch_v4_07.first_message.dissect(buffer, index, packet, parent)

  -- Count: UInt16
  index, count = jse_itac_marketdata_mitch_v4_07.count.dissect(buffer, index, packet, parent)

  -- Status: Byte
  index, status = jse_itac_marketdata_mitch_v4_07.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Response Message
jse_itac_marketdata_mitch_v4_07.replay_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.replay_response_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.replay_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.replay_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.replay_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: Sent by the server in response to a Login Request.

jse_itac_marketdata_mitch_v4_07.login_response_message = {}

-- Size: Login Response Message
jse_itac_marketdata_mitch_v4_07.login_response_message.size =
  jse_itac_marketdata_mitch_v4_07.status.size

-- Display: Login Response Message
jse_itac_marketdata_mitch_v4_07.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
jse_itac_marketdata_mitch_v4_07.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status: Byte
  index, status = jse_itac_marketdata_mitch_v4_07.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
jse_itac_marketdata_mitch_v4_07.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.login_response_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request Message: Sent by the client to log out of the market data gateway. Carries no
-- fields beyond the message header.

jse_itac_marketdata_mitch_v4_07.logout_request_message = {}

-- Display: Logout Request Message
jse_itac_marketdata_mitch_v4_07.logout_request_message.display = function(packet, parent, length)
  return "Logout Request Message"
end


-- Dissect: Logout Request Message
jse_itac_marketdata_mitch_v4_07.logout_request_message.dissect = function(buffer, offset, packet, parent)
  local display = jse_itac_marketdata_mitch_v4_07.logout_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Snapshot Request Message: Sent by the client on the recovery channel to request a snapshot of
-- current state.

jse_itac_marketdata_mitch_v4_07.snapshot_request_message = {}

-- Size: Snapshot Request Message
jse_itac_marketdata_mitch_v4_07.snapshot_request_message.size =
  jse_itac_marketdata_mitch_v4_07.sequence_number.size + 
  jse_itac_marketdata_mitch_v4_07.segment.size + 
  jse_itac_marketdata_mitch_v4_07.instrument_id.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_a.size + 
  jse_itac_marketdata_mitch_v4_07.reserved_b.size + 
  jse_itac_marketdata_mitch_v4_07.sub_book_flags.size + 
  jse_itac_marketdata_mitch_v4_07.snapshot_type.size + 
  jse_itac_marketdata_mitch_v4_07.recover_from_time.size + 
  jse_itac_marketdata_mitch_v4_07.request_id.size

-- Display: Snapshot Request Message
jse_itac_marketdata_mitch_v4_07.snapshot_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Request Message
jse_itac_marketdata_mitch_v4_07.snapshot_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: UInt32
  index, sequence_number = jse_itac_marketdata_mitch_v4_07.sequence_number.dissect(buffer, index, packet, parent)

  -- Segment: Alpha
  index, segment = jse_itac_marketdata_mitch_v4_07.segment.dissect(buffer, index, packet, parent)

  -- Instrument Id: UInt32
  index, instrument_id = jse_itac_marketdata_mitch_v4_07.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved A: Byte
  if show.padding then
    index, reserved_a = jse_itac_marketdata_mitch_v4_07.reserved_a.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_a.size
  end

  -- Reserved B: Byte
  if show.padding then
    index, reserved_b = jse_itac_marketdata_mitch_v4_07.reserved_b.dissect(buffer, index, packet, parent)
  else
    index = index + jse_itac_marketdata_mitch_v4_07.reserved_b.size
  end

  -- Sub Book Flags: Struct of 6 fields
  index, sub_book_flags = jse_itac_marketdata_mitch_v4_07.sub_book_flags.dissect(buffer, index, packet, parent)

  -- Snapshot Type: UInt8
  index, snapshot_type = jse_itac_marketdata_mitch_v4_07.snapshot_type.dissect(buffer, index, packet, parent)

  -- Recover From Time: Time
  index, recover_from_time = jse_itac_marketdata_mitch_v4_07.recover_from_time.dissect(buffer, index, packet, parent)

  -- Request Id: UInt32
  index, request_id = jse_itac_marketdata_mitch_v4_07.request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Request Message
jse_itac_marketdata_mitch_v4_07.snapshot_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.snapshot_request_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.snapshot_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.snapshot_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.snapshot_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Message: Sent by the client on the replay channel to request retransmission of a
-- range of messages.

jse_itac_marketdata_mitch_v4_07.replay_request_message = {}

-- Size: Replay Request Message
jse_itac_marketdata_mitch_v4_07.replay_request_message.size =
  jse_itac_marketdata_mitch_v4_07.market_data_group.size + 
  jse_itac_marketdata_mitch_v4_07.first_message.size + 
  jse_itac_marketdata_mitch_v4_07.count.size

-- Display: Replay Request Message
jse_itac_marketdata_mitch_v4_07.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
jse_itac_marketdata_mitch_v4_07.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Data Group: Byte
  index, market_data_group = jse_itac_marketdata_mitch_v4_07.market_data_group.dissect(buffer, index, packet, parent)

  -- First Message: UInt32
  index, first_message = jse_itac_marketdata_mitch_v4_07.first_message.dissect(buffer, index, packet, parent)

  -- Count: UInt16
  index, count = jse_itac_marketdata_mitch_v4_07.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
jse_itac_marketdata_mitch_v4_07.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.replay_request_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Message: Sent by the client to log in to the market data gateway.

jse_itac_marketdata_mitch_v4_07.login_request_message = {}

-- Size: Login Request Message
jse_itac_marketdata_mitch_v4_07.login_request_message.size =
  jse_itac_marketdata_mitch_v4_07.username.size + 
  jse_itac_marketdata_mitch_v4_07.password.size

-- Display: Login Request Message
jse_itac_marketdata_mitch_v4_07.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
jse_itac_marketdata_mitch_v4_07.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: Alpha
  index, username = jse_itac_marketdata_mitch_v4_07.username.dissect(buffer, index, packet, parent)

  -- Password: Alpha
  index, password = jse_itac_marketdata_mitch_v4_07.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
jse_itac_marketdata_mitch_v4_07.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.login_request_message, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

jse_itac_marketdata_mitch_v4_07.payload = {}

-- Dissect: Payload
jse_itac_marketdata_mitch_v4_07.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Request Message
  if message_type == 0x01 then
    return jse_itac_marketdata_mitch_v4_07.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Request Message
  if message_type == 0x03 then
    return jse_itac_marketdata_mitch_v4_07.replay_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Snapshot Request Message
  if message_type == 0x81 then
    return jse_itac_marketdata_mitch_v4_07.snapshot_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Request Message
  if message_type == 0x05 then
    return jse_itac_marketdata_mitch_v4_07.logout_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return jse_itac_marketdata_mitch_v4_07.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Response Message
  if message_type == 0x04 then
    return jse_itac_marketdata_mitch_v4_07.replay_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Snapshot Response Message
  if message_type == 0x82 then
    return jse_itac_marketdata_mitch_v4_07.snapshot_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Snapshot Complete Message
  if message_type == 0x83 then
    return jse_itac_marketdata_mitch_v4_07.snapshot_complete_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x54 then
    return jse_itac_marketdata_mitch_v4_07.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect System Event Message
  if message_type == 0x53 then
    return jse_itac_marketdata_mitch_v4_07.system_event_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Directory Message
  if message_type == 0x52 then
    return jse_itac_marketdata_mitch_v4_07.symbol_directory_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Status Message
  if message_type == 0x48 then
    return jse_itac_marketdata_mitch_v4_07.symbol_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Message
  if message_type == 0x41 then
    return jse_itac_marketdata_mitch_v4_07.add_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Attributed Order Message
  if message_type == 0x46 then
    return jse_itac_marketdata_mitch_v4_07.add_attributed_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Deleted Message
  if message_type == 0x44 then
    return jse_itac_marketdata_mitch_v4_07.order_deleted_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modified Message
  if message_type == 0x55 then
    return jse_itac_marketdata_mitch_v4_07.order_modified_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Book Clear Message
  if message_type == 0x79 then
    return jse_itac_marketdata_mitch_v4_07.order_book_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x45 then
    return jse_itac_marketdata_mitch_v4_07.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed With Price Size Message
  if message_type == 0x43 then
    return jse_itac_marketdata_mitch_v4_07.order_executed_with_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Message
  if message_type == 0x50 then
    return jse_itac_marketdata_mitch_v4_07.trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0x51 then
    return jse_itac_marketdata_mitch_v4_07.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Off Book Trade Message
  if message_type == 0x78 then
    return jse_itac_marketdata_mitch_v4_07.off_book_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Recovery Trade Message
  if message_type == 0x76 then
    return jse_itac_marketdata_mitch_v4_07.recovery_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Info Message
  if message_type == 0x49 then
    return jse_itac_marketdata_mitch_v4_07.auction_info_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x77 then
    return jse_itac_marketdata_mitch_v4_07.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Extended Statistics Message
  if message_type == 0x80 then
    return jse_itac_marketdata_mitch_v4_07.extended_statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect News Message
  if message_type == 0x75 then
    return jse_itac_marketdata_mitch_v4_07.news_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Top Of Book Message
  if message_type == 0x71 then
    return jse_itac_marketdata_mitch_v4_07.top_of_book_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Indicative Quote Info Message
  if message_type == 0x69 then
    return jse_itac_marketdata_mitch_v4_07.indicative_quote_info_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Jse Mitch Udp Message Header

jse_itac_marketdata_mitch_v4_07.message_header = {}

-- Size: Message Header
jse_itac_marketdata_mitch_v4_07.message_header.size =
  jse_itac_marketdata_mitch_v4_07.message_length.size + 
  jse_itac_marketdata_mitch_v4_07.message_type.size

-- Display: Message Header
jse_itac_marketdata_mitch_v4_07.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
jse_itac_marketdata_mitch_v4_07.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = jse_itac_marketdata_mitch_v4_07.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 29 values
  index, message_type = jse_itac_marketdata_mitch_v4_07.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
jse_itac_marketdata_mitch_v4_07.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.message_header, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Jse Mitch Udp Message

jse_itac_marketdata_mitch_v4_07.message = {}

-- Display: Message
jse_itac_marketdata_mitch_v4_07.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
jse_itac_marketdata_mitch_v4_07.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = jse_itac_marketdata_mitch_v4_07.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 29 branches
  index = jse_itac_marketdata_mitch_v4_07.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
jse_itac_marketdata_mitch_v4_07.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(jse_itac_marketdata_mitch_v4_07.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_jse_itac_marketdata_mitch_v4_07.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jse_itac_marketdata_mitch_v4_07.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = jse_itac_marketdata_mitch_v4_07.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(jse_itac_marketdata_mitch_v4_07.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_jse_itac_marketdata_mitch_v4_07.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jse_itac_marketdata_mitch_v4_07.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Unit Header: Jse Mitch Udp Unit Header

jse_itac_marketdata_mitch_v4_07.unit_header = {}

-- Size: Unit Header
jse_itac_marketdata_mitch_v4_07.unit_header.size =
  jse_itac_marketdata_mitch_v4_07.length.size + 
  jse_itac_marketdata_mitch_v4_07.message_count.size + 
  jse_itac_marketdata_mitch_v4_07.market_data_group.size + 
  jse_itac_marketdata_mitch_v4_07.sequence_number.size

-- Display: Unit Header
jse_itac_marketdata_mitch_v4_07.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
jse_itac_marketdata_mitch_v4_07.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = jse_itac_marketdata_mitch_v4_07.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = jse_itac_marketdata_mitch_v4_07.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: Byte
  index, market_data_group = jse_itac_marketdata_mitch_v4_07.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: UInt32
  index, sequence_number = jse_itac_marketdata_mitch_v4_07.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Header
jse_itac_marketdata_mitch_v4_07.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07.fields.unit_header, buffer(offset, 0))
    local index = jse_itac_marketdata_mitch_v4_07.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jse_itac_marketdata_mitch_v4_07.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jse_itac_marketdata_mitch_v4_07.unit_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Jse Mitch Udp Packet

jse_itac_marketdata_mitch_v4_07.packet = {}

-- Verify required size of Udp packet
jse_itac_marketdata_mitch_v4_07.packet.requiredsize = function(buffer)
  return buffer:len() >= jse_itac_marketdata_mitch_v4_07.unit_header.size
end

-- Dissect Packet
jse_itac_marketdata_mitch_v4_07.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = jse_itac_marketdata_mitch_v4_07.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  jse_itac_marketdata_mitch_v4_07.seconds.current = data.seconds.frames[packet.number]
  jse_itac_marketdata_mitch_v4_07.conversation.current = data

  local index = 0

  -- Unit Header: Struct of 4 fields
  index, unit_header = jse_itac_marketdata_mitch_v4_07.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_jse_itac_marketdata_mitch_v4_07.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 3 then
      parent:add_proto_expert_info(omi_jse_itac_marketdata_mitch_v4_07.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = jse_itac_marketdata_mitch_v4_07.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_jse_itac_marketdata_mitch_v4_07.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_jse_itac_marketdata_mitch_v4_07.init()
  jse_itac_marketdata_mitch_v4_07.seconds.current = nil
  jse_itac_marketdata_mitch_v4_07.conversation.current = nil
  jse_itac_marketdata_mitch_v4_07.conversation.flows = {}
end

-- Dissector for Jse Itac MarketData Mitch 4.07
function omi_jse_itac_marketdata_mitch_v4_07.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_jse_itac_marketdata_mitch_v4_07.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_jse_itac_marketdata_mitch_v4_07, buffer(), omi_jse_itac_marketdata_mitch_v4_07.description, "("..buffer:len().." Bytes)")
  return jse_itac_marketdata_mitch_v4_07.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
jse_itac_marketdata_mitch_v4_07.packet.fingerprint = function(buffer)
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

  -- Snapshot Request Message
  if message_type == 0x81 then
    return true
  end

  -- Logout Request Message
  if message_type == 0x05 then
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

  -- Snapshot Response Message
  if message_type == 0x82 then
    return true
  end

  -- Snapshot Complete Message
  if message_type == 0x83 then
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

  -- Off Book Trade Message
  if message_type == 0x78 then
    return true
  end

  -- Recovery Trade Message
  if message_type == 0x76 then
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

  -- Extended Statistics Message
  if message_type == 0x80 then
    return true
  end

  -- News Message
  if message_type == 0x75 then
    return true
  end

  -- Top Of Book Message
  if message_type == 0x71 then
    return true
  end

  -- Indicative Quote Info Message
  if message_type == 0x69 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Jse Itac MarketData Mitch 4.07 (Udp)
local function omi_jse_itac_marketdata_mitch_v4_07_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jse_itac_marketdata_mitch_v4_07.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not jse_itac_marketdata_mitch_v4_07.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jse_itac_marketdata_mitch_v4_07
  omi_jse_itac_marketdata_mitch_v4_07.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Jse Itac MarketData Mitch 4.07
omi_jse_itac_marketdata_mitch_v4_07:register_heuristic("udp", omi_jse_itac_marketdata_mitch_v4_07_udp_heuristic)

-- Register Jse Itac MarketData Mitch 4.07 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_jse_itac_marketdata_mitch_v4_07)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: JSE Limited
--   Version: 4.07
--   Date: Monday, April 20, 2026
--   Specification: JSE Volume 05 - Market Data Gateway MITCH-UDP.pdf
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
