-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Protocol
local omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68 = Proto("Omi.Cboe.CboeEurope.MulticastTradeReporting.Pitch.v6.68", "Cboe CboeEurope MulticastTradeReporting Pitch 6.68")

-- Protocol table
local cboe_cboeeurope_multicasttradereporting_pitch_v6_68 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Fields
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_flags = ProtoField.new("Add Flags", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.addflags", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.algorithmic_indicator = ProtoField.new("Algorithmic Indicator", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.algorithmicindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.9")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.algorithmic_trade = ProtoField.new("Algorithmic Trade", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.algorithmictrade", ftypes.STRING, nil, nil, nil, "MMT Level 3.9")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.auction_type = ProtoField.new("Auction Type", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.auctiontype", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.benchmark_reference_price_indicator = ProtoField.new("Benchmark Reference Price Indicator", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.benchmarkreferencepriceindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.5")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.cancelled_shares_long = ProtoField.new("Cancelled Shares Long", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.cancelledshareslong", ftypes.UINT32, nil, nil, nil, "Number of shares cancelled")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.cancelled_shares_short = ProtoField.new("Cancelled Shares Short", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.cancelledsharesshort", ftypes.UINT16, nil, nil, nil, "Number of shares cancelled")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.cboe_trade_flags = ProtoField.new("Cboe Trade Flags", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.cboetradeflags", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.contracts_short = ProtoField.new("Contracts Short", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.contractsshort", ftypes.UINT16, nil, nil, nil, "Incremental number of contracts executed")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.crossing_trade = ProtoField.new("Crossing Trade", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.crossingtrade", ftypes.STRING, nil, nil, nil, "MMT Level 3.3")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.currency = ProtoField.new("Currency", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.currency", ftypes.STRING, nil, nil, nil, "Traded currency.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.deferral_or_enrichment_type = ProtoField.new("Deferral Or Enrichment Type", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.deferralorenrichmenttype", ftypes.STRING, nil, nil, nil, "MMT Level 4.2")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.duplicative_indicator = ProtoField.new("Duplicative Indicator", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.duplicativeindicator", ftypes.STRING, nil, nil, nil, "MMT Level 5")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.ex_cum_dividend = ProtoField.new("Ex Cum Dividend", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.excumdividend", ftypes.STRING, nil, nil, nil, "MMT Level 3.6")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.executed_shares = ProtoField.new("Executed Shares", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.executedshares", ftypes.UINT32, nil, nil, nil, "Number of shares executed")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.execution_flags = ProtoField.new("Execution Flags", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.executionflags", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.execution_id = ProtoField.new("Execution Id", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.execution_venue = ProtoField.new("Execution Venue", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.executionvenue", ftypes.STRING, nil, nil, nil, "The venue on which the trade executed, when applicable")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.extended_trade_flags = ProtoField.new("Extended Trade Flags", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.extendedtradeflags", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.includes_primary = ProtoField.new("Includes Primary", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.includesprimary", ftypes.STRING, nil, nil, nil, "Indicates whether the Cboe EBBO used to collar this update includes the Primary Market quotes")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_price = ProtoField.new("Index Price", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indexprice", ftypes.DOUBLE, nil, nil, nil, "Price of the index")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_status = ProtoField.new("Index Status", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indexstatus", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_ticker = ProtoField.new("Index Ticker", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indexticker", ftypes.STRING, nil, nil, nil, "Index ticker code")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_timestamp = ProtoField.new("Index Timestamp", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indextimestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the auction would match if executed at the time of the message")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.indicative_shares = ProtoField.new("Indicative Shares", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indicativeshares", ftypes.UINT32, nil, nil, nil, "Number of shares at the Indicative Price")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.length = ProtoField.new("Length", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.market_mechanism = ProtoField.new("Market Mechanism", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.marketmechanism", ftypes.STRING, nil, nil, nil, "MMT Level level 1")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_count = ProtoField.new("Message Count", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_length = ProtoField.new("Message Length", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_type = ProtoField.new("Message Type", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.modification_indicator = ProtoField.new("Modification Indicator", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.modificationindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.4")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.negotiated_trade = ProtoField.new("Negotiated Trade", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.negotiatedtrade", ftypes.STRING, nil, nil, nil, "MMT Levels 3.2")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.off_book_automated_indicator = ProtoField.new("Off Book Automated Indicator", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.offbookautomatedindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.7")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.order_id = ProtoField.new("Order Id", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.outside_tolerance = ProtoField.new("Outside Tolerance", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.outsidetolerance", ftypes.STRING, nil, nil, nil, "Indicates whether the price on this update is outside the Cboe EBBO collar")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.participant_id = ProtoField.new("Participant Id", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.participantid", ftypes.STRING, nil, nil, nil, "Attributes this quote to a particular participant")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_determination = ProtoField.new("Price Determination", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.pricedetermination", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_formation_discovery_process = ProtoField.new("Price Formation Discovery Process", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.priceformationdiscoveryprocess", ftypes.STRING, nil, nil, nil, "MMT Level 3.8")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_long = ProtoField.new("Price Long", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.pricelong", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_short = ProtoField.new("Price Short", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.publication_mode_deferral_reason = ProtoField.new("Publication Mode Deferral Reason", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.publicationmodedeferralreason", ftypes.STRING, nil, nil, nil, "MMT Level 4.1")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.quantity = ProtoField.new("Quantity", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.quantity", ftypes.UINT32, nil, nil, nil, "Number of shares added to the complex book (may be less than the number entered).")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.quantityshort", ftypes.UINT16, nil, nil, nil, "Number of shares being added to the complex book (may be less than the number entered).")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reference_price = ProtoField.new("Reference Price", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price used in tie-breaker situations")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.remaining_shares = ProtoField.new("Remaining Shares", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.remainingshares", ftypes.UINT32, nil, nil, nil, "Number of shares remaining after the execution")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.sequence = ProtoField.new("Sequence", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.shares_extended = ProtoField.new("Shares Extended", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.sharesextended", ftypes.UINT64, nil, nil, nil, "Number of shares executed")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.shares_long = ProtoField.new("Shares Long", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.shareslong", ftypes.UINT32, nil, nil, nil, "Number of shares associated with this order after this modify")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.shares_short = ProtoField.new("Shares Short", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.sharesshort", ftypes.UINT16, nil, nil, nil, "Number of shares associated with this order after this modify")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.si_quote = ProtoField.new("Si Quote", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.siquote", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Add represents SI Quote")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.sideindicator", ftypes.STRING, nil, nil, nil, "Order Side")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.special_dividend = ProtoField.new("Special Dividend", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.specialdividend", ftypes.STRING, nil, nil, nil, "MMT Level 3.6")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.statistic_type = ProtoField.new("Statistic Type", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.statistictype", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.symbol_extended = ProtoField.new("Symbol Extended", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.symbolextended", ftypes.STRING, nil, nil, nil, "Symbol in ISIN")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.symbol_long = ProtoField.new("Symbol Long", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.symbollong", ftypes.STRING, nil, nil, nil, "Symbol")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.symbol_short = ProtoField.new("Symbol Short", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.symbolshort", ftypes.STRING, nil, nil, nil, "Symbol")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time = ProtoField.new("Time", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Eastern Time")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time_offset = ProtoField.new("Time Offset", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_flags = ProtoField.new("Trade Flags", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradeflags", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_id = ProtoField.new("Trade Id", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradeid", ftypes.UINT64, nil, nil, nil, "Cboe generated identifier of this trade. This identifier is guaranteed to be unique for at least 7 calendar days.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_timestamp_utc = ProtoField.new("Trade Timestamp", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date/Time on which the trade occurred, encoded as the number of nanoseconds since the January 1st 1970 UTC (also known as the Unix epoch).")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_timestamp = ProtoField.new("Trade Timestamp", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date/Time on which the trade occurred, encoded as the number of nanoseconds since the January 1st 1970 UTC (also known as the Unix epoch).")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_types = ProtoField.new("Trade Types", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradetypes", ftypes.STRING, nil, nil, nil, "MMT Levels 3.5, 3.11, and 3.12")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trading_mode = ProtoField.new("Trading Mode", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradingmode", ftypes.STRING, nil, nil, nil, "MMT Level level 2")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trading_status = ProtoField.new("Trading Status", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradingstatus", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.transaction_category = ProtoField.new("Transaction Category", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.transactioncategory", ftypes.STRING, nil, nil, nil, "MMT Level 3.1 and 3.13")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unit = ProtoField.new("Unit", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unused_1 = ProtoField.new("Unused 1", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.unused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Reserved")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unused_6 = ProtoField.new("Unused 6", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.unused6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved 2-7 Bits")

-- Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Framing
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message = ProtoField.new("Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.message", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_header = ProtoField.new("Message Header", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.messageheader", ftypes.STRING)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.packet = ProtoField.new("Packet", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.packet_header = ProtoField.new("Packet Header", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.packetheader", ftypes.STRING)

-- Cboe CboeEurope MulticastTradeReporting 6.68 Application Messages
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_order_expanded_message = ProtoField.new("Add Order Expanded Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.addorderexpandedmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction in a Cboe auction eligible security")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.auction_update_message = ProtoField.new("Auction Update Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.auctionupdatemessage", ftypes.STRING, nil, nil, nil, "Auction Update messages are used to disseminate indicative price and size information during auctions for Cboe auction eligible securities")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever an open order is completely cancelled. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.end_of_session = ProtoField.new("End Of Session", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.endofsession", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_quote_edsp_message = ProtoField.new("Index Quote Edsp Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indexquoteedspmessage", ftypes.STRING, nil, nil, nil, "Index Quote EDSP Messages are sent at end of day")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_quote_message = ProtoField.new("Index Quote Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.indexquotemessage", ftypes.STRING, nil, nil, nil, "Index Quote Messages are sent every second")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.order_executed_at_price_size_message = ProtoField.new("Order Executed At Price Size Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.orderexecutedatpricesizemessage", ftypes.STRING, nil, nil, nil, "Order Executed at Price/Size messages are sent when a visible order on the Cboe book is executed in whole or in part at a different price than the limit price on the original Add Order message or the limit order price in the latest Modify Order message referencing the Order Id.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when a visible order on the Cboe book is executed in whole or in part")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.statistics_message = ProtoField.new("Statistics Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.statisticsmessage", ftypes.STRING, nil, nil, nil, "The Statistics Message is used to disseminate the statistics prices: opening, closing, high, low")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time_message = ProtoField.new("Time Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradebreakmessage", ftypes.STRING, nil, nil, nil, "Trade Break. Laid out by the Trade Break message example (Appendix): 14 bytes, Time Offset then Execution Id")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_extended_message = ProtoField.new("Trade Extended Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradeextendedmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_unknown_symbol_message = ProtoField.new("Trade Unknown Symbol Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradeunknownsymbolmessage", ftypes.STRING, nil, nil, nil, "This message provides details of trades reported to Cboe, but traded on a symbol not currently known to Cboe")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a complex instrument.")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.transaction_begin_message = ProtoField.new("Transaction Begin Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.transactionbeginmessage", ftypes.STRING, nil, nil, nil, "The Transaction Begin message indicates any subsequent messages, up to the accompanying Transaction End message, are all part of the same transaction block")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.transaction_end_message = ProtoField.new("Transaction End Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.transactionendmessage", ftypes.STRING, nil, nil, nil, "The Transaction End message indicates that a transaction indicated by a previous Transaction Begin message has completed")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header")

-- Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Generated Fields
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_index = ProtoField.new("Message Index", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.messageindex", ftypes.UINT16)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.messagesequencenumber", ftypes.UINT64)
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.timestamp = ProtoField.new("Timestamp", "cboe.cboeeurope.multicasttradereporting.pitch.v6.68.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime Europe/London", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Show Options
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_application_messages then
    show.application_messages = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_headers then
    show.headers = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_headers
  end
  if show.padding ~= omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_padding then
    show.padding = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_padding
  end
  if show.structs ~= omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_structs then
    show.structs = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_indexes then
    show.indexes = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_sequences then
    show.sequences = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.show_sequences
  end
  if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format ~= omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.timestamp_format then
    cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.prefs.timestamp_format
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
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation = {}
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.data = function(packet)
  local key = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.key(packet)
  local data = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.current = nil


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
-- Cboe CboeEurope MulticastTradeReporting Pitch 6.68 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Algorithmic Indicator: MMT Level 3.9

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator = {}

-- Size: Algorithmic Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.size = 1

-- Parse: Algorithmic Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.parse = TvbRange.string

-- Display: Algorithmic Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.display = function(value)
  return "Algorithmic Indicator: "..value
end

-- Dissect: Algorithmic Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.algorithmic_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algorithmic Trade: MMT Level 3.9

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade = {}

-- Size: Algorithmic Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.size = 1

-- Parse: Algorithmic Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.parse = TvbRange.string

-- Display: Algorithmic Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.labels = {
  ["H"] = "Algorithmic Trade: Algorithmic Trade (H)",
  ["-"] = "Algorithmic Trade: Non Algorithmic Trade (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.labels[value] or "Algorithmic Trade: Unknown("..value..")"
end

-- Dissect: Algorithmic Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.algorithmic_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type = {}

-- Size: Auction Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.size = 1

-- Parse: Auction Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.labels = {
  ["O"] = "Auction Type: Opening Auction (O)",
  ["C"] = "Auction Type: Closing Auction (C)",
  ["H"] = "Auction Type: Halt Auction (H)",
  ["V"] = "Auction Type: Volatility Auction (V)",
  ["P"] = "Auction Type: Periodic Auction (P)",
  ["U"] = "Auction Type: Cboe Closing Cross (U)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark Reference Price Indicator: MMT Level 3.5

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator = {}

-- Size: Benchmark Reference Price Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.size = 1

-- Parse: Benchmark Reference Price Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.parse = TvbRange.string

-- Display: Benchmark Reference Price Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.labels = {
  ["B"] = "Benchmark Reference Price Indicator: Benchmark Trade If Optionally Set By Reporting Party (B)",
  ["S"] = "Benchmark Reference Price Indicator: Reference Price Trade (S)",
  ["-"] = "Benchmark Reference Price Indicator: Not Specified (-)",
  ["C"] = "Benchmark Reference Price Indicator: Cont (C)",
  ["M"] = "Benchmark Reference Price Indicator: Benc Cont (M)",
  ["N"] = "Benchmark Reference Price Indicator: Port Cont (N)",
  ["O"] = "Benchmark Reference Price Indicator: Benc Port Cont (O)",
  ["P"] = "Benchmark Reference Price Indicator: Port (P)",
  ["Y"] = "Benchmark Reference Price Indicator: Benc Port (Y)",
  ["1"] = "Benchmark Reference Price Indicator: Clse (1)",
  ["2"] = "Benchmark Reference Price Indicator: Clse Port (2)",
  ["3"] = "Benchmark Reference Price Indicator: Clse Cont (3)",
  ["4"] = "Benchmark Reference Price Indicator: Clse Port Cont (4)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.labels[value] or "Benchmark Reference Price Indicator: Unknown("..value..")"
end

-- Dissect: Benchmark Reference Price Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.benchmark_reference_price_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares Long: Number of shares cancelled

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long = {}

-- Size: Cancelled Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.size = 4

-- Parse: Cancelled Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.parse = TvbRange.le_uint

-- Display: Cancelled Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.display = function(value)
  return "Cancelled Shares Long: "..value
end

-- Dissect: Cancelled Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.cancelled_shares_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Shares Short: Number of shares cancelled

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short = {}

-- Size: Cancelled Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.size = 2

-- Parse: Cancelled Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.parse = TvbRange.le_uint

-- Display: Cancelled Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.display = function(value)
  return "Cancelled Shares Short: "..value
end

-- Dissect: Cancelled Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.cancelled_shares_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cboe Trade Flags

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags = {}

-- Size: Cboe Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.size = 1

-- Parse: Cboe Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.parse = TvbRange.string

-- Display: Cboe Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.labels = {
  ["4"] = "Cboe Trade Flags: On Time In The Main Session (4)",
  ["5"] = "Cboe Trade Flags: Late (5)",
  ["6"] = "Cboe Trade Flags: Out Of The Main Session (6)",
  ["7"] = "Cboe Trade Flags: Late And Out Of The Main Session (7)",
  ["C"] = "Cboe Trade Flags: On Time In The Main Session 3 Rd Country Venue (C)",
  ["D"] = "Cboe Trade Flags: Late 3 Rd Country Venue (D)",
  ["E"] = "Cboe Trade Flags: Out Of The Main Session 3 Rd Country Venue (E)",
  ["F"] = "Cboe Trade Flags: Late And Out Of The Main Session 3 Rd Country Venue (F)",
  ["-"] = "Cboe Trade Flags: Uk The Trade Was Reported To Cboe On Time And In The Main Session (-)",
  ["1"] = "Cboe Trade Flags: Uk The Trade Was Reported To Cboe Late (1)",
  ["2"] = "Cboe Trade Flags: Uk The Trade Was Reported To Cboe Out Of The Main Session (2)",
  ["3"] = "Cboe Trade Flags: Uk The Trade Was Reported To Cboe Late And Out Of The Main Session (3)",
  ["G"] = "Cboe Trade Flags: Uk The Trade Was An Execution Against Retail Only Liquidity (G)",
  ["K"] = "Cboe Trade Flags: Eu The Trade Was An Execution Against Retail Only Liquidity (K)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.labels[value] or "Cboe Trade Flags: Unknown("..value..")"
end

-- Dissect: Cboe Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.cboe_trade_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts Short: Incremental number of contracts executed

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short = {}

-- Size: Contracts Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.size = 2

-- Parse: Contracts Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.parse = TvbRange.le_uint

-- Display: Contracts Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.display = function(value)
  return "Contracts Short: "..value
end

-- Dissect: Contracts Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.contracts_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Trade: MMT Level 3.3

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade = {}

-- Size: Crossing Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.size = 1

-- Parse: Crossing Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.parse = TvbRange.string

-- Display: Crossing Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.labels = {
  ["X"] = "Crossing Trade: Crossing Trade (X)",
  ["-"] = "Crossing Trade: Not Specified (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.labels[value] or "Crossing Trade: Unknown("..value..")"
end

-- Dissect: Crossing Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.crossing_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Traded currency.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency = {}

-- Size: Currency
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.size = 3

-- Display: Currency
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deferral Or Enrichment Type: MMT Level 4.2

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type = {}

-- Size: Deferral Or Enrichment Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.size = 1

-- Parse: Deferral Or Enrichment Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.parse = TvbRange.string

-- Display: Deferral Or Enrichment Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.labels = {
  ["1"] = "Deferral Or Enrichment Type: Limited Details Trade (1)",
  ["2"] = "Deferral Or Enrichment Type: Daily Aggregated Trade (2)",
  ["3"] = "Deferral Or Enrichment Type: Volume Omission Trade (3)",
  ["4"] = "Deferral Or Enrichment Type: Four Weeks Aggregation Trade (4)",
  ["5"] = "Deferral Or Enrichment Type: Indefinite Aggregation Trade (5)",
  ["6"] = "Deferral Or Enrichment Type: Volume Omission Trade Eligible For Subsequent Enrichment In Aggregated Form (6)",
  ["7"] = "Deferral Or Enrichment Type: Full Details Of Earlier Limited Details Trade (7)",
  ["8"] = "Deferral Or Enrichment Type: Full Details Of Earlier Daily Aggregated Trade (8)",
  ["9"] = "Deferral Or Enrichment Type: Full Details Of Earlier Volume Omission Trade (9)",
  ["V"] = "Deferral Or Enrichment Type: Full Details Of Four Weeks Aggregation Trade (V)",
  ["W"] = "Deferral Or Enrichment Type: Full Details Of Earlier Volume Omission Trade Eligible For Subsequent Enrichment In Aggregated Form (W)",
  ["-"] = "Deferral Or Enrichment Type: Not Applicable (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.labels[value] or "Deferral Or Enrichment Type: Unknown("..value..")"
end

-- Dissect: Deferral Or Enrichment Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.deferral_or_enrichment_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Duplicative Indicator: MMT Level 5

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator = {}

-- Size: Duplicative Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.size = 1

-- Parse: Duplicative Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.parse = TvbRange.string

-- Display: Duplicative Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.labels = {
  ["1"] = "Duplicative Indicator: Duplicative Trade Report (1)",
  ["-"] = "Duplicative Indicator: Unique Trade Report (-)",
  ["2"] = "Duplicative Indicator: Igrp (2)",
  ["3"] = "Duplicative Indicator: Dupl Igrp (3)",
  ["4"] = "Duplicative Indicator: Xbdt (4)",
  ["5"] = "Duplicative Indicator: Dupl Xbdt (5)",
  ["6"] = "Duplicative Indicator: Dupl Xbdt Igrp (6)",
  ["7"] = "Duplicative Indicator: Xbdt Igrp (7)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.labels[value] or "Duplicative Indicator: Unknown("..value..")"
end

-- Dissect: Duplicative Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.duplicative_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ex Cum Dividend: MMT Level 3.6

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend = {}

-- Size: Ex Cum Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.size = 1

-- Parse: Ex Cum Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.parse = TvbRange.string

-- Display: Ex Cum Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.labels = {
  ["E"] = "Ex Cum Dividend: Ex Cum Special Dividend If Optionally Set By Reporting Party (E)",
  ["-"] = "Ex Cum Dividend: Not Specified (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.labels[value] or "Ex Cum Dividend: Unknown("..value..")"
end

-- Dissect: Ex Cum Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.ex_cum_dividend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares: Number of shares executed

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares = {}

-- Size: Executed Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.size = 4

-- Parse: Executed Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.parse = TvbRange.le_uint

-- Display: Executed Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id = {}

-- Size: Execution Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.size = 8

-- Parse: Execution Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Venue: The venue on which the trade executed, when applicable

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue = {}

-- Size: Execution Venue
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.size = 4

-- Display: Execution Venue
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.display = function(value)
  return "Execution Venue: "..value
end

-- Dissect: Execution Venue
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.execution_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Includes Primary: Indicates whether the Cboe EBBO used to collar this update includes the Primary
-- Market quotes

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary = {}

-- Size: Includes Primary
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.size = 1

-- Parse: Includes Primary
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.parse = TvbRange.string

-- Display: Includes Primary
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.labels = {
  ["P"] = "Includes Primary: Includes Primary (P)",
  ["N"] = "Includes Primary: Excludes Primary (N)",
  ["-"] = "Includes Primary: Not Specified (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.labels[value] or "Includes Primary: Unknown("..value..")"
end

-- Dissect: Includes Primary
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.includes_primary, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Price: Price of the index

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price = {}

-- Size: Index Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.size = 8

-- Parse: Index Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.parse = TvbRange.le_uint64

-- Display: Index Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.display = function(value)
  return "Index Price: "..value
end

-- Translate: Index Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Index Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.size
  local range = buffer(offset, length)
  local raw = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.parse(range)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.translate(raw)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Status

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status = {}

-- Size: Index Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.size = 1

-- Parse: Index Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.parse = TvbRange.string

-- Display: Index Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.labels = {
  ["N"] = "Index Status: Normal (N)",
  ["I"] = "Index Status: Indicative (I)",
  ["C"] = "Index Status: Closing (C)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.labels[value] or "Index Status: Unknown("..value..")"
end

-- Dissect: Index Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Ticker: Index ticker code

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker = {}

-- Size: Index Ticker
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.size = 10

-- Display: Index Ticker
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.display = function(value)
  return "Index Ticker: "..value
end

-- Dissect: Index Ticker
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_ticker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Timestamp: Nanoseconds since midnight

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp = {}

-- Size: Index Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.size = 8

-- Parse: Index Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.parse = TvbRange.le_uint64

-- Display: Index Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format == 0 then
    return "Index Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Index Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." Europe/London"
      end

      local format = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Index Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Index Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Index Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Price at which the auction would match if executed at the time of the message

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price = {}

-- Size: Indicative Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.size = 8

-- Parse: Indicative Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.parse = TvbRange.le_uint64

-- Display: Indicative Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.parse(range)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.translate(raw)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Shares: Number of shares at the Indicative Price

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares = {}

-- Size: Indicative Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.size = 4

-- Parse: Indicative Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.parse = TvbRange.le_uint

-- Display: Indicative Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.display = function(value)
  return "Indicative Shares: "..value
end

-- Dissect: Indicative Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.indicative_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length = {}

-- Size: Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.size = 2

-- Parse: Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Mechanism: MMT Level level 1

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism = {}

-- Size: Market Mechanism
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.size = 1

-- Parse: Market Mechanism
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.parse = TvbRange.string

-- Display: Market Mechanism
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.labels = {
  ["1"] = "Market Mechanism: Central Limit Order Book (1)",
  ["2"] = "Market Mechanism: Quote Driven Market (2)",
  ["3"] = "Market Mechanism: Dark Order Book (3)",
  ["4"] = "Market Mechanism: Off Book (4)",
  ["5"] = "Market Mechanism: Periodic Auction (5)",
  ["6"] = "Market Mechanism: Request For Quotes (6)",
  ["7"] = "Market Mechanism: Any Other Including Hybrid (7)",
  ["8"] = "Market Mechanism: Hybrid System Revised Esma Definition (8)",
  ["9"] = "Market Mechanism: Any Other Excluding Hybrid Revised Esma Definition (9)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.labels[value] or "Market Mechanism: Unknown("..value..")"
end

-- Dissect: Market Mechanism
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.market_mechanism, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count = {}

-- Size: Message Count
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.size = 1

-- Parse: Message Count
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length = {}

-- Size: Message Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.size = 1

-- Parse: Message Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type = {}

-- Size: Message Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.size = 1

-- Parse: Message Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.display = function(value)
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
  if value == 0x32 then
    return "Message Type: Trade Extended Message (0x32)"
  end
  if value == 0x35 then
    return "Message Type: Trade Unknown Symbol Message (0x35)"
  end
  if value == 0x2C then
    return "Message Type: Trade Break Message (0x2C)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session (0x2D)"
  end
  if value == 0xBC then
    return "Message Type: Transaction Begin Message (0xBC)"
  end
  if value == 0xBD then
    return "Message Type: Transaction End Message (0xBD)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0x34 then
    return "Message Type: Statistics Message (0x34)"
  end
  if value == 0xAC then
    return "Message Type: Auction Update Message (0xAC)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end
  if value == 0xD8 then
    return "Message Type: Index Quote Message (0xD8)"
  end
  if value == 0xD9 then
    return "Message Type: Index Quote Edsp Message (0xD9)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modification Indicator: MMT Level 3.4

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator = {}

-- Size: Modification Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.size = 1

-- Parse: Modification Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.parse = TvbRange.string

-- Display: Modification Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.labels = {
  ["A"] = "Modification Indicator: Indicates A Modification Of A Previously Reported Trade (A)",
  ["C"] = "Modification Indicator: Indicates A Cancellation Of A Previously Reported Trade (C)",
  ["-"] = "Modification Indicator: Not Specified (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.labels[value] or "Modification Indicator: Unknown("..value..")"
end

-- Dissect: Modification Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.modification_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Negotiated Trade: MMT Levels 3.2

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade = {}

-- Size: Negotiated Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.size = 1

-- Parse: Negotiated Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.parse = TvbRange.string

-- Display: Negotiated Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.labels = {
  ["1"] = "Negotiated Trade: Negotiated Trade In Liquid Financial Instruments (1)",
  ["2"] = "Negotiated Trade: Negotiated Trade In Illiquid Financial Instruments (2)",
  ["3"] = "Negotiated Trade: Negotiated Trade Subject To Conditions Other Than The Current Market Price (3)",
  ["N"] = "Negotiated Trade: Negotiated Trade Where None Of The Above Apply (N)",
  ["4"] = "Negotiated Trade: Pre Trade Transparency Waiver For Illiquid Instrument On An Si (4)",
  ["5"] = "Negotiated Trade: Pre Trade Transparency Waiver For Above Standard Market Size On An Si (5)",
  ["6"] = "Negotiated Trade: Pre Trade Transparency Waivers For Illiquid Instrument On An Si And Above Standard Market Size On An Si (6)",
  ["-"] = "Negotiated Trade: Not Specified (-)",
  ["7"] = "Negotiated Trade: Ntls Negotiated Trade Larger Than Lis Brought Onto A Venue (7)",
  ["8"] = "Negotiated Trade: Netw Negotiated Trade With Pre Trade Transparency Waiver (8)",
  ["9"] = "Negotiated Trade: Nliq Negotiated Trade In Liquid Finan Ntls Negotiated Trade Larger Than Lis Cial Instruments Brought Onto A Venue (9)",
  ["a"] = "Negotiated Trade: Oilq Negotiated Trade In Illiquid Finan Ntls Negotiated Trade Larger Than Lis Cial Instruments Brought Onto A Venue (a)",
  ["b"] = "Negotiated Trade: Pric Negotiated Trade Subject To Con Ntls Negotiated Trade Larger Than Lis Ditions Other Than The Current Market Brought Onto A Venue Price (b)",
  ["c"] = "Negotiated Trade: Netw Negotiated Trade With Pre Ntls Negotiated Trade Larger Than Lis Trade Transparency Waiver Brought Onto A Venue (c)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.labels[value] or "Negotiated Trade: Unknown("..value..")"
end

-- Dissect: Negotiated Trade
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.negotiated_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Book Automated Indicator: MMT Level 3.7

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator = {}

-- Size: Off Book Automated Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.size = 1

-- Parse: Off Book Automated Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.parse = TvbRange.string

-- Display: Off Book Automated Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.labels = {
  ["Q"] = "Off Book Automated Indicator: Automated (Q)",
  ["M"] = "Off Book Automated Indicator: Manual (M)",
  ["-"] = "Off Book Automated Indicator: Not Specified (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.labels[value] or "Off Book Automated Indicator: Unknown("..value..")"
end

-- Dissect: Off Book Automated Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.off_book_automated_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id = {}

-- Size: Order Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size = 8

-- Parse: Order Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Outside Tolerance: Indicates whether the price on this update is outside the Cboe EBBO collar

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance = {}

-- Size: Outside Tolerance
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.size = 1

-- Parse: Outside Tolerance
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.parse = TvbRange.string

-- Display: Outside Tolerance
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.labels = {
  ["O"] = "Outside Tolerance: Outside Tolerance (O)",
  ["I"] = "Outside Tolerance: Inside Tolerance (I)",
  ["-"] = "Outside Tolerance: Not Specified (-)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.labels[value] or "Outside Tolerance: Unknown("..value..")"
end

-- Dissect: Outside Tolerance
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.outside_tolerance, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Attributes this quote to a particular participant

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id = {}

-- Size: Participant Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id.size = 4

-- Display: Participant Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Determination

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination = {}

-- Size: Price Determination
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.size = 1

-- Parse: Price Determination
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.parse = TvbRange.string

-- Display: Price Determination
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.labels = {
  ["0"] = "Price Determination: Normal (0)",
  ["1"] = "Price Determination: Manual (1)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.labels[value] or "Price Determination: Unknown("..value..")"
end

-- Dissect: Price Determination
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_determination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Formation Discovery Process: MMT Level 3.8

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process = {}

-- Size: Price Formation Discovery Process
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.size = 1

-- Parse: Price Formation Discovery Process
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.parse = TvbRange.string

-- Display: Price Formation Discovery Process
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.labels = {
  ["P"] = "Price Formation Discovery Process: Standard Trade For The Specified Market Mechanism Or Trading Mode (P)",
  ["T"] = "Price Formation Discovery Process: Non Price Forming Trade (T)",
  ["J"] = "Price Formation Discovery Process: Trade Not Contributing To Price Discovery Process (J)",
  ["N"] = "Price Formation Discovery Process: Price Is Currently Not Available But Pending (N)",
  ["Z"] = "Price Formation Discovery Process: Noap Price Is Not Applicable (Z)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.labels[value] or "Price Formation Discovery Process: Unknown("..value..")"
end

-- Dissect: Price Formation Discovery Process
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_formation_discovery_process, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The limit order price

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long = {}

-- Size: Price Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size = 8

-- Parse: Price Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.parse = TvbRange.le_uint64

-- Display: Price Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size
  local range = buffer(offset, length)
  local raw = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.parse(range)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.translate(raw)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short = {}

-- Size: Price Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.size = 2

-- Parse: Price Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.parse = TvbRange.le_uint

-- Display: Price Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.parse(range)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.translate(raw)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publication Mode Deferral Reason: MMT Level 4.1

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason = {}

-- Size: Publication Mode Deferral Reason
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.size = 1

-- Parse: Publication Mode Deferral Reason
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.parse = TvbRange.string

-- Display: Publication Mode Deferral Reason
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.labels = {
  ["1"] = "Publication Mode Deferral Reason: Trade Report Reported Late Without Permitted Deferral (1)",
  ["2"] = "Publication Mode Deferral Reason: Deferral Trade For Large In Scale (2)",
  ["3"] = "Publication Mode Deferral Reason: Deferral Trade For Illiquid Instrument (3)",
  ["4"] = "Publication Mode Deferral Reason: Deferral Trade For Size Specific (4)",
  ["5"] = "Publication Mode Deferral Reason: Deferral Trade For Illiquid Instrument And Size Specific (5)",
  ["6"] = "Publication Mode Deferral Reason: Deferral Trade For Illiquid Instrument And Large In Scale (6)",
  ["-"] = "Publication Mode Deferral Reason: Not Specified (-)",
  ["G"] = "Publication Mode Deferral Reason: Deff (G)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.labels[value] or "Publication Mode Deferral Reason: Unknown("..value..")"
end

-- Dissect: Publication Mode Deferral Reason
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.publication_mode_deferral_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of shares added to the complex book (may be less than the number entered).

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity = {}

-- Size: Quantity
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.size = 4

-- Parse: Quantity
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Number of shares being added to the complex book (may be less than the number
-- entered).

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short = {}

-- Size: Quantity Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.size = 2

-- Parse: Quantity Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Reference price used in tie-breaker situations

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price = {}

-- Size: Reference Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.size = 8

-- Parse: Reference Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.parse = TvbRange.le_uint64

-- Display: Reference Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.parse(range)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.translate(raw)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Shares: Number of shares remaining after the execution

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares = {}

-- Size: Remaining Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.size = 4

-- Parse: Remaining Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.parse = TvbRange.le_uint

-- Display: Remaining Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.display = function(value)
  return "Remaining Shares: "..value
end

-- Dissect: Remaining Shares
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.remaining_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3 = {}

-- Size: Reserved 3
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.size = 3

-- Parse: Reserved 3
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.parse(range):tohex(false, " ")
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence = {}

-- Size: Sequence
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.size = 4

-- Parse: Sequence
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Extended: Number of shares executed

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended = {}

-- Size: Shares Extended
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.size = 8

-- Parse: Shares Extended
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.parse = TvbRange.le_uint64

-- Display: Shares Extended
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.display = function(value)
  return "Shares Extended: "..value
end

-- Dissect: Shares Extended
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.shares_extended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Long: Number of shares associated with this order after this modify

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long = {}

-- Size: Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.size = 4

-- Parse: Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.parse = TvbRange.le_uint

-- Display: Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.display = function(value)
  return "Shares Long: "..value
end

-- Dissect: Shares Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.shares_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Short: Number of shares associated with this order after this modify

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short = {}

-- Size: Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.size = 2

-- Parse: Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.parse = TvbRange.le_uint

-- Display: Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.display = function(value)
  return "Shares Short: "..value
end

-- Dissect: Shares Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.shares_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: Order Side

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator = {}

-- Size: Side Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.size = 1

-- Parse: Side Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Special Dividend: MMT Level 3.6

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend = {}

-- Size: Special Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.size = 1

-- Parse: Special Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.parse = TvbRange.string

-- Display: Special Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.display = function(value)
  return "Special Dividend: "..value
end

-- Dissect: Special Dividend
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.special_dividend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Statistic Type

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type = {}

-- Size: Statistic Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.size = 1

-- Parse: Statistic Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.parse = TvbRange.string

-- Display: Statistic Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.labels = {
  ["C"] = "Statistic Type: Closing Price (C)",
  ["H"] = "Statistic Type: High Price (H)",
  ["L"] = "Statistic Type: Low Price (L)",
  ["O"] = "Statistic Type: Opening Price (O)",
  ["P"] = "Statistic Type: Previous Closing Price (P)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.labels[value] or "Statistic Type: Unknown("..value..")"
end

-- Dissect: Statistic Type
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.statistic_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Extended: Symbol in ISIN

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended = {}

-- Size: Symbol Extended
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended.size = 12

-- Display: Symbol Extended
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended.display = function(value)
  return "Symbol Extended: "..value
end

-- Dissect: Symbol Extended
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.symbol_extended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Long: Symbol

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long = {}

-- Size: Symbol Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size = 8

-- Display: Symbol Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.display = function(value)
  return "Symbol Long: "..value
end

-- Dissect: Symbol Long
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Short: Symbol

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short = {}

-- Size: Symbol Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.size = 6

-- Display: Symbol Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.display = function(value)
  return "Symbol Short: "..value
end

-- Dissect: Symbol Short
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds from midnight Eastern Time

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time = {}

-- Size: Time
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.size = 4

-- Parse: Time
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.parse = TvbRange.le_uint

-- Store: Time
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.current = nil

-- Generated: Time
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.generated = function(value, range, packet, parent)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.display(value)
  local time = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset = {}

-- Size: Time Offset
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size = 4

-- Parse: Time Offset
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Cboe generated identifier of this trade. This identifier is guaranteed to be unique for
-- at least 7 calendar days.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id = {}

-- Size: Trade Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.size = 8

-- Parse: Trade Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Timestamp: Date/Time on which the trade occurred, encoded as the number of nanoseconds
-- since the January 1st 1970 UTC (also known as the Unix epoch).

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp = {}

-- Size: Trade Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.size = 8

-- Parse: Trade Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.parse = TvbRange.le_uint64

-- Dissect: Trade Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_timestamp
  if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format == 3 then field = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Types: MMT Levels 3.5, 3.11, and 3.12

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types = {}

-- Size: Trade Types
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.size = 1

-- Parse: Trade Types
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.parse = TvbRange.string

-- Display: Trade Types
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.display = function(value)
  return "Trade Types: "..value
end

-- Dissect: Trade Types
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_types, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Mode: MMT Level level 2

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode = {}

-- Size: Trading Mode
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.size = 1

-- Parse: Trading Mode
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.parse = TvbRange.string

-- Display: Trading Mode
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.labels = {
  ["1"] = "Trading Mode: Undefined Auction (1)",
  ["2"] = "Trading Mode: Continuous Trading (2)",
  ["3"] = "Trading Mode: At Market Close Trading (3)",
  ["4"] = "Trading Mode: Out Of Main Session (4)",
  ["5"] = "Trading Mode: Trade Reporting On Exchange (5)",
  ["6"] = "Trading Mode: Trade Reporting Off Exchange (6)",
  ["7"] = "Trading Mode: Trade Reporting Systematic Internaliser (7)",
  ["O"] = "Trading Mode: Scheduled Opening Auction (O)",
  ["K"] = "Trading Mode: Scheduled Closing Auction (K)",
  ["I"] = "Trading Mode: Scheduled Intraday Auction (I)",
  ["U"] = "Trading Mode: Unscheduled Auction (U)",
  ["P"] = "Trading Mode: On Demand Auction (P)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.labels[value] or "Trading Mode: Unknown("..value..")"
end

-- Dissect: Trading Mode
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trading_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status = {}

-- Size: Trading Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.size = 1

-- Parse: Trading Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.labels = {
  ["T"] = "Trading Status: Trading (T)",
  ["R"] = "Trading Status: Off Book Reporting (R)",
  ["C"] = "Trading Status: Closed (C)",
  ["S"] = "Trading Status: Suspension (S)",
  ["N"] = "Trading Status: No Reference Price (N)",
  ["V"] = "Trading Status: Volatility Interruption (V)",
  ["O"] = "Trading Status: Opening Auction (O)",
  ["E"] = "Trading Status: Closing Auction (E)",
  ["H"] = "Trading Status: Halted (H)",
  ["M"] = "Trading Status: Market Order Imbalance Extension (M)",
  ["P"] = "Trading Status: Price Monitoring Extension (P)",
  ["U"] = "Trading Status: Cboe Closing Cross (U)",
  ["I"] = "Trading Status: Volatility Auction (I)",
  ["Y"] = "Trading Status: Halt Auction (Y)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Category: MMT Level 3.1 and 3.13

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category = {}

-- Size: Transaction Category
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.size = 1

-- Parse: Transaction Category
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.parse = TvbRange.string

-- Display: Transaction Category
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.labels = {
  ["D"] = "Transaction Category: Dark Trade (D)",
  ["R"] = "Transaction Category: Trade That Has Received Price Improvement (R)",
  ["Z"] = "Transaction Category: Packaged Trade (Z)",
  ["Y"] = "Transaction Category: Exchange For Physicals Trade (Y)",
  ["-"] = "Transaction Category: None Of The Above Apply (-)",
  ["H"] = "Transaction Category: Exchange For Physicals Trade Give (H)",
  ["G"] = "Transaction Category: None Of The Above Apply Give (G)",
}

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.display = function(value)
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.labels[value] or "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.transaction_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit = {}

-- Size: Unit
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.size = 1

-- Parse: Unit
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp = {}

-- Translate: Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.translate(time_offset, stored_time)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.timestamp, range, value, display)

  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.generated(stored_time, range, packet, parent)

  display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp_format ~= 0 then
    local stored_time = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.current

    if stored_time ~= nil then
      return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe CboeEurope MulticastTradeReporting Pitch 6.68
-----------------------------------------------------------------------

-- ***********************************************************************
-- Index Quote Edsp Message: Index Quote EDSP Messages are sent at end of day

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message = {}

-- Size: Index Quote Edsp Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.size

-- Display: Index Quote Edsp Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Quote Edsp Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Timestamp: Binary
  index, index_timestamp = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.dissect(buffer, index, packet, parent)

  -- Index Ticker: Alphanumeric
  index, index_ticker = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.dissect(buffer, index, packet, parent)

  -- Index Price: Binary Long Price
  index, index_price = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Quote Edsp Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_quote_edsp_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Index Quote Message: Index Quote Messages are sent every second

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message = {}

-- Size: Index Quote Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.size

-- Display: Index Quote Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Quote Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Timestamp: Binary
  index, index_timestamp = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_timestamp.dissect(buffer, index, packet, parent)

  -- Index Ticker: Alphanumeric
  index, index_ticker = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_ticker.dissect(buffer, index, packet, parent)

  -- Index Price: Binary Long Price
  index, index_price = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_price.dissect(buffer, index, packet, parent)

  -- Index Status: Alphanumeric
  index, index_status = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Quote Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.index_quote_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction in a Cboe auction eligible security

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.size

-- Display: Auction Summary Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  -- Shares Long: Binary
  index, shares_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update Message: Auction Update messages are used to disseminate indicative price and size
-- information during auctions for Cboe auction eligible securities

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message = {}

-- Size: Auction Update Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.size

-- Display: Auction Update Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reference_price.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Long Price
  index, indicative_price = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_price.dissect(buffer, index, packet, parent)

  -- Indicative Shares: Binary
  index, indicative_shares = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.indicative_shares.dissect(buffer, index, packet, parent)

  -- Outside Tolerance: Alphanumeric
  index, outside_tolerance = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.outside_tolerance.dissect(buffer, index, packet, parent)

  -- Includes Primary: Alphanumeric
  index, includes_primary = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.includes_primary.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.auction_update_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Statistics Message: The Statistics Message is used to disseminate the statistics prices: opening,
-- closing, high, low

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message = {}

-- Size: Statistics Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.size

-- Display: Statistics Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  -- Statistic Type: Alphanumeric
  index, statistic_type = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistic_type.dissect(buffer, index, packet, parent)

  -- Price Determination: Alphanumeric
  index, price_determination = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_determination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.statistics_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a complex instrument.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message = {}

-- Size: Trading Status Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.size

-- Display: Trading Status Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Trading Status: Alpha
  index, trading_status = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reserved_3.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction End Message: The Transaction End message indicates that a transaction indicated by a
-- previous Transaction Begin message has completed

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message = {}

-- Size: Transaction End Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size

-- Display: Transaction End Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction End Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction End Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.transaction_end_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction Begin Message: The Transaction Begin message indicates any subsequent messages, up to
-- the accompanying Transaction End message, are all part of the same transaction block

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message = {}

-- Size: Transaction Begin Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size

-- Display: Transaction Begin Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction Begin Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction Begin Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.transaction_begin_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: The End of Session message is sent for each unit when the unit shuts down

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session = {}

-- Size: End Of Session
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size

-- Display: End Of Session
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.end_of_session, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: Trade Break. Laid out by the Trade Break message example (Appendix): 14
-- bytes, Time Offset then Execution Id

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message = {}

-- Size: Trade Break Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.size

-- Display: Trade Break Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Trade Flags

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags = {}

-- Size: Extended Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.size

-- Display: Extended Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alphanumeric
  index, transaction_category = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.dissect(buffer, index, packet, parent)

  -- Negotiated Trade: Alphanumeric
  index, negotiated_trade = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.negotiated_trade.dissect(buffer, index, packet, parent)

  -- Crossing Trade: Alphanumeric
  index, crossing_trade = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.crossing_trade.dissect(buffer, index, packet, parent)

  -- Modification Indicator: Alphanumeric
  index, modification_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modification_indicator.dissect(buffer, index, packet, parent)

  -- Benchmark Reference Price Indicator: Alphanumeric
  index, benchmark_reference_price_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.benchmark_reference_price_indicator.dissect(buffer, index, packet, parent)

  -- Special Dividend: Alphanumeric
  index, special_dividend = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.special_dividend.dissect(buffer, index, packet, parent)

  -- Off Book Automated Indicator: Alphanumeric
  index, off_book_automated_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Price Formation Discovery Process: Alphanumeric
  index, price_formation_discovery_process = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_formation_discovery_process.dissect(buffer, index, packet, parent)

  -- Algorithmic Indicator: Alphanumeric
  index, algorithmic_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Publication Mode Deferral Reason: Alphanumeric
  index, publication_mode_deferral_reason = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.publication_mode_deferral_reason.dissect(buffer, index, packet, parent)

  -- Deferral Or Enrichment Type: Alphanumeric
  index, deferral_or_enrichment_type = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.deferral_or_enrichment_type.dissect(buffer, index, packet, parent)

  -- Duplicative Indicator: Alphanumeric
  index, duplicative_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.duplicative_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.extended_trade_flags, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Unknown Symbol Message: This message provides details of trades reported to Cboe, but
-- traded on a symbol not currently known to Cboe

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message = {}

-- Size: Trade Unknown Symbol Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.size

-- Display: Trade Unknown Symbol Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Unknown Symbol Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Shares Extended: Binary
  index, shares_extended = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.dissect(buffer, index, packet, parent)

  -- Symbol Extended: Alphanumeric
  index, symbol_extended = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_extended.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Timestamp: Binary
  index, trade_timestamp = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alphanumeric
  index, execution_venue = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.dissect(buffer, index, packet, parent)

  -- Cboe Trade Flags: Alphanumeric
  index, cboe_trade_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.dissect(buffer, index, packet, parent)

  -- Extended Trade Flags: Struct of 14 fields
  index, extended_trade_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Unknown Symbol Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_unknown_symbol_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Extended Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message = {}

-- Size: Trade Extended Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.size

-- Display: Trade Extended Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Extended Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Shares Extended: Binary
  index, shares_extended = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_extended.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Timestamp: Binary
  index, trade_timestamp = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_timestamp.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alphanumeric
  index, execution_venue = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_venue.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.currency.dissect(buffer, index, packet, parent)

  -- Cboe Trade Flags: Alphanumeric
  index, cboe_trade_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cboe_trade_flags.dissect(buffer, index, packet, parent)

  -- Extended Trade Flags: Struct of 14 fields
  index, extended_trade_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.extended_trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Extended Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_extended_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags = {}

-- Size: Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.size

-- Display: Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alphanumeric
  index, transaction_category = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_category.dissect(buffer, index, packet, parent)

  -- Trade Types: Alphanumeric
  index, trade_types = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_types.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade: Alphanumeric
  index, algorithmic_trade = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_flags, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message = {}

-- Size: Trade Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.size

-- Display: Trade Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.dissect(buffer, index, packet, parent)

  -- Contracts Short: Binary
  index, contracts_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.contracts_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Alphanumeric
  index, symbol_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 5 fields
  index, trade_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message = {}

-- Size: Trade Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.size

-- Display: Trade Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.dissect(buffer, index, packet, parent)

  -- Shares Long: Binary
  index, shares_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 5 fields
  index, trade_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: The Delete Order message is sent whenever an open order is completely
-- cancelled. The Order Id refers to the Order Id of the original Add Order message.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message = {}

-- Size: Delete Order Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size

-- Display: Delete Order Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.size

-- Display: Modify Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Shares Short: Binary
  index, shares_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size

-- Display: Modify Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Shares Long: Binary
  index, shares_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.shares_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.size

-- Display: Reduce Size Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Shares Short: Binary
  index, cancelled_shares_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.size

-- Display: Reduce Size Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Shares Long: Binary
  index, cancelled_shares_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.cancelled_shares_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Flags

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags = {}

-- Size: Execution Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.size

-- Display: Execution Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_mode.dissect(buffer, index, packet, parent)

  -- Ex Cum Dividend: Alphanumeric
  index, ex_cum_dividend = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.ex_cum_dividend.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade: Alphanumeric
  index, algorithmic_trade = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.algorithmic_trade.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.execution_flags, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed At Price Size Message: Order Executed at Price/Size messages are sent when a
-- visible order on the Cboe book is executed in whole or in part at a different price than the
-- limit price on the original Add Order message or the limit order price in the latest Modify Order
-- message referencing the Order Id.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message = {}

-- Size: Order Executed At Price Size Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.size

-- Display: Order Executed At Price Size Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed At Price Size Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Executed Shares: Binary
  index, executed_shares = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.dissect(buffer, index, packet, parent)

  -- Remaining Shares: Binary
  index, remaining_shares = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.remaining_shares.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  -- Execution Flags: Struct of 4 fields
  index, execution_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed At Price Size Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.order_executed_at_price_size_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed messages are sent when a visible order on the Cboe book is
-- executed in whole or in part

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message = {}

-- Size: Order Executed Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.size

-- Display: Order Executed Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Executed Shares: Binary
  index, executed_shares = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.executed_shares.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_id.dissect(buffer, index, packet, parent)

  -- Execution Flags: Struct of 4 fields
  index, execution_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Flags

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags = {}

-- Size: Add Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.size = 1

-- Parse: Add Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.parse = TvbRange.le_uint

-- Display: Add Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Si Quote flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Si Quote"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Add Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.bits = function(range, value, packet, parent)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unused_1, range, value)

  -- Si Quote: 1 Bit
  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.si_quote, range, value)

  -- Unused 6: 6 Bit
  tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unused_6, range, value)
end

-- Dissect: Add Flags
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.size
  local range = buffer(offset, size)
  local value = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.parse(range)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_flags, range, display)

  if show.structs then
    cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Expanded Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book. Expanded version accommodates larger symbol sizes possible through the ISRA plan.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message = {}

-- Size: Add Order Expanded Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id.size

-- Display: Add Order Expanded Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Expanded Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  -- Add Flags: Struct of 3 fields
  index, add_flags = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_flags.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Expanded Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_order_expanded_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book.

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.size

-- Display: Add Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Alphanumeric
  index, symbol_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.size

-- Display: Add Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.symbol_long.dissect(buffer, index, packet, parent)

  -- Price Long: Binary Long Price
  index, price_long = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.price_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_offset.size

-- Display: Unit Clear Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message = {}

-- Size: Time Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.size

-- Display: Time Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.current = time

  if not packet.visited then
    cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.current.time.last = time
  end

  return index
end

-- Dissect: Time Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.time_message, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.payload = {}

-- Dissect: Payload
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x40 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Expanded Message
  if message_type == 0x2f then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.add_order_expanded_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed At Price Size Message
  if message_type == 0x24 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.order_executed_at_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x41 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Extended Message
  if message_type == 0x32 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_extended_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Unknown Symbol Message
  if message_type == 0x35 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_unknown_symbol_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session
  if message_type == 0x2D then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.end_of_session.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction Begin Message
  if message_type == 0xBC then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_begin_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction End Message
  if message_type == 0xBD then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.transaction_end_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Statistics Message
  if message_type == 0x34 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.statistics_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Update Message
  if message_type == 0xAC then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Quote Message
  if message_type == 0xD8 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Quote Edsp Message
  if message_type == 0xD9 then
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.index_quote_edsp_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header = {}

-- Size: Message Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.size

-- Display: Message Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 26 values
  index, message_type = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_header, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message = {}

-- Read runtime size of: Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message_sequence_number, UInt64.new(cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 26 branches
  index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.message, buffer(offset, 0))
    local current = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.heartbeat = {}

-- Display: Heartbeat
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.messages = {}

-- Dispatch: Messages
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.messages.dispatch = {
  [0] = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header = {}

-- Size: Packet Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.size =
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.size + 
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.size

-- Display: Packet Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.fields.packet_header, buffer(offset, 0))
    local index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet = {}

-- Verify required size of Udp packet
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.size
end

-- Dissect Packet
cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.current = data.time.frames[packet.number]
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cboeeurope_multicasttradereporting_pitch_v6_68.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.init()
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.time.current = nil
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.current = nil
  cboe_cboeeurope_multicasttradereporting_pitch_v6_68.conversation.flows = {}
end

-- Dissector for Cboe CboeEurope MulticastTradeReporting Pitch 6.68
function omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68, buffer(), omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.description, "("..buffer:len().." Bytes)")
  return cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CboeEurope MulticastTradeReporting Pitch 6.68 (Udp)
local function omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cboeeurope_multicasttradereporting_pitch_v6_68.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68
  omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CboeEurope MulticastTradeReporting Pitch 6.68
omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68:register_heuristic("udp", omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68_udp_heuristic)

-- Register Cboe CboeEurope MulticastTradeReporting Pitch 6.68 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_cboeeurope_multicasttradereporting_pitch_v6_68)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 6.68
--   Since: 6.34
--   Date: Wednesday, July 8, 2026
--   Specification: BATS_Europe_MC_PITCH_Specification.pdf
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
