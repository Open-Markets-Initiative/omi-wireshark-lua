-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Protocol
local omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2 = Proto("Omi.Cboe.CxeEquities.MulticastDepthOfBook.Pitch.v6.2", "Cboe CxeEquities MulticastDepthOfBook Pitch 6.2")

-- Protocol table
local cboe_cxeequities_multicastdepthofbook_pitch_v6_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Fields
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_flags = ProtoField.new("Add Flags", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.addflags", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.auction_type = ProtoField.new("Auction Type", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.auctiontype", ftypes.STRING, nil, nil, nil, "O = Opening Auction C = Closing Auction H = Halt Auction V = Volatility Auction")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.bats_trade_timing_indicator = ProtoField.new("Bats Trade Timing Indicator", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.batstradetimingindicator", ftypes.STRING, nil, nil, nil, "MMT Level n/a")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.bats_transaction_sub_category = ProtoField.new("Bats Transaction Sub Category", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.batstransactionsubcategory", ftypes.STRING, nil, nil, nil, "MMT Level n/a")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.benchmark_indicator = ProtoField.new("Benchmark Indicator", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.benchmarkindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.5")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.buy_shares = ProtoField.new("Buy Shares", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.buyshares", ftypes.UINT32, nil, nil, nil, "Number of shares on the buy side at the Indicative Price")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.cancelled_shares_long = ProtoField.new("Cancelled Shares Long", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.cancelledshareslong", ftypes.UINT32, nil, nil, nil, "Number of shares cancelled")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.cancelled_shares_short = ProtoField.new("Cancelled Shares Short", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.cancelledsharesshort", ftypes.UINT16, nil, nil, nil, "Number of shares cancelled")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.crossing_trade = ProtoField.new("Crossing Trade", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.crossingtrade", ftypes.STRING, nil, nil, nil, "MMT Level 3.3")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.currency = ProtoField.new("Currency", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.currency", ftypes.STRING, nil, nil, nil, "Traded currency.")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.ex_cum_dividend = ProtoField.new("Ex Cum Dividend", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.excumdividend", ftypes.STRING, nil, nil, nil, "MMT Level 3.6")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.executed_shares = ProtoField.new("Executed Shares", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.executedshares", ftypes.UINT32, nil, nil, nil, "Number of shares executed")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.execution_flags = ProtoField.new("Execution Flags", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.executionflags", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.execution_id = ProtoField.new("Execution Id", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.executionid", ftypes.UINT64, nil, nil, nil, "BATS Chi-X Europe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break Message.")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.execution_venue = ProtoField.new("Execution Venue", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.executionvenue", ftypes.STRING, nil, nil, nil, "The venue on which the trade executed, when applicable. This will contain the MIC representing the venue on which the trade occurred, where applicable. e.g. for BATS Chi-X Europe NT trades, this shall be BATE or CHIX as applicable. Where no MIC is applicable, this field will be blank. A special value of AUT can be used to identify OTC trades executed in an automated manner.")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.indicativeprice", ftypes.UINT64, nil, nil, nil, "Price at which the auction would match if executed at the time of the message")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.length = ProtoField.new("Length", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.market_mechanism = ProtoField.new("Market Mechanism", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.marketmechanism", ftypes.STRING, nil, nil, nil, "MMT Level 1")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_count = ProtoField.new("Message Count", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_length = ProtoField.new("Message Length", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_type = ProtoField.new("Message Type", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.modification_indicator = ProtoField.new("Modification Indicator", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.modificationindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.4")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.negotiated_trade = ProtoField.new("Negotiated Trade", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.negotiatedtrade", ftypes.STRING, nil, nil, nil, "MMT Level 3.2")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.order_id = ProtoField.new("Order Id", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.participant_id = ProtoField.new("Participant Id", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.participantid", ftypes.STRING, nil, nil, nil, "Attributes this quote to a particular participant.")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.price_determination = ProtoField.new("Price Determination", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.pricedetermination", ftypes.STRING, nil, nil, nil, "0 = Normal 1 = Manual (Price override by Market Supervision)")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.price_long = ProtoField.new("Price Long", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.pricelong", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.price_short = ProtoField.new("Price Short", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.publication_mode = ProtoField.new("Publication Mode", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.publicationmode", ftypes.STRING, nil, nil, nil, "MMT Level 4")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.quantity_long = ProtoField.new("Quantity Long", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.quantitylong", ftypes.UINT32, nil, nil, nil, "Number of shares being added to the book (may be less than the number entered)")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.quantityshort", ftypes.UINT16, nil, nil, nil, "Number of shares being added to the book (may be less than the number entered)")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reference_price = ProtoField.new("Reference Price", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.referenceprice", ftypes.UINT64)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.remaining_shares = ProtoField.new("Remaining Shares", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.remainingshares", ftypes.UINT32, nil, nil, nil, "Number of shares remaining after the execution")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reserved_8 = ProtoField.new("Reserved 8", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.reserved8", ftypes.BYTES)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.sell_shares = ProtoField.new("Sell Shares", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.sellshares", ftypes.UINT32, nil, nil, nil, "Number of shares on the sell side at the Indicative Price")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.sequence = ProtoField.new("Sequence", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.shares_extended = ProtoField.new("Shares Extended", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.sharesextended", ftypes.UINT64, nil, nil, nil, "Number of shares executed")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.shares_long = ProtoField.new("Shares Long", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.shareslong", ftypes.UINT32, nil, nil, nil, "Number of shares associated with this order after this modify (may be less than the number of shares entered)")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.shares_short = ProtoField.new("Shares Short", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.sharesshort", ftypes.UINT16, nil, nil, nil, "Number of shares associated with this order after this modify (may be less than the number of shares entered)")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.si_quote = ProtoField.new("Si Quote", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.siquote", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "‘SI Quote’ indicator. If set, indicates this Add represents an ”SI Quote”.")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.sideindicator", ftypes.STRING, nil, nil, nil, "B = Buy Order S = Sell Order")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.statistic_type = ProtoField.new("Statistic Type", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.statistictype", ftypes.STRING, nil, nil, nil, "C = Closing Price H = High Price L = Low Price O = Opening Price P = Previous Closing Price")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.status = ProtoField.new("Status", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.status", ftypes.STRING, nil, nil, nil, "T = Trading R = Off-Book Reporting C = Closed S = Suspension N = No Reference Price V = Volatility Interruption O = Opening Auction E = Closing Auction H = Halt M = Market Order Imbalance Extension P = Price Monitoring Extension")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.symbol_long = ProtoField.new("Symbol Long", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.symbollong", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.symbol_short = ProtoField.new("Symbol Short", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.symbolshort", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time = ProtoField.new("Time", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight London time")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time_offset = ProtoField.new("Time Offset", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_flags = ProtoField.new("Trade Flags", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradeflags", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_id = ProtoField.new("Trade Id", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradeid", ftypes.UINT64, nil, nil, nil, "BATS Chi-X Europe generated identifier of this trade. This identifier is guaranteed to be unique for at least 7 calendar days.")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_report_flags = ProtoField.new("Trade Report Flags", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradereportflags", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_timestamp_utc = ProtoField.new("Trade Timestamp", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date/Time on which the trade occurred, encoded as the number of nanoseconds since the January 1st 1970 UTC (also known as the Unix epoch).")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_timestamp = ProtoField.new("Trade Timestamp", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date/Time on which the trade occurred, encoded as the number of nanoseconds since the January 1st 1970 UTC (also known as the Unix epoch).")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trading_mode = ProtoField.new("Trading Mode", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradingmode", ftypes.STRING, nil, nil, nil, "MMT Level 2")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.transaction_category = ProtoField.new("Transaction Category", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.transactioncategory", ftypes.STRING, nil, nil, nil, "MMT Level 3.1")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unit = ProtoField.new("Unit", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unused_1 = ProtoField.new("Unused 1", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.unused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Reserved")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unused_6 = ProtoField.new("Unused 6", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.unused6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved")

-- Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Framing
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message = ProtoField.new("Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.message", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_header = ProtoField.new("Message Header", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.messageheader", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.packet = ProtoField.new("Packet", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.packet_header = ProtoField.new("Packet Header", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.packetheader", ftypes.STRING)

-- Cboe CxeEquities MulticastDepthOfBook 6.2 Application Messages
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_order_expanded_message = ProtoField.new("Add Order Expanded Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.addorderexpandedmessage", ftypes.STRING, nil, nil, nil, "Add Order — Expanded")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.addorderlongmessage", ftypes.STRING, nil, nil, nil, "Add Order — Long")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.addordershortmessage", ftypes.STRING, nil, nil, nil, "Add Order — Short")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.auctionsummarymessage", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.auctionupdatemessage", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.deleteordermessage", ftypes.STRING, nil, nil, nil, "Delete Order")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.endofsessionmessage", ftypes.STRING, nil, nil, nil, "End of Session")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "Modify Order — Long")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "Modify Order — Short")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.order_executed_at_price_size_message = ProtoField.new("Order Executed At Price Size Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.orderexecutedatpricesizemessage", ftypes.STRING, nil, nil, nil, "Order Executed at Price/Size")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size — Long")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size — Short")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.statistics_message = ProtoField.new("Statistics Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.statisticsmessage", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time_message = ProtoField.new("Time Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.timemessage", ftypes.STRING, nil, nil, nil, "Time")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradebreakmessage", ftypes.STRING, nil, nil, nil, "Trade Break")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradelongmessage", ftypes.STRING, nil, nil, nil, "Trade — Long")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_report_message = ProtoField.new("Trade Report Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradereportmessage", ftypes.STRING)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradeshortmessage", ftypes.STRING, nil, nil, nil, "Trade — Short")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Trading Status")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.unitclearmessage", ftypes.STRING, nil, nil, nil, "Unit Clear")

-- Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Generated Fields
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_index = ProtoField.new("Message Index", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.messageindex", ftypes.UINT16)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.messagesequencenumber", ftypes.UINT64)
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.timestamp = ProtoField.new("Timestamp", "cboe.cxeequities.multicastdepthofbook.pitch.v6.2.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Show Options
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_application_messages then
    show.application_messages = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_headers then
    show.headers = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_headers
  end
  if show.padding ~= omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_padding then
    show.padding = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_padding
  end
  if show.structs ~= omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_structs then
    show.structs = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_indexes then
    show.indexes = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_sequences then
    show.sequences = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.show_sequences
  end
  if cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format ~= omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.timestamp_format then
    cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.prefs.timestamp_format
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
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation = {}
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.data = function(packet)
  local key = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.key(packet)
  local data = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.current = nil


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
-- Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Type: O = Opening Auction C = Closing Auction H = Halt Auction V = Volatility Auction

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type = {}

-- Size: Auction Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.size = 1

-- Parse: Auction Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.labels = {
  ["O"] = "Auction Type: Opening Auction (O)",
  ["C"] = "Auction Type: Closing Auction (C)",
  ["H"] = "Auction Type: Halt Auction (H)",
  ["V"] = "Auction Type: Volatility Auction (V)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bats Trade Timing Indicator: MMT Level n/a

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator = {}

-- Size: Bats Trade Timing Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.size = 1

-- Parse: Bats Trade Timing Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.parse = TvbRange.string

-- Display: Bats Trade Timing Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.labels = {
  ["1"] = "Bats Trade Timing Indicator: The Trade Was Reported To Bats Chi X Europe Late (1)",
  ["2"] = "Bats Trade Timing Indicator: The Trade Was Reported To Bats Chi X Europe Out Of The Main Session (2)",
  ["-"] = "Bats Trade Timing Indicator: Otherwise Note This Flag Is Not Defined By Mmt (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.labels[value] or "Bats Trade Timing Indicator: Unknown("..value..")"
end

-- Dissect: Bats Trade Timing Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.bats_trade_timing_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bats Transaction Sub Category: MMT Level n/a

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category = {}

-- Size: Bats Transaction Sub Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.size = 1

-- Parse: Bats Transaction Sub Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.parse = TvbRange.string

-- Display: Bats Transaction Sub Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.labels = {
  ["-"] = "Bats Transaction Sub Category: Not Defined Note This Flag Is Not Defined By Mmt And Is Reserved For Future Use (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.labels[value] or "Bats Transaction Sub Category: Unknown("..value..")"
end

-- Dissect: Bats Transaction Sub Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.bats_transaction_sub_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark Indicator: MMT Level 3.5

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator = {}

-- Size: Benchmark Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.size = 1

-- Parse: Benchmark Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.parse = TvbRange.string

-- Display: Benchmark Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.labels = {
  ["B"] = "Benchmark Indicator: Benchmark Trade If Optionally Set By Reporting Party (B)",
  ["-"] = "Benchmark Indicator: Not Specified (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.labels[value] or "Benchmark Indicator: Unknown("..value..")"
end

-- Dissect: Benchmark Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.benchmark_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Shares: Number of shares on the buy side at the Indicative Price

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares = {}

-- Size: Buy Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.size = 4

-- Parse: Buy Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.parse = TvbRange.le_uint

-- Display: Buy Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.display = function(value)
  return "Buy Shares: "..value
end

-- Dissect: Buy Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.buy_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares Long: Number of shares cancelled

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long = {}

-- Size: Cancelled Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.size = 4

-- Parse: Cancelled Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.parse = TvbRange.le_uint

-- Display: Cancelled Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.display = function(value)
  return "Cancelled Shares Long: "..value
end

-- Dissect: Cancelled Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.cancelled_shares_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares Short: Number of shares cancelled

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short = {}

-- Size: Cancelled Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.size = 2

-- Parse: Cancelled Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.parse = TvbRange.le_uint

-- Display: Cancelled Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.display = function(value)
  return "Cancelled Shares Short: "..value
end

-- Dissect: Cancelled Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.cancelled_shares_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Trade: MMT Level 3.3

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade = {}

-- Size: Crossing Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.size = 1

-- Parse: Crossing Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.parse = TvbRange.string

-- Display: Crossing Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.labels = {
  ["X"] = "Crossing Trade: Crossing Trade (X)",
  ["-"] = "Crossing Trade: Not Specified (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.labels[value] or "Crossing Trade: Unknown("..value..")"
end

-- Dissect: Crossing Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.crossing_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Traded currency.

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency = {}

-- Size: Currency
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency.size = 3

-- Display: Currency
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ex Cum Dividend: MMT Level 3.6

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend = {}

-- Size: Ex Cum Dividend
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.size = 1

-- Parse: Ex Cum Dividend
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.parse = TvbRange.string

-- Display: Ex Cum Dividend
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.labels = {
  ["E"] = "Ex Cum Dividend: Ex Cum Dividend If Optionally Set By Reporting Party (E)",
  ["-"] = "Ex Cum Dividend: Not Specified (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.labels[value] or "Ex Cum Dividend: Unknown("..value..")"
end

-- Dissect: Ex Cum Dividend
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.ex_cum_dividend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares: Number of shares executed

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares = {}

-- Size: Executed Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.size = 4

-- Parse: Executed Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.parse = TvbRange.le_uint

-- Display: Executed Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: BATS Chi-X Europe generated day-unique execution identifier of this execution.
-- Execution Id is also referenced in the Trade Break Message.

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id = {}

-- Size: Execution Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.size = 8

-- Parse: Execution Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Venue: The venue on which the trade executed, when applicable. This will contain the
-- MIC representing the venue on which the trade occurred, where applicable. e.g. for BATS Chi-X
-- Europe NT trades, this shall be BATE or CHIX as applicable. Where no MIC is applicable, this
-- field will be blank. A special value of AUT can be used to identify OTC trades executed in an
-- automated manner.

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue = {}

-- Size: Execution Venue
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue.size = 4

-- Display: Execution Venue
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Execution Venue: No Value"
  end

  return "Execution Venue: "..value
end

-- Dissect: Execution Venue
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Execution Venue: No Value"
  end

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.execution_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Price at which the auction would match if executed at the time of the message

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price = {}

-- Size: Indicative Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.size = 8

-- Parse: Indicative Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Dissect: Indicative Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length = {}

-- Size: Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.size = 2

-- Parse: Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Mechanism: MMT Level 1

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism = {}

-- Size: Market Mechanism
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.size = 1

-- Parse: Market Mechanism
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.parse = TvbRange.string

-- Display: Market Mechanism
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.labels = {
  ["1"] = "Market Mechanism: Central Limit Order Book (1)",
  ["2"] = "Market Mechanism: Quote Driven Market (2)",
  ["3"] = "Market Mechanism: Dark Order Book (3)",
  ["4"] = "Market Mechanism: Off Book (4)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.labels[value] or "Market Mechanism: Unknown("..value..")"
end

-- Dissect: Market Mechanism
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.market_mechanism, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count = {}

-- Size: Message Count
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.size = 1

-- Parse: Message Count
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length = {}

-- Size: Message Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.size = 1

-- Parse: Message Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type = {}

-- Size: Message Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.size = 1

-- Parse: Message Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.display = function(value)
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0x40 then
    return "Message Type: Add Order Long Message (0x40)"
  end
  if value == 0x22 then
    return "Message Type: Add Order Short Message (0x22)"
  end
  if value == 0x2f then
    return "Message Type: Add Order Expanded Message (0x2f)"
  end
  if value == 0x23 then
    return "Message Type: Order Executed Message (0x23)"
  end
  if value == 0x24 then
    return "Message Type: Order Executed At Price Size Message (0x24)"
  end
  if value == 0x25 then
    return "Message Type: Reduce Size Long Message (0x25)"
  end
  if value == 0x26 then
    return "Message Type: Reduce Size Short Message (0x26)"
  end
  if value == 0x27 then
    return "Message Type: Modify Order Long Message (0x27)"
  end
  if value == 0x28 then
    return "Message Type: Modify Order Short Message (0x28)"
  end
  if value == 0x29 then
    return "Message Type: Delete Order Message (0x29)"
  end
  if value == 0x41 then
    return "Message Type: Trade Long Message (0x41)"
  end
  if value == 0x2B then
    return "Message Type: Trade Short Message (0x2B)"
  end
  if value == 0x2C then
    return "Message Type: Trade Break Message (0x2C)"
  end
  if value == 0x32 then
    return "Message Type: Trade Report Message (0x32)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0x34 then
    return "Message Type: Statistics Message (0x34)"
  end
  if value == 0x95 then
    return "Message Type: Auction Update Message (0x95)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modification Indicator: MMT Level 3.4

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator = {}

-- Size: Modification Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.size = 1

-- Parse: Modification Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.parse = TvbRange.string

-- Display: Modification Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.labels = {
  ["A"] = "Modification Indicator: Indicates A Modification Of A Previously Reported Trade (A)",
  ["C"] = "Modification Indicator: Indicates A Cancellation Of A Previously Reported Trade (C)",
  ["-"] = "Modification Indicator: Not Specified (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.labels[value] or "Modification Indicator: Unknown("..value..")"
end

-- Dissect: Modification Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.modification_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Negotiated Trade: MMT Level 3.2

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade = {}

-- Size: Negotiated Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.size = 1

-- Parse: Negotiated Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.parse = TvbRange.string

-- Display: Negotiated Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.labels = {
  ["N"] = "Negotiated Trade: Negotiated Trade (N)",
  ["-"] = "Negotiated Trade: Not Specified (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.labels[value] or "Negotiated Trade: Unknown("..value..")"
end

-- Dissect: Negotiated Trade
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.negotiated_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id = {}

-- Size: Order Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size = 8

-- Parse: Order Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Attributes this quote to a particular participant.

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id = {}

-- Size: Participant Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id.size = 4

-- Display: Participant Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Determination: 0 = Normal 1 = Manual (Price override by Market Supervision)

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination = {}

-- Size: Price Determination
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.size = 1

-- Parse: Price Determination
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.parse = TvbRange.string

-- Display: Price Determination
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.labels = {
  ["0"] = "Price Determination: Normal (0)",
  ["1"] = "Price Determination: Manual Price Override By Market Supervision (1)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.labels[value] or "Price Determination: Unknown("..value..")"
end

-- Dissect: Price Determination
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.price_determination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The limit order price

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long = {}

-- Size: Price Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size = 8

-- Parse: Price Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.parse = TvbRange.le_uint64

-- Display: Price Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size
  local range = buffer(offset, length)
  local raw = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.parse(range)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.translate(raw)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short = {}

-- Size: Price Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.size = 2

-- Parse: Price Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.parse(range)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.translate(raw)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publication Mode: MMT Level 4

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode = {}

-- Size: Publication Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.size = 1

-- Parse: Publication Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.parse = TvbRange.string

-- Display: Publication Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.labels = {
  ["1"] = "Publication Mode: Trade Report Has Been Delayed At The Request Of The Reporting Party (1)",
  ["-"] = "Publication Mode: Not Specified (-)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.labels[value] or "Publication Mode: Unknown("..value..")"
end

-- Dissect: Publication Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.publication_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Long: Number of shares being added to the book (may be less than the number entered)

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long = {}

-- Size: Quantity Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.size = 4

-- Parse: Quantity Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.parse = TvbRange.le_uint

-- Display: Quantity Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.quantity_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Number of shares being added to the book (may be less than the number entered)

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short = {}

-- Size: Quantity Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.size = 2

-- Parse: Quantity Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price = {}

-- Size: Reference Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.size = 8

-- Parse: Reference Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Shares: Number of shares remaining after the execution

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares = {}

-- Size: Remaining Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.size = 4

-- Parse: Remaining Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.parse = TvbRange.le_uint

-- Display: Remaining Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.display = function(value)
  return "Remaining Shares: "..value
end

-- Dissect: Remaining Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.remaining_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3 = {}

-- Size: Reserved 3
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.size = 3

-- Parse: Reserved 3
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.parse(range):tohex(false, " ")
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8 = {}

-- Size: Reserved 8
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.size = 8

-- Parse: Reserved 8
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.parse(range):tohex(false, " ")
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Shares: Number of shares on the sell side at the Indicative Price

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares = {}

-- Size: Sell Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.size = 4

-- Parse: Sell Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.parse = TvbRange.le_uint

-- Display: Sell Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.display = function(value)
  return "Sell Shares: "..value
end

-- Dissect: Sell Shares
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.sell_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence = {}

-- Size: Sequence
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.size = 4

-- Parse: Sequence
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Extended: Number of shares executed

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended = {}

-- Size: Shares Extended
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.size = 8

-- Parse: Shares Extended
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.parse = TvbRange.le_uint64

-- Display: Shares Extended
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.display = function(value)
  return "Shares Extended: "..value
end

-- Dissect: Shares Extended
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.shares_extended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Long: Number of shares associated with this order after this modify (may be less than the
-- number of shares entered)

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long = {}

-- Size: Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.size = 4

-- Parse: Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.parse = TvbRange.le_uint

-- Display: Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.display = function(value)
  return "Shares Long: "..value
end

-- Dissect: Shares Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.shares_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Short: Number of shares associated with this order after this modify (may be less than the
-- number of shares entered)

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short = {}

-- Size: Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.size = 2

-- Parse: Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.parse = TvbRange.le_uint

-- Display: Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.display = function(value)
  return "Shares Short: "..value
end

-- Dissect: Shares Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.shares_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: B = Buy Order S = Sell Order

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator = {}

-- Size: Side Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.size = 1

-- Parse: Side Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Type: C = Closing Price H = High Price L = Low Price O = Opening Price P = Previous
-- Closing Price

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type = {}

-- Size: Statistic Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.size = 1

-- Parse: Statistic Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.parse = TvbRange.string

-- Display: Statistic Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.labels = {
  ["C"] = "Statistic Type: Closing Price (C)",
  ["H"] = "Statistic Type: High Price (H)",
  ["L"] = "Statistic Type: Low Price (L)",
  ["O"] = "Statistic Type: Opening Price (O)",
  ["P"] = "Statistic Type: Previous Closing Price (P)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.labels[value] or "Statistic Type: Unknown("..value..")"
end

-- Dissect: Statistic Type
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.statistic_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: T = Trading R = Off-Book Reporting C = Closed S = Suspension N = No Reference Price V =
-- Volatility Interruption O = Opening Auction E = Closing Auction H = Halt M = Market Order
-- Imbalance Extension P = Price Monitoring Extension

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status = {}

-- Size: Status
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.size = 1

-- Parse: Status
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.parse = TvbRange.string

-- Display: Status
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.labels = {
  ["T"] = "Status: Trading (T)",
  ["R"] = "Status: Off Book Reporting (R)",
  ["C"] = "Status: Closed (C)",
  ["S"] = "Status: Suspension (S)",
  ["N"] = "Status: No Reference Price (N)",
  ["V"] = "Status: Volatility Interruption (V)",
  ["O"] = "Status: Opening Auction (O)",
  ["E"] = "Status: Closing Auction (E)",
  ["H"] = "Status: Halt (H)",
  ["M"] = "Status: Market Order Imbalance Extension (M)",
  ["P"] = "Status: Price Monitoring Extension (P)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Long: Symbol right padded with spaces

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long = {}

-- Size: Symbol Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size = 8

-- Display: Symbol Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.display = function(value)
  return "Symbol Long: "..value
end

-- Dissect: Symbol Long
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Short: Symbol right padded with spaces

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short = {}

-- Size: Symbol Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.size = 6

-- Display: Symbol Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.display = function(value)
  return "Symbol Short: "..value
end

-- Dissect: Symbol Short
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds from midnight London time

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time = {}

-- Size: Time
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.size = 4

-- Parse: Time
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.parse = TvbRange.le_uint

-- Store: Time
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.current = nil

-- Generated: Time
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.generated = function(value, range, packet, parent)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.display(value)
  local time = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset = {}

-- Size: Time Offset
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size = 4

-- Parse: Time Offset
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: BATS Chi-X Europe generated identifier of this trade. This identifier is guaranteed to
-- be unique for at least 7 calendar days.

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id = {}

-- Size: Trade Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.size = 8

-- Parse: Trade Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Timestamp: Date/Time on which the trade occurred, encoded as the number of nanoseconds
-- since the January 1st 1970 UTC (also known as the Unix epoch).

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp = {}

-- Size: Trade Timestamp
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp.size = 8

-- Parse: Trade Timestamp
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp.parse = TvbRange.le_uint64

-- Dissect: Trade Timestamp
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_timestamp
  if cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format == 3 then field = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Mode: MMT Level 2

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode = {}

-- Size: Trading Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.size = 1

-- Parse: Trading Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.parse = TvbRange.string

-- Display: Trading Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.labels = {
  ["2"] = "Trading Mode: Continuous Trading (2)",
  ["3"] = "Trading Mode: At Market Close Trading (3)",
  ["4"] = "Trading Mode: Out Of Main Session (4)",
  ["5"] = "Trading Mode: Trade Reporting On Exchange (5)",
  ["6"] = "Trading Mode: Trade Reporting Off Exchange (6)",
  ["7"] = "Trading Mode: Trade Reporting Systematic Internalizer (7)",
  ["O"] = "Trading Mode: Scheduled Opening Auction (O)",
  ["K"] = "Trading Mode: Scheduled Closing Auction (K)",
  ["I"] = "Trading Mode: Scheduled Intraday Auction (I)",
  ["U"] = "Trading Mode: Unscheduled Auction (U)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.labels[value] or "Trading Mode: Unknown("..value..")"
end

-- Dissect: Trading Mode
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trading_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Category: MMT Level 3.1

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category = {}

-- Size: Transaction Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.size = 1

-- Parse: Transaction Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.parse = TvbRange.string

-- Display: Transaction Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.labels = {
  ["P"] = "Transaction Category: Plain Vanilla Trade (P)",
  ["D"] = "Transaction Category: Dark Trade (D)",
  ["T"] = "Transaction Category: Technical Trade (T)",
  ["G"] = "Transaction Category: Give Up Give In Trade (G)",
  ["F"] = "Transaction Category: Trade With Conditions (F)",
}

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.display = function(value)
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.labels[value] or "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.transaction_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit = {}

-- Size: Unit
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.size = 1

-- Parse: Unit
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.size
  local range = buffer(offset, length)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp = {}

-- Translate: Timestamp
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.translate(time_offset, stored_time)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.timestamp, range, value, display)

  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.generated(stored_time, range, packet, parent)

  display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp_format ~= 0 then
    local stored_time = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.current

    if stored_time ~= nil then
      return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe CxeEquities MulticastDepthOfBook Pitch 6.2
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Summary Message

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.size

-- Display: Auction Summary Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  -- Shares Long: Binary
  index, shares_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update Message

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message = {}

-- Size: Auction Update Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.size

-- Display: Auction Update Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary
  index, reference_price = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Shares: Binary
  index, buy_shares = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.buy_shares.dissect(buffer, index, packet, parent)

  -- Sell Shares: Binary
  index, sell_shares = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sell_shares.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary
  index, indicative_price = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.indicative_price.dissect(buffer, index, packet, parent)

  -- Reserved 8: Binary
  if show.padding then
    index, reserved_8 = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_8.size
  end

  return index
end

-- Dissect: Auction Update Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Message

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message = {}

-- Size: Statistics Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.size

-- Display: Statistics Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  -- Statistic Type: Alphanumeric
  index, statistic_type = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistic_type.dissect(buffer, index, packet, parent)

  -- Price Determination: Alphanumeric
  index, price_determination = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_determination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.statistics_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: Trading Status

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message = {}

-- Size: Trading Status Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.size

-- Display: Trading Status Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Status: Alpha
  index, status = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.status.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reserved_3.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session Message: End of Session

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message = {}

-- Size: End Of Session Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size

-- Display: End Of Session Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Flags

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags = {}

-- Size: Trade Report Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.size

-- Display: Trade Report Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bats Trade Timing Indicator: Alphanumeric
  index, bats_trade_timing_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_trade_timing_indicator.dissect(buffer, index, packet, parent)

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alphanumeric
  index, transaction_category = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.dissect(buffer, index, packet, parent)

  -- Negotiated Trade: Alphanumeric
  index, negotiated_trade = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.negotiated_trade.dissect(buffer, index, packet, parent)

  -- Crossing Trade: Alphanumeric
  index, crossing_trade = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.crossing_trade.dissect(buffer, index, packet, parent)

  -- Modification Indicator: Alphanumeric
  index, modification_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modification_indicator.dissect(buffer, index, packet, parent)

  -- Benchmark Indicator: Alphanumeric
  index, benchmark_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.benchmark_indicator.dissect(buffer, index, packet, parent)

  -- Ex Cum Dividend: Alphanumeric
  index, ex_cum_dividend = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.dissect(buffer, index, packet, parent)

  -- Publication Mode: Alphanumeric
  index, publication_mode = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.publication_mode.dissect(buffer, index, packet, parent)

  -- Bats Transaction Sub Category: Alphanumeric
  index, bats_transaction_sub_category = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.bats_transaction_sub_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_report_flags, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message = {}

-- Size: Trade Report Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.size

-- Display: Trade Report Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Shares Extended: Binary
  index, shares_extended = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_extended.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Timestamp: Binary
  index, trade_timestamp = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_timestamp.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alphanumeric
  index, execution_venue = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_venue.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.currency.dissect(buffer, index, packet, parent)

  -- Trade Report Flags: Struct of 11 fields
  index, trade_report_flags = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_report_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: Trade Break

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message = {}

-- Size: Trade Break Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.size

-- Display: Trade Break Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags = {}

-- Size: Trade Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.size

-- Display: Trade Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alphanumeric
  index, transaction_category = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.transaction_category.dissect(buffer, index, packet, parent)

  -- Ex Cum Dividend: Alphanumeric
  index, ex_cum_dividend = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_flags, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: Trade — Short

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message = {}

-- Size: Trade Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.size

-- Display: Trade Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.dissect(buffer, index, packet, parent)

  -- Shares Short: Binary
  index, shares_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Alphanumeric
  index, symbol_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 4 fields
  index, trade_flags = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: Trade — Long

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message = {}

-- Size: Trade Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.size

-- Display: Trade Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.dissect(buffer, index, packet, parent)

  -- Shares Long: Binary
  index, shares_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 4 fields
  index, trade_flags = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: Delete Order

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message = {}

-- Size: Delete Order Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size

-- Display: Delete Order Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Short Message: Modify Order — Short

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.size

-- Display: Modify Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Shares Short: Binary
  index, shares_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: Modify Order — Long

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size

-- Display: Modify Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Shares Long: Binary
  index, shares_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.shares_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size — Short

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.size

-- Display: Reduce Size Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Shares Short: Binary
  index, cancelled_shares_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size — Long

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.size

-- Display: Reduce Size Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Shares Long: Binary
  index, cancelled_shares_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.cancelled_shares_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Flags

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags = {}

-- Size: Execution Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.size

-- Display: Execution Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_mode.dissect(buffer, index, packet, parent)

  -- Ex Cum Dividend: Alphanumeric
  index, ex_cum_dividend = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.ex_cum_dividend.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.execution_flags, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed At Price Size Message: Order Executed at Price/Size

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message = {}

-- Size: Order Executed At Price Size Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.size

-- Display: Order Executed At Price Size Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed At Price Size Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Executed Shares: Binary
  index, executed_shares = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.dissect(buffer, index, packet, parent)

  -- Remaining Shares: Binary
  index, remaining_shares = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.remaining_shares.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  -- Execution Flags: Struct of 3 fields
  index, execution_flags = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed At Price Size Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.order_executed_at_price_size_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message = {}

-- Size: Order Executed Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.size

-- Display: Order Executed Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Executed Shares: Binary
  index, executed_shares = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.executed_shares.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_id.dissect(buffer, index, packet, parent)

  -- Execution Flags: Struct of 3 fields
  index, execution_flags = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Flags

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags = {}

-- Size: Add Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.size = 1

-- Parse: Add Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.parse = TvbRange.le_uint

-- Display: Add Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Si Quote flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Si Quote"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.bits = function(range, value, packet, parent)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unused_1, range, value)

  -- Si Quote: 1 Bit
  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.si_quote, range, value)

  -- Unused 6: 6 Bit
  tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unused_6, range, value)
end

-- Dissect: Add Flags
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.size
  local range = buffer(offset, size)
  local value = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.parse(range)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_flags, range, display)

  if show.structs then
    cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Expanded Message: Add Order — Expanded

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message = {}

-- Size: Add Order Expanded Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id.size

-- Display: Add Order Expanded Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Expanded Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_flags.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Expanded Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_order_expanded_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: Add Order — Short

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.size

-- Display: Add Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Alphanumeric
  index, symbol_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: Add Order — Long

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.size

-- Display: Add Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Long: Binary
  index, quantity_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.quantity_long.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.price_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: Unit Clear

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_offset.size

-- Display: Unit Clear Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: Time

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message = {}

-- Size: Time Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.size

-- Display: Time Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.current = time

  if not packet.visited then
    cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.current.time.last = time
  end

  return index
end

-- Dissect: Time Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.time_message, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.payload = {}

-- Dissect: Payload
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x40 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Expanded Message
  if message_type == 0x2f then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.add_order_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed At Price Size Message
  if message_type == 0x24 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.order_executed_at_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x41 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Report Message
  if message_type == 0x32 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trade_report_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.end_of_session_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x34 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Update Message
  if message_type == 0x95 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.auction_summary_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header = {}

-- Size: Message Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.size

-- Display: Message Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 21 values
  index, message_type = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_header, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message = {}

-- Read runtime size of: Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message_sequence_number, UInt64.new(cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 21 branches
  index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.message, buffer(offset, 0))
    local current = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.heartbeat = {}

-- Display: Heartbeat
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.messages = {}

-- Dispatch: Messages
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.messages.dispatch = {
  [0] = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header = {}

-- Size: Packet Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.size =
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.size + 
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.size

-- Display: Packet Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.fields.packet_header, buffer(offset, 0))
    local index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet = {}

-- Verify required size of Udp packet
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.size
end

-- Dissect Packet
cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.current = data.time.frames[packet.number]
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cxeequities_multicastdepthofbook_pitch_v6_2.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.init()
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.time.current = nil
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.current = nil
  cboe_cxeequities_multicastdepthofbook_pitch_v6_2.conversation.flows = {}
end

-- Dissector for Cboe CxeEquities MulticastDepthOfBook Pitch 6.2
function omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2, buffer(), omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.description, "("..buffer:len().." Bytes)")
  return cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 (Udp)
local function omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cxeequities_multicastdepthofbook_pitch_v6_2.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2
  omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CxeEquities MulticastDepthOfBook Pitch 6.2
omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2:register_heuristic("udp", omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2_udp_heuristic)

-- Register Cboe CxeEquities MulticastDepthOfBook Pitch 6.2 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_cxeequities_multicastdepthofbook_pitch_v6_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 6.2
--   Since: 6.0
--   Date: Tuesday, January 21, 2014
--   Specification: BATS_Europe_MC_PITCH_Specification_Effective.pdf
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
