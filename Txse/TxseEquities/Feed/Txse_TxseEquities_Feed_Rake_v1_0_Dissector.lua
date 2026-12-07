-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Txse TxseEquities Feed Rake 1.0 Protocol
local omi_txse_txseequities_feed_rake_v1_0 = Proto("Omi.Txse.TxseEquities.Feed.Rake.v1.0", "Txse TxseEquities Feed Rake 1.0")

-- Protocol table
local txse_txseequities_feed_rake_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Txse TxseEquities Feed Rake 1.0 Fields
omi_txse_txseequities_feed_rake_v1_0.fields.auction_price = ProtoField.new("Auction Price", "txse.txseequities.feed.rake.v1.0.auctionprice", ftypes.DOUBLE, nil, nil, nil, "Auction clearing price.")
omi_txse_txseequities_feed_rake_v1_0.fields.auction_start_utc = ProtoField.new("Auction Start", "txse.txseequities.feed.rake.v1.0.auctionstart.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Scheduled cross time for this auction, expressed as nanoseconds since the Unix epoch (UTC). For Opening and Closing auctions, reflects the Exchange's published session schedule. For Halt and IPO auctions, reflects the cross time announced for this specific event.")
omi_txse_txseequities_feed_rake_v1_0.fields.auction_start = ProtoField.new("Auction Start", "txse.txseequities.feed.rake.v1.0.auctionstart", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Scheduled cross time for this auction, expressed as nanoseconds since the Unix epoch (UTC). For Opening and Closing auctions, reflects the Exchange's published session schedule. For Halt and IPO auctions, reflects the cross time announced for this specific event.")
omi_txse_txseequities_feed_rake_v1_0.fields.auction_type = ProtoField.new("Auction Type", "txse.txseequities.feed.rake.v1.0.auctiontype", ftypes.INT8, nil, nil, nil, "Enum AuctionType. Type of auction event.")
omi_txse_txseequities_feed_rake_v1_0.fields.buy_shares_at_lower = ProtoField.new("Buy Shares At Lower", "txse.txseequities.feed.rake.v1.0.buysharesatlower", ftypes.INT32, nil, nil, nil, "Total shares of Auction-Only buy interest eligible to execute if the auction cleared at the lower Participation Band boundary.")
omi_txse_txseequities_feed_rake_v1_0.fields.buy_shares_at_upper = ProtoField.new("Buy Shares At Upper", "txse.txseequities.feed.rake.v1.0.buysharesatupper", ftypes.INT32, nil, nil, nil, "Total shares of Auction-Only buy interest eligible to execute if the auction cleared at the upper Participation Band boundary.")
omi_txse_txseequities_feed_rake_v1_0.fields.define_symbol_bit_fields = ProtoField.new("Define Symbol Bit Fields", "txse.txseequities.feed.rake.v1.0.definesymbolbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in messages that reference defineSymbolBitFields.")
omi_txse_txseequities_feed_rake_v1_0.fields.excess_auction_side = ProtoField.new("Excess Auction Side", "txse.txseequities.feed.rake.v1.0.excessauctionside", ftypes.INT8, nil, nil, nil, "Enum ExcessAuctionSide. Side with surplus Auction-Only volume.")
omi_txse_txseequities_feed_rake_v1_0.fields.exec_id = ProtoField.new("Exec Id", "txse.txseequities.feed.rake.v1.0.execid", ftypes.INT64, nil, nil, nil, "Execution identifier")
omi_txse_txseequities_feed_rake_v1_0.fields.exec_price = ProtoField.new("Exec Price", "txse.txseequities.feed.rake.v1.0.execprice", ftypes.DOUBLE, nil, nil, nil, "Execution price")
omi_txse_txseequities_feed_rake_v1_0.fields.execution_bit_fields = ProtoField.new("Execution Bit Fields", "txse.txseequities.feed.rake.v1.0.executionbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in messages that reference executionBitFields.")
omi_txse_txseequities_feed_rake_v1_0.fields.extension_cycle_count = ProtoField.new("Extension Cycle Count", "txse.txseequities.feed.rake.v1.0.extensioncyclecount", ftypes.INT8, nil, nil, nil, "Extension cycle number. 0 on the first Band Window cycle. Incremented by 1 on each extension triggered by a projected clearing price outside the Participation Band. Always 0 for OPENING and CLOSING auctions, which do not support Band Window extensions.")
omi_txse_txseequities_feed_rake_v1_0.fields.has_symbol_status_operational_halt_reason = ProtoField.new("Has Symbol Status Operational Halt Reason", "txse.txseequities.feed.rake.v1.0.hassymbolstatusoperationalhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when symbolStatusOperationalHaltReason is present.")
omi_txse_txseequities_feed_rake_v1_0.fields.has_symbol_status_regulatory_halt_reason = ProtoField.new("Has Symbol Status Regulatory Halt Reason", "txse.txseequities.feed.rake.v1.0.hassymbolstatusregulatoryhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when symbolStatusRegulatoryHaltReason is present.")
omi_txse_txseequities_feed_rake_v1_0.fields.has_trading_session_status_operational_halt_reason = ProtoField.new("Has Trading Session Status Operational Halt Reason", "txse.txseequities.feed.rake.v1.0.hastradingsessionstatusoperationalhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when tradingSessionStatusOperationalHaltReason is present.")
omi_txse_txseequities_feed_rake_v1_0.fields.has_trading_session_status_regulatory_halt_reason = ProtoField.new("Has Trading Session Status Regulatory Halt Reason", "txse.txseequities.feed.rake.v1.0.hastradingsessionstatusregulatoryhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when tradingSessionStatusRegulatoryHaltReason is present.")
omi_txse_txseequities_feed_rake_v1_0.fields.is_buy = ProtoField.new("Is Buy", "txse.txseequities.feed.rake.v1.0.isbuy", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "True if resting displayed order is a bid/buy, false if resting displayed order is an offer/sell.")
omi_txse_txseequities_feed_rake_v1_0.fields.is_included_in_auction_print = ProtoField.new("Is Included In Auction Print", "txse.txseequities.feed.rake.v1.0.isincludedinauctionprint", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "True when this execution belongs to an auction cross. The execId matches the AuctionPrint for the same cross.")
omi_txse_txseequities_feed_rake_v1_0.fields.is_test = ProtoField.new("Is Test", "txse.txseequities.feed.rake.v1.0.istest", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Test symbol flag.")
omi_txse_txseequities_feed_rake_v1_0.fields.listing_market = ProtoField.new("Listing Market", "txse.txseequities.feed.rake.v1.0.listingmarket", ftypes.INT8, nil, nil, nil, "Market participant identifier of the listing exchange. Set to TXSE when TXSE is the listing market for this symbol; NOT_AVAILABLE (0x00) otherwise.")
omi_txse_txseequities_feed_rake_v1_0.fields.lot_size = ProtoField.new("Lot Size", "txse.txseequities.feed.rake.v1.0.lotsize", ftypes.INT32, nil, nil, nil, "The number of shares constituting one round lot.")
omi_txse_txseequities_feed_rake_v1_0.fields.lower_participation_band = ProtoField.new("Lower Participation Band", "txse.txseequities.feed.rake.v1.0.lowerparticipationband", ftypes.DOUBLE, nil, nil, nil, "Price of the lower boundary of the Participation Band. Auction-Only sell orders entered during the Band Window and priced below this value have their price adjusted to this price.")
omi_txse_txseequities_feed_rake_v1_0.fields.market_hours_state = ProtoField.new("Market Hours State", "txse.txseequities.feed.rake.v1.0.markethoursstate", ftypes.INT8, nil, nil, nil, "Enum MarketHoursState. Current phase of the market trading day.")
omi_txse_txseequities_feed_rake_v1_0.fields.matched_shares = ProtoField.new("Matched Shares", "txse.txseequities.feed.rake.v1.0.matchedshares", ftypes.INT32, nil, nil, nil, "Projected matched volume among Auction-Only orders.")
omi_txse_txseequities_feed_rake_v1_0.fields.matching_engine_id = ProtoField.new("Matching Engine Id", "txse.txseequities.feed.rake.v1.0.matchingengineid", ftypes.INT8, nil, nil, nil, "The matching engine to which this symbol is assigned for the trading session.")
omi_txse_txseequities_feed_rake_v1_0.fields.message_count = ProtoField.new("Message Count", "txse.txseequities.feed.rake.v1.0.messagecount", ftypes.INT16, nil, nil, nil, "The number of messages in the payload.")
omi_txse_txseequities_feed_rake_v1_0.fields.message_length = ProtoField.new("Message Length", "txse.txseequities.feed.rake.v1.0.messagelength", ftypes.INT16, nil, nil, nil, "Length of the message, exclusive of the length field itself. Note: inclusive of the streamId byte.")
omi_txse_txseequities_feed_rake_v1_0.fields.message_type = ProtoField.new("Message Type", "txse.txseequities.feed.rake.v1.0.messagetype", ftypes.INT8, nil, nil, nil, "Higher-level protocol message type code identifying the payload that follows. Interpretation is protocol-specific.")
omi_txse_txseequities_feed_rake_v1_0.fields.new_order_id = ProtoField.new("New Order Id", "txse.txseequities.feed.rake.v1.0.neworderid", ftypes.INT64, nil, nil, nil, "New order identifier by which activity for this order will be tracked.")
omi_txse_txseequities_feed_rake_v1_0.fields.old_order_id = ProtoField.new("Old Order Id", "txse.txseequities.feed.rake.v1.0.oldorderid", ftypes.INT64, nil, nil, nil, "Old order identifier which will no longer be used for this trading day.")
omi_txse_txseequities_feed_rake_v1_0.fields.order_bit_fields = ProtoField.new("Order Bit Fields", "txse.txseequities.feed.rake.v1.0.orderbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in messages that reference orderBitFields.")
omi_txse_txseequities_feed_rake_v1_0.fields.order_id = ProtoField.new("Order Id", "txse.txseequities.feed.rake.v1.0.orderid", ftypes.INT64, nil, nil, nil, "Order identifier")
omi_txse_txseequities_feed_rake_v1_0.fields.packet_type = ProtoField.new("Packet Type", "txse.txseequities.feed.rake.v1.0.packettype", ftypes.INT8, nil, nil, nil, "Enum RakeUdpPacketType. Identifies the Rake Udp packet variant. Informational only.")
omi_txse_txseequities_feed_rake_v1_0.fields.price = ProtoField.new("Price", "txse.txseequities.feed.rake.v1.0.price", ftypes.DOUBLE)
omi_txse_txseequities_feed_rake_v1_0.fields.qty = ProtoField.new("Qty", "txse.txseequities.feed.rake.v1.0.qty", ftypes.INT32, nil, nil, nil, "Quantity")
omi_txse_txseequities_feed_rake_v1_0.fields.reserved_6 = ProtoField.new("Reserved 6", "txse.txseequities.feed.rake.v1.0.reserved6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved for future use.")
omi_txse_txseequities_feed_rake_v1_0.fields.reserved_7 = ProtoField.new("Reserved 7", "txse.txseequities.feed.rake.v1.0.reserved7", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved for future use.")
omi_txse_txseequities_feed_rake_v1_0.fields.reserved_8 = ProtoField.new("Reserved 8", "txse.txseequities.feed.rake.v1.0.reserved8", ftypes.INT64, nil, nil, nil, "Reserved for future use. Set to 0 by the Exchange; receivers must ignore.")
omi_txse_txseequities_feed_rake_v1_0.fields.sell_shares_at_lower = ProtoField.new("Sell Shares At Lower", "txse.txseequities.feed.rake.v1.0.sellsharesatlower", ftypes.INT32, nil, nil, nil, "Total shares of Auction-Only sell interest eligible to execute if the auction cleared at the lower Participation Band boundary.")
omi_txse_txseequities_feed_rake_v1_0.fields.sell_shares_at_upper = ProtoField.new("Sell Shares At Upper", "txse.txseequities.feed.rake.v1.0.sellsharesatupper", ftypes.INT32, nil, nil, nil, "Total shares of Auction-Only sell interest eligible to execute if the auction cleared at the upper Participation Band boundary.")
omi_txse_txseequities_feed_rake_v1_0.fields.sequence = ProtoField.new("Sequence", "txse.txseequities.feed.rake.v1.0.sequence", ftypes.INT64, nil, nil, nil, "The message sequence number of the first message in the payload. Members should increment their message sequence based on the number of messages in the payload.")
omi_txse_txseequities_feed_rake_v1_0.fields.session = ProtoField.new("Session", "txse.txseequities.feed.rake.v1.0.session", ftypes.INT64, nil, nil, nil, "The currently active trading session. Changes daily and matches the trading session fields on other protocols.")
omi_txse_txseequities_feed_rake_v1_0.fields.session_trading_state = ProtoField.new("Session Trading State", "txse.txseequities.feed.rake.v1.0.sessiontradingstate", ftypes.INT8, nil, nil, nil, "Enum SessionTradingState. Market-wide trading state indicating the default state for all symbols (individual symbols may have additional restrictions).")
omi_txse_txseequities_feed_rake_v1_0.fields.short_sale_restriction_state = ProtoField.new("Short Sale Restriction State", "txse.txseequities.feed.rake.v1.0.shortsalerestrictionstate", ftypes.INT8, nil, nil, nil, "Enum ShortSaleRestrictionState. Short sale restriction state under SEC Rule 201.")
omi_txse_txseequities_feed_rake_v1_0.fields.stream_id = ProtoField.new("Stream Id", "txse.txseequities.feed.rake.v1.0.streamid", ftypes.INT8, nil, nil, nil, "The internal Exchange StreamID that created this message.")
omi_txse_txseequities_feed_rake_v1_0.fields.suffix = ProtoField.new("Suffix", "txse.txseequities.feed.rake.v1.0.suffix", ftypes.STRING, nil, nil, nil, "Security identifier suffix represented in CMS format.")
omi_txse_txseequities_feed_rake_v1_0.fields.symbol = ProtoField.new("Symbol", "txse.txseequities.feed.rake.v1.0.symbol", ftypes.STRING, nil, nil, nil, "Security identifier root represented in CMS format.")
omi_txse_txseequities_feed_rake_v1_0.fields.symbol_id = ProtoField.new("Symbol Id", "txse.txseequities.feed.rake.v1.0.symbolid", ftypes.INT16, nil, nil, nil, "Symbol identifier")
omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_operational_halt_reason = ProtoField.new("Symbol Status Operational Halt Reason", "txse.txseequities.feed.rake.v1.0.symbolstatusoperationalhaltreason", ftypes.INT8, nil, nil, nil, "Enum SymbolStatusOperationalHaltReason. Operational and technical reasons for trading halts initiated by the Exchange.")
omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_presence_bits = ProtoField.new("Symbol Status Presence Bits", "txse.txseequities.feed.rake.v1.0.symbolstatuspresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_regulatory_halt_reason = ProtoField.new("Symbol Status Regulatory Halt Reason", "txse.txseequities.feed.rake.v1.0.symbolstatusregulatoryhaltreason", ftypes.INT8, nil, nil, nil, "Enum SymbolStatusRegulatoryHaltReason. Regulatory reasons for trading halts and pauses.")
omi_txse_txseequities_feed_rake_v1_0.fields.symbol_trading_state = ProtoField.new("Symbol Trading State", "txse.txseequities.feed.rake.v1.0.symboltradingstate", ftypes.INT8, nil, nil, nil, "Enum SymbolTradingState. Symbol-specific trading state indicating current availability.")
omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_operational_halt_reason = ProtoField.new("Trading Session Status Operational Halt Reason", "txse.txseequities.feed.rake.v1.0.tradingsessionstatusoperationalhaltreason", ftypes.INT8, nil, nil, nil, "Enum TradingSessionStatusOperationalHaltReason. Operational and technical reasons for trading halts initiated by the Exchange.")
omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_presence_bits = ProtoField.new("Trading Session Status Presence Bits", "txse.txseequities.feed.rake.v1.0.tradingsessionstatuspresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_regulatory_halt_reason = ProtoField.new("Trading Session Status Regulatory Halt Reason", "txse.txseequities.feed.rake.v1.0.tradingsessionstatusregulatoryhaltreason", ftypes.INT8, nil, nil, nil, "Enum TradingSessionStatusRegulatoryHaltReason. Regulatory reasons for trading halts and pauses.")
omi_txse_txseequities_feed_rake_v1_0.fields.transact_time_utc = ProtoField.new("Transact Time", "txse.txseequities.feed.rake.v1.0.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction time")
omi_txse_txseequities_feed_rake_v1_0.fields.transact_time = ProtoField.new("Transact Time", "txse.txseequities.feed.rake.v1.0.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction time")
omi_txse_txseequities_feed_rake_v1_0.fields.upper_participation_band = ProtoField.new("Upper Participation Band", "txse.txseequities.feed.rake.v1.0.upperparticipationband", ftypes.DOUBLE, nil, nil, nil, "Price of the upper boundary of the Participation Band. Auction-Only buy orders entered during the Band Window and priced above this value have their price adjusted to this price.")

-- Txse TxseEquities Feed Rake 1.0 Framing
omi_txse_txseequities_feed_rake_v1_0.fields.packet = ProtoField.new("Packet", "txse.txseequities.feed.rake.v1.0.packet", ftypes.STRING, nil, nil, nil, "Rake Udp Packet: UdpHeader followed by MessageCount UdpSequencedMessage(s)")
omi_txse_txseequities_feed_rake_v1_0.fields.udp_header = ProtoField.new("Udp Header", "txse.txseequities.feed.rake.v1.0.udpheader", ftypes.STRING, nil, nil, nil, "Rake Udp packet header")
omi_txse_txseequities_feed_rake_v1_0.fields.udp_sequenced_message = ProtoField.new("Udp Sequenced Message", "txse.txseequities.feed.rake.v1.0.udpsequencedmessage", ftypes.STRING, nil, nil, nil, "Each individual message has a length, a stream id, a message type, and an application payload.")

-- Txse TxseEquities Feed 1.0 Application Messages
omi_txse_txseequities_feed_rake_v1_0.fields.add_order_message = ProtoField.new("Add Order Message", "txse.txseequities.feed.rake.v1.0.addordermessage", ftypes.STRING, nil, nil, nil, "Details for a newly added order for display to the TXSE book.")
omi_txse_txseequities_feed_rake_v1_0.fields.auction_band_window_message = ProtoField.new("Auction Band Window Message", "txse.txseequities.feed.rake.v1.0.auctionbandwindowmessage", ftypes.STRING, nil, nil, nil, "Published every 5 seconds during the Band Window to report Auction-Only volume positioned at each Participation Band boundary. The Participation Band is a volatility-based price range; its derivation methodology is described in the Participation Bands specification. Auction-Only orders entered during the Band Window that are priced outside the band have their price adjusted to the nearest boundary. The Continuous Book is excluded. Volume counting at boundaries: a limit order is counted at each boundary price at which it would be eligible to execute; a market order is counted at both boundaries. Example: a limit buy at $10.05 counts at the lower boundary if lower = $10.05, but not at the upper boundary if upper = $10.10.")
omi_txse_txseequities_feed_rake_v1_0.fields.auction_preamble_message = ProtoField.new("Auction Preamble Message", "txse.txseequities.feed.rake.v1.0.auctionpreamblemessage", ftypes.STRING, nil, nil, nil, "Published every 5 seconds during the Accumulation Period to indicate projected auction size. Reports the matched volume and excess side that would result if the auction crossed at that moment, considering only Auction-Only orders; the Continuous Book is excluded. Emitted for OPENING and CLOSING auction types only. Not emitted for HALT or IPO auctions, which proceed directly to the Band Window phase at onset (see AuctionBandWindow).")
omi_txse_txseequities_feed_rake_v1_0.fields.auction_print_message = ProtoField.new("Auction Print Message", "txse.txseequities.feed.rake.v1.0.auctionprintmessage", ftypes.STRING, nil, nil, nil, "Summary of an auction cross. Emitted before any per-order auction execution messages for the same cross. Universal lifecycle terminator — emitted for every auction. Encoding: (a) matchedShares > 0 with a valid auctionPrice indicates a normal cross; (b) matchedShares = 0 with a valid auctionPrice indicates a zero-share completion (e.g., halt-into-close default or demand failure); (c) matchedShares = 0 with auctionPrice = CANCELED_SENTINEL indicates a canceled auction. Where the feed publishes per-order auction executions, those executions share this message's execId.")
omi_txse_txseequities_feed_rake_v1_0.fields.break_trade_message = ProtoField.new("Break Trade Message", "txse.txseequities.feed.rake.v1.0.breaktrademessage", ftypes.STRING, nil, nil, nil, "Break a previous trade or execution by execution identifier.")
omi_txse_txseequities_feed_rake_v1_0.fields.define_symbol_message = ProtoField.new("Define Symbol Message", "txse.txseequities.feed.rake.v1.0.definesymbolmessage", ftypes.STRING, nil, nil, nil, "Symbol definition containing instrument details and trading parameters for a security. A DefineSymbol will be followed by a SymbolStatus message establishing the initial trading state for the symbol. Clients must treat a symbol as operationally HALTED while awaiting the accompanying SymbolStatus.")
omi_txse_txseequities_feed_rake_v1_0.fields.delete_order_message = ProtoField.new("Delete Order Message", "txse.txseequities.feed.rake.v1.0.deleteordermessage", ftypes.STRING, nil, nil, nil, "Details for an order deleted in its entirety from the TXSE book.")
omi_txse_txseequities_feed_rake_v1_0.fields.execute_order_message = ProtoField.new("Execute Order Message", "txse.txseequities.feed.rake.v1.0.executeordermessage", ftypes.STRING, nil, nil, nil, "Indicates that an order displayed on the TXSE book has executed in part or in full at its previously displayed price.")
omi_txse_txseequities_feed_rake_v1_0.fields.execute_order_with_price_message = ProtoField.new("Execute Order With Price Message", "txse.txseequities.feed.rake.v1.0.executeorderwithpricemessage", ftypes.STRING, nil, nil, nil, "Indicates that an order displayed on the TXSE book has executed in part or in full at this specified price.")
omi_txse_txseequities_feed_rake_v1_0.fields.modify_size_down_message = ProtoField.new("Modify Size Down Message", "txse.txseequities.feed.rake.v1.0.modifysizedownmessage", ftypes.STRING, nil, nil, nil, "Modify an order by reducing its size without losing priority on the TXSE book.")
omi_txse_txseequities_feed_rake_v1_0.fields.replace_order_message = ProtoField.new("Replace Order Message", "txse.txseequities.feed.rake.v1.0.replaceordermessage", ftypes.STRING, nil, nil, nil, "Replace an order, possibly changing price level and size (which can increase), losing priority on the TXSE book.")
omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_message = ProtoField.new("Symbol Status Message", "txse.txseequities.feed.rake.v1.0.symbolstatusmessage", ftypes.STRING, nil, nil, nil, "Symbol-specific trading status representing the current state and restrictions for an individual security. A SymbolStatus is sent for every symbol, including those that open in the TRADING state. Clients must treat a symbol as operationally HALTED while awaiting the first SymbolStatus. Subsequent SymbolStatus messages are sent whenever the trading state or short-sale restriction changes.")
omi_txse_txseequities_feed_rake_v1_0.fields.trade_message = ProtoField.new("Trade Message", "txse.txseequities.feed.rake.v1.0.trademessage", ftypes.STRING, nil, nil, nil, "Execution of non-displayed liquidity.")
omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_message = ProtoField.new("Trading Session Status Message", "txse.txseequities.feed.rake.v1.0.tradingsessionstatusmessage", ftypes.STRING, nil, nil, nil, "Market-wide status representing the overall state of the trading session.")

-- Txse TxseEquities Feed Rake 1.0 Generated Fields
omi_txse_txseequities_feed_rake_v1_0.fields.udp_sequenced_message_index = ProtoField.new("Udp Sequenced Message Index", "txse.txseequities.feed.rake.v1.0.udpsequencedmessageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_txse_txseequities_feed_rake_v1_0.experts.undecoded = ProtoExpert.new("txse.txseequities.feed.rake.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_txse_txseequities_feed_rake_v1_0.experts.trailing_bytes = ProtoExpert.new("txse.txseequities.feed.rake.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Txse TxseEquities Feed Rake 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
txse_txseequities_feed_rake_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Txse TxseEquities Feed Rake 1.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Txse TxseEquities Feed Rake 1.0 Show Options
omi_txse_txseequities_feed_rake_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_txse_txseequities_feed_rake_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_txse_txseequities_feed_rake_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_txse_txseequities_feed_rake_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_txse_txseequities_feed_rake_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_txse_txseequities_feed_rake_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_txse_txseequities_feed_rake_v1_0.prefs.show_application_messages then
    show.application_messages = omi_txse_txseequities_feed_rake_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_txse_txseequities_feed_rake_v1_0.prefs.show_headers then
    show.headers = omi_txse_txseequities_feed_rake_v1_0.prefs.show_headers
  end
  if show.structs ~= omi_txse_txseequities_feed_rake_v1_0.prefs.show_structs then
    show.structs = omi_txse_txseequities_feed_rake_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_txse_txseequities_feed_rake_v1_0.prefs.show_indexes then
    show.indexes = omi_txse_txseequities_feed_rake_v1_0.prefs.show_indexes
  end
  if txse_txseequities_feed_rake_v1_0.timestamp_format ~= omi_txse_txseequities_feed_rake_v1_0.prefs.timestamp_format then
    txse_txseequities_feed_rake_v1_0.timestamp_format = omi_txse_txseequities_feed_rake_v1_0.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Txse TxseEquities Feed Rake 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Price: Auction clearing price.

txse_txseequities_feed_rake_v1_0.auction_price = {}

-- Size: Auction Price
txse_txseequities_feed_rake_v1_0.auction_price.size = 8

-- Parse: Auction Price
txse_txseequities_feed_rake_v1_0.auction_price.parse = TvbRange.le_int64

-- Display: Auction Price
txse_txseequities_feed_rake_v1_0.auction_price.display = function(value)
  return "Auction Price: "..value
end

-- Translate: Auction Price
txse_txseequities_feed_rake_v1_0.auction_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Auction Price
txse_txseequities_feed_rake_v1_0.auction_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.auction_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_feed_rake_v1_0.auction_price.parse(range)
  local value = txse_txseequities_feed_rake_v1_0.auction_price.translate(raw)
  local display = txse_txseequities_feed_rake_v1_0.auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.auction_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Start: Scheduled cross time for this auction, expressed as nanoseconds since the Unix
-- epoch (UTC). For Opening and Closing auctions, reflects the Exchange's published session
-- schedule. For Halt and IPO auctions, reflects the cross time announced for this specific event.

txse_txseequities_feed_rake_v1_0.auction_start = {}

-- Size: Auction Start
txse_txseequities_feed_rake_v1_0.auction_start.size = 8

-- Parse: Auction Start
txse_txseequities_feed_rake_v1_0.auction_start.parse = TvbRange.le_int64

-- Dissect: Auction Start
txse_txseequities_feed_rake_v1_0.auction_start.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.auction_start.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.auction_start.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_txse_txseequities_feed_rake_v1_0.fields.auction_start
  if txse_txseequities_feed_rake_v1_0.timestamp_format == 3 then field = omi_txse_txseequities_feed_rake_v1_0.fields.auction_start_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Enum AuctionType. Type of auction event.

txse_txseequities_feed_rake_v1_0.auction_type = {}

-- Size: Auction Type
txse_txseequities_feed_rake_v1_0.auction_type.size = 1

-- Parse: Auction Type
txse_txseequities_feed_rake_v1_0.auction_type.parse = TvbRange.int

-- Display: Auction Type
txse_txseequities_feed_rake_v1_0.auction_type.labels = {
  [1] = "Auction Type: Opening (1)",
  [2] = "Auction Type: Closing (2)",
  [3] = "Auction Type: Halt (3)",
  [4] = "Auction Type: Ipo (4)",
}

txse_txseequities_feed_rake_v1_0.auction_type.display = function(value)
  return txse_txseequities_feed_rake_v1_0.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
txse_txseequities_feed_rake_v1_0.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.auction_type.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.auction_type.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Shares At Lower: Total shares of Auction-Only buy interest eligible to execute if the auction
-- cleared at the lower Participation Band boundary.

txse_txseequities_feed_rake_v1_0.buy_shares_at_lower = {}

-- Size: Buy Shares At Lower
txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.size = 4

-- Parse: Buy Shares At Lower
txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.parse = TvbRange.le_int

-- Display: Buy Shares At Lower
txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.display = function(value)
  return "Buy Shares At Lower: "..value
end

-- Dissect: Buy Shares At Lower
txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.buy_shares_at_lower, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Shares At Upper: Total shares of Auction-Only buy interest eligible to execute if the auction
-- cleared at the upper Participation Band boundary.

txse_txseequities_feed_rake_v1_0.buy_shares_at_upper = {}

-- Size: Buy Shares At Upper
txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.size = 4

-- Parse: Buy Shares At Upper
txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.parse = TvbRange.le_int

-- Display: Buy Shares At Upper
txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.display = function(value)
  return "Buy Shares At Upper: "..value
end

-- Dissect: Buy Shares At Upper
txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.buy_shares_at_upper, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Excess Auction Side: Enum ExcessAuctionSide. Side with surplus Auction-Only volume.

txse_txseequities_feed_rake_v1_0.excess_auction_side = {}

-- Size: Excess Auction Side
txse_txseequities_feed_rake_v1_0.excess_auction_side.size = 1

-- Parse: Excess Auction Side
txse_txseequities_feed_rake_v1_0.excess_auction_side.parse = TvbRange.int

-- Display: Excess Auction Side
txse_txseequities_feed_rake_v1_0.excess_auction_side.labels = {
  [0] = "Excess Auction Side: Equal (0)",
  [1] = "Excess Auction Side: Buy (1)",
  [2] = "Excess Auction Side: Sell (2)",
}

txse_txseequities_feed_rake_v1_0.excess_auction_side.display = function(value)
  return txse_txseequities_feed_rake_v1_0.excess_auction_side.labels[value] or "Excess Auction Side: Unknown("..value..")"
end

-- Dissect: Excess Auction Side
txse_txseequities_feed_rake_v1_0.excess_auction_side.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.excess_auction_side.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.excess_auction_side.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.excess_auction_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.excess_auction_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Id: Execution identifier

txse_txseequities_feed_rake_v1_0.exec_id = {}

-- Size: Exec Id
txse_txseequities_feed_rake_v1_0.exec_id.size = 8

-- Parse: Exec Id
txse_txseequities_feed_rake_v1_0.exec_id.parse = TvbRange.le_int64

-- Display: Exec Id
txse_txseequities_feed_rake_v1_0.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
txse_txseequities_feed_rake_v1_0.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.exec_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.exec_id.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Price: Execution price

txse_txseequities_feed_rake_v1_0.exec_price = {}

-- Size: Exec Price
txse_txseequities_feed_rake_v1_0.exec_price.size = 8

-- Parse: Exec Price
txse_txseequities_feed_rake_v1_0.exec_price.parse = TvbRange.le_int64

-- Display: Exec Price
txse_txseequities_feed_rake_v1_0.exec_price.display = function(value)
  return "Exec Price: "..value
end

-- Translate: Exec Price
txse_txseequities_feed_rake_v1_0.exec_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Exec Price
txse_txseequities_feed_rake_v1_0.exec_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.exec_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_feed_rake_v1_0.exec_price.parse(range)
  local value = txse_txseequities_feed_rake_v1_0.exec_price.translate(raw)
  local display = txse_txseequities_feed_rake_v1_0.exec_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.exec_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Extension Cycle Count: Extension cycle number. 0 on the first Band Window cycle. Incremented by 1
-- on each extension triggered by a projected clearing price outside the Participation Band. Always
-- 0 for OPENING and CLOSING auctions, which do not support Band Window extensions.

txse_txseequities_feed_rake_v1_0.extension_cycle_count = {}

-- Size: Extension Cycle Count
txse_txseequities_feed_rake_v1_0.extension_cycle_count.size = 1

-- Parse: Extension Cycle Count
txse_txseequities_feed_rake_v1_0.extension_cycle_count.parse = TvbRange.int

-- Display: Extension Cycle Count
txse_txseequities_feed_rake_v1_0.extension_cycle_count.display = function(value)
  return "Extension Cycle Count: "..value
end

-- Dissect: Extension Cycle Count
txse_txseequities_feed_rake_v1_0.extension_cycle_count.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.extension_cycle_count.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.extension_cycle_count.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.extension_cycle_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.extension_cycle_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing Market: Market participant identifier of the listing exchange. Set to TXSE when TXSE is
-- the listing market for this symbol; NOT_AVAILABLE (0x00) otherwise.

txse_txseequities_feed_rake_v1_0.listing_market = {}

-- Size: Listing Market
txse_txseequities_feed_rake_v1_0.listing_market.size = 1

-- Parse: Listing Market
txse_txseequities_feed_rake_v1_0.listing_market.parse = TvbRange.int

-- Display: Listing Market
txse_txseequities_feed_rake_v1_0.listing_market.display = function(value)
  return "Listing Market: "..value
end

-- Dissect: Listing Market
txse_txseequities_feed_rake_v1_0.listing_market.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.listing_market.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.listing_market.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.listing_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.listing_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: The number of shares constituting one round lot.

txse_txseequities_feed_rake_v1_0.lot_size = {}

-- Size: Lot Size
txse_txseequities_feed_rake_v1_0.lot_size.size = 4

-- Parse: Lot Size
txse_txseequities_feed_rake_v1_0.lot_size.parse = TvbRange.le_int

-- Display: Lot Size
txse_txseequities_feed_rake_v1_0.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
txse_txseequities_feed_rake_v1_0.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.lot_size.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.lot_size.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Participation Band: Price of the lower boundary of the Participation Band. Auction-Only
-- sell orders entered during the Band Window and priced below this value have their price adjusted
-- to this price.

txse_txseequities_feed_rake_v1_0.lower_participation_band = {}

-- Size: Lower Participation Band
txse_txseequities_feed_rake_v1_0.lower_participation_band.size = 8

-- Parse: Lower Participation Band
txse_txseequities_feed_rake_v1_0.lower_participation_band.parse = TvbRange.le_int64

-- Display: Lower Participation Band
txse_txseequities_feed_rake_v1_0.lower_participation_band.display = function(value)
  return "Lower Participation Band: "..value
end

-- Translate: Lower Participation Band
txse_txseequities_feed_rake_v1_0.lower_participation_band.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Lower Participation Band
txse_txseequities_feed_rake_v1_0.lower_participation_band.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.lower_participation_band.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_feed_rake_v1_0.lower_participation_band.parse(range)
  local value = txse_txseequities_feed_rake_v1_0.lower_participation_band.translate(raw)
  local display = txse_txseequities_feed_rake_v1_0.lower_participation_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.lower_participation_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Hours State: Enum MarketHoursState. Current phase of the market trading day.

txse_txseequities_feed_rake_v1_0.market_hours_state = {}

-- Size: Market Hours State
txse_txseequities_feed_rake_v1_0.market_hours_state.size = 1

-- Parse: Market Hours State
txse_txseequities_feed_rake_v1_0.market_hours_state.parse = TvbRange.int

-- Display: Market Hours State
txse_txseequities_feed_rake_v1_0.market_hours_state.labels = {
  [0] = "Market Hours State: Closed Before Hours (0)",
  [1] = "Market Hours State: Early Session (1)",
  [2] = "Market Hours State: Regular Session (2)",
  [3] = "Market Hours State: After Hours Session (3)",
  [4] = "Market Hours State: Closed After Hours (4)",
}

txse_txseequities_feed_rake_v1_0.market_hours_state.display = function(value)
  return txse_txseequities_feed_rake_v1_0.market_hours_state.labels[value] or "Market Hours State: Unknown("..value..")"
end

-- Dissect: Market Hours State
txse_txseequities_feed_rake_v1_0.market_hours_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.market_hours_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.market_hours_state.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.market_hours_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.market_hours_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matched Shares: Projected matched volume among Auction-Only orders.

txse_txseequities_feed_rake_v1_0.matched_shares = {}

-- Size: Matched Shares
txse_txseequities_feed_rake_v1_0.matched_shares.size = 4

-- Parse: Matched Shares
txse_txseequities_feed_rake_v1_0.matched_shares.parse = TvbRange.le_int

-- Display: Matched Shares
txse_txseequities_feed_rake_v1_0.matched_shares.display = function(value)
  return "Matched Shares: "..value
end

-- Dissect: Matched Shares
txse_txseequities_feed_rake_v1_0.matched_shares.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.matched_shares.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.matched_shares.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.matched_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.matched_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matching Engine Id: The matching engine to which this symbol is assigned for the trading session.

txse_txseequities_feed_rake_v1_0.matching_engine_id = {}

-- Size: Matching Engine Id
txse_txseequities_feed_rake_v1_0.matching_engine_id.size = 1

-- Parse: Matching Engine Id
txse_txseequities_feed_rake_v1_0.matching_engine_id.parse = TvbRange.int

-- Display: Matching Engine Id
txse_txseequities_feed_rake_v1_0.matching_engine_id.display = function(value)
  return "Matching Engine Id: "..value
end

-- Dissect: Matching Engine Id
txse_txseequities_feed_rake_v1_0.matching_engine_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.matching_engine_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.matching_engine_id.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.matching_engine_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.matching_engine_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: The number of messages in the payload.

txse_txseequities_feed_rake_v1_0.message_count = {}

-- Size: Message Count
txse_txseequities_feed_rake_v1_0.message_count.size = 2

-- Parse: Message Count
txse_txseequities_feed_rake_v1_0.message_count.parse = TvbRange.le_int

-- Display: Message Count
txse_txseequities_feed_rake_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
txse_txseequities_feed_rake_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.message_count.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of the message, exclusive of the length field itself. Note: inclusive of
-- the streamId byte.

txse_txseequities_feed_rake_v1_0.message_length = {}

-- Size: Message Length
txse_txseequities_feed_rake_v1_0.message_length.size = 2

-- Parse: Message Length
txse_txseequities_feed_rake_v1_0.message_length.parse = TvbRange.le_int

-- Display: Message Length
txse_txseequities_feed_rake_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
txse_txseequities_feed_rake_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.message_length.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Higher-level protocol message type code identifying the payload that follows.
-- Interpretation is protocol-specific.

txse_txseequities_feed_rake_v1_0.message_type = {}

-- Size: Message Type
txse_txseequities_feed_rake_v1_0.message_type.size = 1

-- Parse: Message Type
txse_txseequities_feed_rake_v1_0.message_type.parse = TvbRange.int

-- Display: Message Type
txse_txseequities_feed_rake_v1_0.message_type.labels = {
  [105] = "Message Type: Trading Session Status Message (105)",
  [115] = "Message Type: Define Symbol Message (115)",
  [121] = "Message Type: Symbol Status Message (121)",
  [97] = "Message Type: Add Order Message (97)",
  [100] = "Message Type: Delete Order Message (100)",
  [101] = "Message Type: Execute Order Message (101)",
  [112] = "Message Type: Execute Order With Price Message (112)",
  [109] = "Message Type: Modify Size Down Message (109)",
  [114] = "Message Type: Replace Order Message (114)",
  [116] = "Message Type: Trade Message (116)",
  [98] = "Message Type: Break Trade Message (98)",
  [117] = "Message Type: Auction Preamble Message (117)",
  [118] = "Message Type: Auction Band Window Message (118)",
  [110] = "Message Type: Auction Print Message (110)",
}

txse_txseequities_feed_rake_v1_0.message_type.display = function(value)
  return txse_txseequities_feed_rake_v1_0.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
txse_txseequities_feed_rake_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.message_type.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Id: New order identifier by which activity for this order will be tracked.

txse_txseequities_feed_rake_v1_0.new_order_id = {}

-- Size: New Order Id
txse_txseequities_feed_rake_v1_0.new_order_id.size = 8

-- Parse: New Order Id
txse_txseequities_feed_rake_v1_0.new_order_id.parse = TvbRange.le_int64

-- Display: New Order Id
txse_txseequities_feed_rake_v1_0.new_order_id.display = function(value)
  return "New Order Id: "..value
end

-- Dissect: New Order Id
txse_txseequities_feed_rake_v1_0.new_order_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.new_order_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.new_order_id.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.new_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.new_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Old Order Id: Old order identifier which will no longer be used for this trading day.

txse_txseequities_feed_rake_v1_0.old_order_id = {}

-- Size: Old Order Id
txse_txseequities_feed_rake_v1_0.old_order_id.size = 8

-- Parse: Old Order Id
txse_txseequities_feed_rake_v1_0.old_order_id.parse = TvbRange.le_int64

-- Display: Old Order Id
txse_txseequities_feed_rake_v1_0.old_order_id.display = function(value)
  return "Old Order Id: "..value
end

-- Dissect: Old Order Id
txse_txseequities_feed_rake_v1_0.old_order_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.old_order_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.old_order_id.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.old_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.old_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Order identifier

txse_txseequities_feed_rake_v1_0.order_id = {}

-- Size: Order Id
txse_txseequities_feed_rake_v1_0.order_id.size = 8

-- Parse: Order Id
txse_txseequities_feed_rake_v1_0.order_id.parse = TvbRange.le_int64

-- Display: Order Id
txse_txseequities_feed_rake_v1_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
txse_txseequities_feed_rake_v1_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.order_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.order_id.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Enum RakeUdpPacketType. Identifies the Rake Udp packet variant. Informational only.

txse_txseequities_feed_rake_v1_0.packet_type = {}

-- Size: Packet Type
txse_txseequities_feed_rake_v1_0.packet_type.size = 1

-- Parse: Packet Type
txse_txseequities_feed_rake_v1_0.packet_type.parse = TvbRange.int

-- Display: Packet Type
txse_txseequities_feed_rake_v1_0.packet_type.labels = {
  [0] = "Packet Type: Sequenced Data (0)",
  [1] = "Packet Type: Heartbeat (1)",
  [2] = "Packet Type: Start Of Session (2)",
  [3] = "Packet Type: End Of Session (3)",
  [4] = "Packet Type: Gap Fill Request (4)",
  [5] = "Packet Type: Gap Fill Response (5)",
}

txse_txseequities_feed_rake_v1_0.packet_type.display = function(value)
  return txse_txseequities_feed_rake_v1_0.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
txse_txseequities_feed_rake_v1_0.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.packet_type.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.packet_type.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

txse_txseequities_feed_rake_v1_0.price = {}

-- Size: Price
txse_txseequities_feed_rake_v1_0.price.size = 8

-- Parse: Price
txse_txseequities_feed_rake_v1_0.price.parse = TvbRange.le_int64

-- Display: Price
txse_txseequities_feed_rake_v1_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
txse_txseequities_feed_rake_v1_0.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
txse_txseequities_feed_rake_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_feed_rake_v1_0.price.parse(range)
  local value = txse_txseequities_feed_rake_v1_0.price.translate(raw)
  local display = txse_txseequities_feed_rake_v1_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Qty: Quantity

txse_txseequities_feed_rake_v1_0.qty = {}

-- Size: Qty
txse_txseequities_feed_rake_v1_0.qty.size = 4

-- Parse: Qty
txse_txseequities_feed_rake_v1_0.qty.parse = TvbRange.le_int

-- Display: Qty
txse_txseequities_feed_rake_v1_0.qty.display = function(value)
  return "Qty: "..value
end

-- Dissect: Qty
txse_txseequities_feed_rake_v1_0.qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.qty.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use. Set to 0 by the Exchange; receivers must ignore.

txse_txseequities_feed_rake_v1_0.reserved_8 = {}

-- Size: Reserved 8
txse_txseequities_feed_rake_v1_0.reserved_8.size = 8

-- Parse: Reserved 8
txse_txseequities_feed_rake_v1_0.reserved_8.parse = TvbRange.le_int64

-- Display: Reserved 8
txse_txseequities_feed_rake_v1_0.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
txse_txseequities_feed_rake_v1_0.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.reserved_8.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.reserved_8.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.reserved_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Shares At Lower: Total shares of Auction-Only sell interest eligible to execute if the
-- auction cleared at the lower Participation Band boundary.

txse_txseequities_feed_rake_v1_0.sell_shares_at_lower = {}

-- Size: Sell Shares At Lower
txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.size = 4

-- Parse: Sell Shares At Lower
txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.parse = TvbRange.le_int

-- Display: Sell Shares At Lower
txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.display = function(value)
  return "Sell Shares At Lower: "..value
end

-- Dissect: Sell Shares At Lower
txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.sell_shares_at_lower, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Shares At Upper: Total shares of Auction-Only sell interest eligible to execute if the
-- auction cleared at the upper Participation Band boundary.

txse_txseequities_feed_rake_v1_0.sell_shares_at_upper = {}

-- Size: Sell Shares At Upper
txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.size = 4

-- Parse: Sell Shares At Upper
txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.parse = TvbRange.le_int

-- Display: Sell Shares At Upper
txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.display = function(value)
  return "Sell Shares At Upper: "..value
end

-- Dissect: Sell Shares At Upper
txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.sell_shares_at_upper, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: The message sequence number of the first message in the payload. Members should
-- increment their message sequence based on the number of messages in the payload.

txse_txseequities_feed_rake_v1_0.sequence = {}

-- Size: Sequence
txse_txseequities_feed_rake_v1_0.sequence.size = 8

-- Parse: Sequence
txse_txseequities_feed_rake_v1_0.sequence.parse = TvbRange.le_int64

-- Display: Sequence
txse_txseequities_feed_rake_v1_0.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
txse_txseequities_feed_rake_v1_0.sequence.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.sequence.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.sequence.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: The currently active trading session. Changes daily and matches the trading session
-- fields on other protocols.

txse_txseequities_feed_rake_v1_0.session = {}

-- Size: Session
txse_txseequities_feed_rake_v1_0.session.size = 8

-- Parse: Session
txse_txseequities_feed_rake_v1_0.session.parse = TvbRange.le_int64

-- Display: Session
txse_txseequities_feed_rake_v1_0.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
txse_txseequities_feed_rake_v1_0.session.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.session.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.session.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Trading State: Enum SessionTradingState. Market-wide trading state indicating the default
-- state for all symbols (individual symbols may have additional restrictions).

txse_txseequities_feed_rake_v1_0.session_trading_state = {}

-- Size: Session Trading State
txse_txseequities_feed_rake_v1_0.session_trading_state.size = 1

-- Parse: Session Trading State
txse_txseequities_feed_rake_v1_0.session_trading_state.parse = TvbRange.int

-- Display: Session Trading State
txse_txseequities_feed_rake_v1_0.session_trading_state.labels = {
  [0] = "Session Trading State: Closed (0)",
  [1] = "Session Trading State: Trading (1)",
  [2] = "Session Trading State: Halted (2)",
}

txse_txseequities_feed_rake_v1_0.session_trading_state.display = function(value)
  return txse_txseequities_feed_rake_v1_0.session_trading_state.labels[value] or "Session Trading State: Unknown("..value..")"
end

-- Dissect: Session Trading State
txse_txseequities_feed_rake_v1_0.session_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.session_trading_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.session_trading_state.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.session_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.session_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction State: Enum ShortSaleRestrictionState. Short sale restriction state under
-- SEC Rule 201.

txse_txseequities_feed_rake_v1_0.short_sale_restriction_state = {}

-- Size: Short Sale Restriction State
txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.size = 1

-- Parse: Short Sale Restriction State
txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.parse = TvbRange.int

-- Display: Short Sale Restriction State
txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.labels = {
  [0] = "Short Sale Restriction State: None (0)",
  [1] = "Short Sale Restriction State: Activated (1)",
  [2] = "Short Sale Restriction State: Continued (2)",
  [3] = "Short Sale Restriction State: Deactivated (3)",
  [4] = "Short Sale Restriction State: In Effect (4)",
}

txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.display = function(value)
  return txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.labels[value] or "Short Sale Restriction State: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction State
txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.short_sale_restriction_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Id: The internal Exchange StreamID that created this message.

txse_txseequities_feed_rake_v1_0.stream_id = {}

-- Size: Stream Id
txse_txseequities_feed_rake_v1_0.stream_id.size = 1

-- Parse: Stream Id
txse_txseequities_feed_rake_v1_0.stream_id.parse = TvbRange.int

-- Display: Stream Id
txse_txseequities_feed_rake_v1_0.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
txse_txseequities_feed_rake_v1_0.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.stream_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.stream_id.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.stream_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Suffix: Security identifier suffix represented in CMS format.

txse_txseequities_feed_rake_v1_0.suffix = {}

-- Size: Suffix
txse_txseequities_feed_rake_v1_0.suffix.size = 8

-- Display: Suffix
txse_txseequities_feed_rake_v1_0.suffix.display = function(value)
  return "Suffix: "..value
end

-- Dissect: Suffix
txse_txseequities_feed_rake_v1_0.suffix.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.suffix.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_feed_rake_v1_0.suffix.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.suffix, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security identifier root represented in CMS format.

txse_txseequities_feed_rake_v1_0.symbol = {}

-- Size: Symbol
txse_txseequities_feed_rake_v1_0.symbol.size = 8

-- Display: Symbol
txse_txseequities_feed_rake_v1_0.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
txse_txseequities_feed_rake_v1_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_feed_rake_v1_0.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Id: Symbol identifier

txse_txseequities_feed_rake_v1_0.symbol_id = {}

-- Size: Symbol Id
txse_txseequities_feed_rake_v1_0.symbol_id.size = 2

-- Parse: Symbol Id
txse_txseequities_feed_rake_v1_0.symbol_id.parse = TvbRange.le_int

-- Display: Symbol Id
txse_txseequities_feed_rake_v1_0.symbol_id.display = function(value)
  return "Symbol Id: "..value
end

-- Dissect: Symbol Id
txse_txseequities_feed_rake_v1_0.symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.symbol_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.symbol_id.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.symbol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Status Operational Halt Reason: Enum SymbolStatusOperationalHaltReason. Operational and
-- technical reasons for trading halts initiated by the Exchange.

txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason = {}

-- Size: Symbol Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.size = 1

-- Parse: Symbol Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.parse = TvbRange.int

-- Display: Symbol Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.labels = {
  [0] = "Symbol Status Operational Halt Reason: Administrative (0)",
}

txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.display = function(value)
  return txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.labels[value] or "Symbol Status Operational Halt Reason: Unknown("..value..")"
end

-- Dissect: Symbol Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_operational_halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Status Regulatory Halt Reason: Enum SymbolStatusRegulatoryHaltReason. Regulatory reasons
-- for trading halts and pauses.

txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason = {}

-- Size: Symbol Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.size = 1

-- Parse: Symbol Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.parse = TvbRange.int

-- Display: Symbol Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.labels = {
  [0] = "Symbol Status Regulatory Halt Reason: Reason Not Available (0)",
  [1] = "Symbol Status Regulatory Halt Reason: News Pending (1)",
  [2] = "Symbol Status Regulatory Halt Reason: News Dissemination (2)",
  [3] = "Symbol Status Regulatory Halt Reason: Info Requested (3)",
  [4] = "Symbol Status Regulatory Halt Reason: Order Imbalance (4)",
  [5] = "Symbol Status Regulatory Halt Reason: Extraordinary Market Activity (5)",
  [6] = "Symbol Status Regulatory Halt Reason: Luld Pause (6)",
  [7] = "Symbol Status Regulatory Halt Reason: Non Compliance (7)",
  [8] = "Symbol Status Regulatory Halt Reason: Filings Not Current (8)",
  [9] = "Symbol Status Regulatory Halt Reason: Sec Suspension (9)",
  [10] = "Symbol Status Regulatory Halt Reason: Regulatory Concern (10)",
  [11] = "Symbol Status Regulatory Halt Reason: Sub Penny Trading (11)",
  [12] = "Symbol Status Regulatory Halt Reason: Etf (12)",
  [13] = "Symbol Status Regulatory Halt Reason: Ipo Not Trading (13)",
  [14] = "Symbol Status Regulatory Halt Reason: Corporate Action (14)",
  [15] = "Symbol Status Regulatory Halt Reason: Circuit Breaker L 1 (15)",
  [16] = "Symbol Status Regulatory Halt Reason: Circuit Breaker L 2 (16)",
  [17] = "Symbol Status Regulatory Halt Reason: Circuit Breaker L 3 (17)",
  [18] = "Symbol Status Regulatory Halt Reason: Circuit Breaker Carryover (18)",
  [19] = "Symbol Status Regulatory Halt Reason: Merger Effective (19)",
  [20] = "Symbol Status Regulatory Halt Reason: New Security Offering (20)",
  [21] = "Symbol Status Regulatory Halt Reason: Indicative Value Not Available (21)",
  [22] = "Symbol Status Regulatory Halt Reason: Quotation Not Available (22)",
  [23] = "Symbol Status Regulatory Halt Reason: Single Stock Trading Pause (23)",
  [24] = "Symbol Status Regulatory Halt Reason: Operational (24)",
  [25] = "Symbol Status Regulatory Halt Reason: Luld Pause Straddle (25)",
  [26] = "Symbol Status Regulatory Halt Reason: News Resumption Times (26)",
  [27] = "Symbol Status Regulatory Halt Reason: Single Stock Trading Pause Quoting (27)",
  [28] = "Symbol Status Regulatory Halt Reason: Qualifications Issues Resolved (28)",
  [29] = "Symbol Status Regulatory Halt Reason: Filing Requirements Satisfied (29)",
  [30] = "Symbol Status Regulatory Halt Reason: Issuer News Not Forthcoming (30)",
  [31] = "Symbol Status Regulatory Halt Reason: Qualifications Halt Ended (31)",
  [32] = "Symbol Status Regulatory Halt Reason: Qualifications Halt Concluded (32)",
  [33] = "Symbol Status Regulatory Halt Reason: Regulatory Authority Halt Concluded (33)",
  [34] = "Symbol Status Regulatory Halt Reason: New Issue Available (34)",
  [35] = "Symbol Status Regulatory Halt Reason: Issue Available (35)",
  [36] = "Symbol Status Regulatory Halt Reason: Ipo Quotation Released (36)",
  [37] = "Symbol Status Regulatory Halt Reason: Ipo Positioning Window Extension (37)",
  [38] = "Symbol Status Regulatory Halt Reason: Circuit Breaker Quotation Resumption (38)",
}

txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.display = function(value)
  return txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.labels[value] or "Symbol Status Regulatory Halt Reason: Unknown("..value..")"
end

-- Dissect: Symbol Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_regulatory_halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Trading State: Enum SymbolTradingState. Symbol-specific trading state indicating current
-- availability.

txse_txseequities_feed_rake_v1_0.symbol_trading_state = {}

-- Size: Symbol Trading State
txse_txseequities_feed_rake_v1_0.symbol_trading_state.size = 1

-- Parse: Symbol Trading State
txse_txseequities_feed_rake_v1_0.symbol_trading_state.parse = TvbRange.int

-- Display: Symbol Trading State
txse_txseequities_feed_rake_v1_0.symbol_trading_state.labels = {
  [1] = "Symbol Trading State: Trading (1)",
  [2] = "Symbol Trading State: Halted (2)",
  [3] = "Symbol Trading State: Resume Pending (3)",
}

txse_txseequities_feed_rake_v1_0.symbol_trading_state.display = function(value)
  return txse_txseequities_feed_rake_v1_0.symbol_trading_state.labels[value] or "Symbol Trading State: Unknown("..value..")"
end

-- Dissect: Symbol Trading State
txse_txseequities_feed_rake_v1_0.symbol_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.symbol_trading_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.symbol_trading_state.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.symbol_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.symbol_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Status Operational Halt Reason: Enum TradingSessionStatusOperationalHaltReason.
-- Operational and technical reasons for trading halts initiated by the Exchange.

txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason = {}

-- Size: Trading Session Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.size = 1

-- Parse: Trading Session Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.parse = TvbRange.int

-- Display: Trading Session Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.labels = {
  [0] = "Trading Session Status Operational Halt Reason: Administrative (0)",
}

txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.display = function(value)
  return txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.labels[value] or "Trading Session Status Operational Halt Reason: Unknown("..value..")"
end

-- Dissect: Trading Session Status Operational Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_operational_halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Status Regulatory Halt Reason: Enum TradingSessionStatusRegulatoryHaltReason.
-- Regulatory reasons for trading halts and pauses.

txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason = {}

-- Size: Trading Session Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.size = 1

-- Parse: Trading Session Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.parse = TvbRange.int

-- Display: Trading Session Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.labels = {
  [0] = "Trading Session Status Regulatory Halt Reason: Reason Not Available (0)",
  [1] = "Trading Session Status Regulatory Halt Reason: News Pending (1)",
  [2] = "Trading Session Status Regulatory Halt Reason: News Dissemination (2)",
  [3] = "Trading Session Status Regulatory Halt Reason: Info Requested (3)",
  [4] = "Trading Session Status Regulatory Halt Reason: Order Imbalance (4)",
  [5] = "Trading Session Status Regulatory Halt Reason: Extraordinary Market Activity (5)",
  [6] = "Trading Session Status Regulatory Halt Reason: Luld Pause (6)",
  [7] = "Trading Session Status Regulatory Halt Reason: Non Compliance (7)",
  [8] = "Trading Session Status Regulatory Halt Reason: Filings Not Current (8)",
  [9] = "Trading Session Status Regulatory Halt Reason: Sec Suspension (9)",
  [10] = "Trading Session Status Regulatory Halt Reason: Regulatory Concern (10)",
  [11] = "Trading Session Status Regulatory Halt Reason: Sub Penny Trading (11)",
  [12] = "Trading Session Status Regulatory Halt Reason: Etf (12)",
  [13] = "Trading Session Status Regulatory Halt Reason: Ipo Not Trading (13)",
  [14] = "Trading Session Status Regulatory Halt Reason: Corporate Action (14)",
  [15] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker L 1 (15)",
  [16] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker L 2 (16)",
  [17] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker L 3 (17)",
  [18] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker Carryover (18)",
  [19] = "Trading Session Status Regulatory Halt Reason: Merger Effective (19)",
  [20] = "Trading Session Status Regulatory Halt Reason: New Security Offering (20)",
  [21] = "Trading Session Status Regulatory Halt Reason: Indicative Value Not Available (21)",
  [22] = "Trading Session Status Regulatory Halt Reason: Quotation Not Available (22)",
  [23] = "Trading Session Status Regulatory Halt Reason: Single Stock Trading Pause (23)",
  [24] = "Trading Session Status Regulatory Halt Reason: Operational (24)",
  [25] = "Trading Session Status Regulatory Halt Reason: Luld Pause Straddle (25)",
  [26] = "Trading Session Status Regulatory Halt Reason: News Resumption Times (26)",
  [27] = "Trading Session Status Regulatory Halt Reason: Single Stock Trading Pause Quoting (27)",
  [28] = "Trading Session Status Regulatory Halt Reason: Qualifications Issues Resolved (28)",
  [29] = "Trading Session Status Regulatory Halt Reason: Filing Requirements Satisfied (29)",
  [30] = "Trading Session Status Regulatory Halt Reason: Issuer News Not Forthcoming (30)",
  [31] = "Trading Session Status Regulatory Halt Reason: Qualifications Halt Ended (31)",
  [32] = "Trading Session Status Regulatory Halt Reason: Qualifications Halt Concluded (32)",
  [33] = "Trading Session Status Regulatory Halt Reason: Regulatory Authority Halt Concluded (33)",
  [34] = "Trading Session Status Regulatory Halt Reason: New Issue Available (34)",
  [35] = "Trading Session Status Regulatory Halt Reason: Issue Available (35)",
  [36] = "Trading Session Status Regulatory Halt Reason: Ipo Quotation Released (36)",
  [37] = "Trading Session Status Regulatory Halt Reason: Ipo Positioning Window Extension (37)",
  [38] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker Quotation Resumption (38)",
}

txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.display = function(value)
  return txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.labels[value] or "Trading Session Status Regulatory Halt Reason: Unknown("..value..")"
end

-- Dissect: Trading Session Status Regulatory Halt Reason
txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_regulatory_halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Transaction time

txse_txseequities_feed_rake_v1_0.transact_time = {}

-- Size: Transact Time
txse_txseequities_feed_rake_v1_0.transact_time.size = 8

-- Parse: Transact Time
txse_txseequities_feed_rake_v1_0.transact_time.parse = TvbRange.le_int64

-- Dissect: Transact Time
txse_txseequities_feed_rake_v1_0.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.transact_time.size
  local range = buffer(offset, length)
  local value = txse_txseequities_feed_rake_v1_0.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_txse_txseequities_feed_rake_v1_0.fields.transact_time
  if txse_txseequities_feed_rake_v1_0.timestamp_format == 3 then field = omi_txse_txseequities_feed_rake_v1_0.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Upper Participation Band: Price of the upper boundary of the Participation Band. Auction-Only buy
-- orders entered during the Band Window and priced above this value have their price adjusted to
-- this price.

txse_txseequities_feed_rake_v1_0.upper_participation_band = {}

-- Size: Upper Participation Band
txse_txseequities_feed_rake_v1_0.upper_participation_band.size = 8

-- Parse: Upper Participation Band
txse_txseequities_feed_rake_v1_0.upper_participation_band.parse = TvbRange.le_int64

-- Display: Upper Participation Band
txse_txseequities_feed_rake_v1_0.upper_participation_band.display = function(value)
  return "Upper Participation Band: "..value
end

-- Translate: Upper Participation Band
txse_txseequities_feed_rake_v1_0.upper_participation_band.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Upper Participation Band
txse_txseequities_feed_rake_v1_0.upper_participation_band.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_feed_rake_v1_0.upper_participation_band.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_feed_rake_v1_0.upper_participation_band.parse(range)
  local value = txse_txseequities_feed_rake_v1_0.upper_participation_band.translate(raw)
  local display = txse_txseequities_feed_rake_v1_0.upper_participation_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.upper_participation_band, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Txse TxseEquities Feed Rake 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Print Message: Summary of an auction cross. Emitted before any per-order auction
-- execution messages for the same cross. Universal lifecycle terminator — emitted for every
-- auction. Encoding: (a) matchedShares > 0 with a valid auctionPrice indicates a normal cross; (b)
-- matchedShares = 0 with a valid auctionPrice indicates a zero-share completion (e.g.,
-- halt-into-close default or demand failure); (c) matchedShares = 0 with auctionPrice =
-- CANCELED_SENTINEL indicates a canceled auction. Where the feed publishes per-order auction
-- executions, those executions share this message's execId.

txse_txseequities_feed_rake_v1_0.auction_print_message = {}

-- Size: Auction Print Message
txse_txseequities_feed_rake_v1_0.auction_print_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.auction_type.size + 
  txse_txseequities_feed_rake_v1_0.auction_price.size + 
  txse_txseequities_feed_rake_v1_0.matched_shares.size + 
  txse_txseequities_feed_rake_v1_0.exec_id.size

-- Display: Auction Print Message
txse_txseequities_feed_rake_v1_0.auction_print_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Print Message
txse_txseequities_feed_rake_v1_0.auction_print_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Enum
  index, auction_type = txse_txseequities_feed_rake_v1_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Price: Price
  index, auction_price = txse_txseequities_feed_rake_v1_0.auction_price.dissect(buffer, index, packet, parent)

  -- Matched Shares: Int
  index, matched_shares = txse_txseequities_feed_rake_v1_0.matched_shares.dissect(buffer, index, packet, parent)

  -- Exec Id: Long
  index, exec_id = txse_txseequities_feed_rake_v1_0.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Print Message
txse_txseequities_feed_rake_v1_0.auction_print_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.auction_print_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.auction_print_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.auction_print_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.auction_print_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Band Window Message: Published every 5 seconds during the Band Window to report
-- Auction-Only volume positioned at each Participation Band boundary. The Participation Band is a
-- volatility-based price range; its derivation methodology is described in the Participation Bands
-- specification. Auction-Only orders entered during the Band Window that are priced outside the
-- band have their price adjusted to the nearest boundary. The Continuous Book is excluded. Volume
-- counting at boundaries: a limit order is counted at each boundary price at which it would be
-- eligible to execute; a market order is counted at both boundaries. Example: a limit buy at $10.05
-- counts at the lower boundary if lower = $10.05, but not at the upper boundary if upper = $10.10.

txse_txseequities_feed_rake_v1_0.auction_band_window_message = {}

-- Size: Auction Band Window Message
txse_txseequities_feed_rake_v1_0.auction_band_window_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.auction_type.size + 
  txse_txseequities_feed_rake_v1_0.auction_start.size + 
  txse_txseequities_feed_rake_v1_0.extension_cycle_count.size + 
  txse_txseequities_feed_rake_v1_0.lower_participation_band.size + 
  txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.size + 
  txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.size + 
  txse_txseequities_feed_rake_v1_0.upper_participation_band.size + 
  txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.size + 
  txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.size + 
  txse_txseequities_feed_rake_v1_0.reserved_8.size

-- Display: Auction Band Window Message
txse_txseequities_feed_rake_v1_0.auction_band_window_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Band Window Message
txse_txseequities_feed_rake_v1_0.auction_band_window_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Enum
  index, auction_type = txse_txseequities_feed_rake_v1_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Start: TimeStamp
  index, auction_start = txse_txseequities_feed_rake_v1_0.auction_start.dissect(buffer, index, packet, parent)

  -- Extension Cycle Count: Byte
  index, extension_cycle_count = txse_txseequities_feed_rake_v1_0.extension_cycle_count.dissect(buffer, index, packet, parent)

  -- Lower Participation Band: Price
  index, lower_participation_band = txse_txseequities_feed_rake_v1_0.lower_participation_band.dissect(buffer, index, packet, parent)

  -- Buy Shares At Lower: Int
  index, buy_shares_at_lower = txse_txseequities_feed_rake_v1_0.buy_shares_at_lower.dissect(buffer, index, packet, parent)

  -- Sell Shares At Lower: Int
  index, sell_shares_at_lower = txse_txseequities_feed_rake_v1_0.sell_shares_at_lower.dissect(buffer, index, packet, parent)

  -- Upper Participation Band: Price
  index, upper_participation_band = txse_txseequities_feed_rake_v1_0.upper_participation_band.dissect(buffer, index, packet, parent)

  -- Buy Shares At Upper: Int
  index, buy_shares_at_upper = txse_txseequities_feed_rake_v1_0.buy_shares_at_upper.dissect(buffer, index, packet, parent)

  -- Sell Shares At Upper: Int
  index, sell_shares_at_upper = txse_txseequities_feed_rake_v1_0.sell_shares_at_upper.dissect(buffer, index, packet, parent)

  -- Reserved 8: Long
  index, reserved_8 = txse_txseequities_feed_rake_v1_0.reserved_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Band Window Message
txse_txseequities_feed_rake_v1_0.auction_band_window_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.auction_band_window_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.auction_band_window_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.auction_band_window_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.auction_band_window_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Preamble Message: Published every 5 seconds during the Accumulation Period to indicate
-- projected auction size. Reports the matched volume and excess side that would result if the
-- auction crossed at that moment, considering only Auction-Only orders; the Continuous Book is
-- excluded. Emitted for OPENING and CLOSING auction types only. Not emitted for HALT or IPO
-- auctions, which proceed directly to the Band Window phase at onset (see AuctionBandWindow).

txse_txseequities_feed_rake_v1_0.auction_preamble_message = {}

-- Size: Auction Preamble Message
txse_txseequities_feed_rake_v1_0.auction_preamble_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.auction_type.size + 
  txse_txseequities_feed_rake_v1_0.auction_start.size + 
  txse_txseequities_feed_rake_v1_0.matched_shares.size + 
  txse_txseequities_feed_rake_v1_0.excess_auction_side.size + 
  txse_txseequities_feed_rake_v1_0.reserved_8.size

-- Display: Auction Preamble Message
txse_txseequities_feed_rake_v1_0.auction_preamble_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Preamble Message
txse_txseequities_feed_rake_v1_0.auction_preamble_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Enum
  index, auction_type = txse_txseequities_feed_rake_v1_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Start: TimeStamp
  index, auction_start = txse_txseequities_feed_rake_v1_0.auction_start.dissect(buffer, index, packet, parent)

  -- Matched Shares: Int
  index, matched_shares = txse_txseequities_feed_rake_v1_0.matched_shares.dissect(buffer, index, packet, parent)

  -- Excess Auction Side: Enum
  index, excess_auction_side = txse_txseequities_feed_rake_v1_0.excess_auction_side.dissect(buffer, index, packet, parent)

  -- Reserved 8: Long
  index, reserved_8 = txse_txseequities_feed_rake_v1_0.reserved_8.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Preamble Message
txse_txseequities_feed_rake_v1_0.auction_preamble_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.auction_preamble_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.auction_preamble_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.auction_preamble_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.auction_preamble_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Break Trade Message: Break a previous trade or execution by execution identifier.

txse_txseequities_feed_rake_v1_0.break_trade_message = {}

-- Size: Break Trade Message
txse_txseequities_feed_rake_v1_0.break_trade_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.exec_id.size

-- Display: Break Trade Message
txse_txseequities_feed_rake_v1_0.break_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Break Trade Message
txse_txseequities_feed_rake_v1_0.break_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Long
  index, exec_id = txse_txseequities_feed_rake_v1_0.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Break Trade Message
txse_txseequities_feed_rake_v1_0.break_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.break_trade_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.break_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.break_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.break_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: Execution of non-displayed liquidity.

txse_txseequities_feed_rake_v1_0.trade_message = {}

-- Size: Trade Message
txse_txseequities_feed_rake_v1_0.trade_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.price.size + 
  txse_txseequities_feed_rake_v1_0.qty.size + 
  txse_txseequities_feed_rake_v1_0.exec_id.size

-- Display: Trade Message
txse_txseequities_feed_rake_v1_0.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
txse_txseequities_feed_rake_v1_0.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = txse_txseequities_feed_rake_v1_0.price.dissect(buffer, index, packet, parent)

  -- Qty: Int
  index, qty = txse_txseequities_feed_rake_v1_0.qty.dissect(buffer, index, packet, parent)

  -- Exec Id: Long
  index, exec_id = txse_txseequities_feed_rake_v1_0.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
txse_txseequities_feed_rake_v1_0.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.trade_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replace Order Message: Replace an order, possibly changing price level and size (which can
-- increase), losing priority on the TXSE book.

txse_txseequities_feed_rake_v1_0.replace_order_message = {}

-- Size: Replace Order Message
txse_txseequities_feed_rake_v1_0.replace_order_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.old_order_id.size + 
  txse_txseequities_feed_rake_v1_0.new_order_id.size + 
  txse_txseequities_feed_rake_v1_0.price.size + 
  txse_txseequities_feed_rake_v1_0.qty.size

-- Display: Replace Order Message
txse_txseequities_feed_rake_v1_0.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
txse_txseequities_feed_rake_v1_0.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Old Order Id: Long
  index, old_order_id = txse_txseequities_feed_rake_v1_0.old_order_id.dissect(buffer, index, packet, parent)

  -- New Order Id: Long
  index, new_order_id = txse_txseequities_feed_rake_v1_0.new_order_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = txse_txseequities_feed_rake_v1_0.price.dissect(buffer, index, packet, parent)

  -- Qty: Int
  index, qty = txse_txseequities_feed_rake_v1_0.qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
txse_txseequities_feed_rake_v1_0.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.replace_order_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Size Down Message: Modify an order by reducing its size without losing priority on the
-- TXSE book.

txse_txseequities_feed_rake_v1_0.modify_size_down_message = {}

-- Size: Modify Size Down Message
txse_txseequities_feed_rake_v1_0.modify_size_down_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.order_id.size + 
  txse_txseequities_feed_rake_v1_0.qty.size

-- Display: Modify Size Down Message
txse_txseequities_feed_rake_v1_0.modify_size_down_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Size Down Message
txse_txseequities_feed_rake_v1_0.modify_size_down_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_feed_rake_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Qty: Int
  index, qty = txse_txseequities_feed_rake_v1_0.qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Size Down Message
txse_txseequities_feed_rake_v1_0.modify_size_down_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.modify_size_down_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.modify_size_down_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.modify_size_down_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.modify_size_down_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Bit Fields: Bitfield used in messages that reference executionBitFields.

txse_txseequities_feed_rake_v1_0.execution_bit_fields = {}

-- Size: Execution Bit Fields
txse_txseequities_feed_rake_v1_0.execution_bit_fields.size = 1

-- Parse: Execution Bit Fields
txse_txseequities_feed_rake_v1_0.execution_bit_fields.parse = TvbRange.le_uint

-- Display: Execution Bit Fields
txse_txseequities_feed_rake_v1_0.execution_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Included In Auction Print flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Included In Auction Print"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Execution Bit Fields
txse_txseequities_feed_rake_v1_0.execution_bit_fields.bits = function(range, value, packet, parent)

  -- Is Included In Auction Print: 1 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.is_included_in_auction_print, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.reserved_7, range, value)
end

-- Dissect: Execution Bit Fields
txse_txseequities_feed_rake_v1_0.execution_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_feed_rake_v1_0.execution_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_feed_rake_v1_0.execution_bit_fields.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.execution_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.execution_bit_fields, range, display)

  if show.structs then
    txse_txseequities_feed_rake_v1_0.execution_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Execute Order With Price Message: Indicates that an order displayed on the TXSE book has executed
-- in part or in full at this specified price.

txse_txseequities_feed_rake_v1_0.execute_order_with_price_message = {}

-- Size: Execute Order With Price Message
txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.order_id.size + 
  txse_txseequities_feed_rake_v1_0.qty.size + 
  txse_txseequities_feed_rake_v1_0.exec_id.size + 
  txse_txseequities_feed_rake_v1_0.exec_price.size + 
  txse_txseequities_feed_rake_v1_0.execution_bit_fields.size

-- Display: Execute Order With Price Message
txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execute Order With Price Message
txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_feed_rake_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Qty: Int
  index, qty = txse_txseequities_feed_rake_v1_0.qty.dissect(buffer, index, packet, parent)

  -- Exec Id: Long
  index, exec_id = txse_txseequities_feed_rake_v1_0.exec_id.dissect(buffer, index, packet, parent)

  -- Exec Price: Price
  index, exec_price = txse_txseequities_feed_rake_v1_0.exec_price.dissect(buffer, index, packet, parent)

  -- Execution Bit Fields: Struct of 2 fields
  index, execution_bit_fields = txse_txseequities_feed_rake_v1_0.execution_bit_fields.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execute Order With Price Message
txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.execute_order_with_price_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execute Order Message: Indicates that an order displayed on the TXSE book has executed in part or
-- in full at its previously displayed price.

txse_txseequities_feed_rake_v1_0.execute_order_message = {}

-- Size: Execute Order Message
txse_txseequities_feed_rake_v1_0.execute_order_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.order_id.size + 
  txse_txseequities_feed_rake_v1_0.qty.size + 
  txse_txseequities_feed_rake_v1_0.exec_id.size

-- Display: Execute Order Message
txse_txseequities_feed_rake_v1_0.execute_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execute Order Message
txse_txseequities_feed_rake_v1_0.execute_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_feed_rake_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Qty: Int
  index, qty = txse_txseequities_feed_rake_v1_0.qty.dissect(buffer, index, packet, parent)

  -- Exec Id: Long
  index, exec_id = txse_txseequities_feed_rake_v1_0.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execute Order Message
txse_txseequities_feed_rake_v1_0.execute_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.execute_order_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.execute_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.execute_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.execute_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: Details for an order deleted in its entirety from the TXSE book.

txse_txseequities_feed_rake_v1_0.delete_order_message = {}

-- Size: Delete Order Message
txse_txseequities_feed_rake_v1_0.delete_order_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.order_id.size

-- Display: Delete Order Message
txse_txseequities_feed_rake_v1_0.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
txse_txseequities_feed_rake_v1_0.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_feed_rake_v1_0.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
txse_txseequities_feed_rake_v1_0.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.delete_order_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Bit Fields: Bitfield used in messages that reference orderBitFields.

txse_txseequities_feed_rake_v1_0.order_bit_fields = {}

-- Size: Order Bit Fields
txse_txseequities_feed_rake_v1_0.order_bit_fields.size = 1

-- Parse: Order Bit Fields
txse_txseequities_feed_rake_v1_0.order_bit_fields.parse = TvbRange.le_uint

-- Display: Order Bit Fields
txse_txseequities_feed_rake_v1_0.order_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Buy flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Buy"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Bit Fields
txse_txseequities_feed_rake_v1_0.order_bit_fields.bits = function(range, value, packet, parent)

  -- Is Buy: 1 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.is_buy, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.reserved_7, range, value)
end

-- Dissect: Order Bit Fields
txse_txseequities_feed_rake_v1_0.order_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_feed_rake_v1_0.order_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_feed_rake_v1_0.order_bit_fields.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.order_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.order_bit_fields, range, display)

  if show.structs then
    txse_txseequities_feed_rake_v1_0.order_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Message: Details for a newly added order for display to the TXSE book.

txse_txseequities_feed_rake_v1_0.add_order_message = {}

-- Size: Add Order Message
txse_txseequities_feed_rake_v1_0.add_order_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.order_id.size + 
  txse_txseequities_feed_rake_v1_0.order_bit_fields.size + 
  txse_txseequities_feed_rake_v1_0.price.size + 
  txse_txseequities_feed_rake_v1_0.qty.size

-- Display: Add Order Message
txse_txseequities_feed_rake_v1_0.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
txse_txseequities_feed_rake_v1_0.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_feed_rake_v1_0.order_id.dissect(buffer, index, packet, parent)

  -- Order Bit Fields: Struct of 2 fields
  index, order_bit_fields = txse_txseequities_feed_rake_v1_0.order_bit_fields.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = txse_txseequities_feed_rake_v1_0.price.dissect(buffer, index, packet, parent)

  -- Qty: Int
  index, qty = txse_txseequities_feed_rake_v1_0.qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
txse_txseequities_feed_rake_v1_0.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.add_order_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Status Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits = {}

-- Size: Symbol Status Presence Bits
txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.size = 1

-- Parse: Symbol Status Presence Bits
txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.parse = TvbRange.le_uint

-- Display: Symbol Status Presence Bits
txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Symbol Status Operational Halt Reason flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Symbol Status Operational Halt Reason"
  end
  -- Is Has Symbol Status Regulatory Halt Reason flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Symbol Status Regulatory Halt Reason"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Symbol Status Presence Bits
txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.bits = function(range, value, packet, parent)

  -- Has Symbol Status Operational Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.has_symbol_status_operational_halt_reason, range, value)

  -- Has Symbol Status Regulatory Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.has_symbol_status_regulatory_halt_reason, range, value)

  -- Reserved 6: 6 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.reserved_6, range, value)
end

-- Dissect: Symbol Status Presence Bits
txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_presence_bits, range, display)

  if show.structs then
    txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Symbol Status Message: Symbol-specific trading status representing the current state and
-- restrictions for an individual security. A SymbolStatus is sent for every symbol, including those
-- that open in the TRADING state. Clients must treat a symbol as operationally HALTED while
-- awaiting the first SymbolStatus. Subsequent SymbolStatus messages are sent whenever the trading
-- state or short-sale restriction changes.

txse_txseequities_feed_rake_v1_0.symbol_status_message = {}

-- Calculate size of: Symbol Status Message
txse_txseequities_feed_rake_v1_0.symbol_status_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.size

  index = index + txse_txseequities_feed_rake_v1_0.transact_time.size

  index = index + txse_txseequities_feed_rake_v1_0.symbol_id.size

  index = index + txse_txseequities_feed_rake_v1_0.symbol_trading_state.size

  index = index + txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.size

  local symbol_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(symbol_status_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.size

  end

  local symbol_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(symbol_status_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.size

  end

  return index
end

-- Display: Symbol Status Message
txse_txseequities_feed_rake_v1_0.symbol_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Status Message
txse_txseequities_feed_rake_v1_0.symbol_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Status Presence Bits: Struct of 3 fields
  index, symbol_status_presence_bits = txse_txseequities_feed_rake_v1_0.symbol_status_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Symbol Trading State: Enum
  index, symbol_trading_state = txse_txseequities_feed_rake_v1_0.symbol_trading_state.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction State: Enum
  index, short_sale_restriction_state = txse_txseequities_feed_rake_v1_0.short_sale_restriction_state.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Symbol Status Operational Halt Reason
  local symbol_status_operational_halt_reason = nil

  local symbol_status_operational_halt_reason_exists = bit.band(symbol_status_presence_bits, 0x01) == 1

  if symbol_status_operational_halt_reason_exists then
    index, symbol_status_operational_halt_reason = txse_txseequities_feed_rake_v1_0.symbol_status_operational_halt_reason.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Status Regulatory Halt Reason
  local symbol_status_regulatory_halt_reason = nil

  local symbol_status_regulatory_halt_reason_exists = bit.rshift(bit.band(symbol_status_presence_bits, 0x02), 1) == 1

  if symbol_status_regulatory_halt_reason_exists then
    index, symbol_status_regulatory_halt_reason = txse_txseequities_feed_rake_v1_0.symbol_status_regulatory_halt_reason.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Symbol Status Message
txse_txseequities_feed_rake_v1_0.symbol_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.symbol_status_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.symbol_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.symbol_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.symbol_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Define Symbol Bit Fields: Bitfield used in messages that reference defineSymbolBitFields.

txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields = {}

-- Size: Define Symbol Bit Fields
txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.size = 1

-- Parse: Define Symbol Bit Fields
txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.parse = TvbRange.le_uint

-- Display: Define Symbol Bit Fields
txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Test flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Test"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Define Symbol Bit Fields
txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.bits = function(range, value, packet, parent)

  -- Is Test: 1 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.is_test, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.reserved_7, range, value)
end

-- Dissect: Define Symbol Bit Fields
txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.define_symbol_bit_fields, range, display)

  if show.structs then
    txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Define Symbol Message: Symbol definition containing instrument details and trading parameters for
-- a security. A DefineSymbol will be followed by a SymbolStatus message establishing the initial
-- trading state for the symbol. Clients must treat a symbol as operationally HALTED while awaiting
-- the accompanying SymbolStatus.

txse_txseequities_feed_rake_v1_0.define_symbol_message = {}

-- Size: Define Symbol Message
txse_txseequities_feed_rake_v1_0.define_symbol_message.size =
  txse_txseequities_feed_rake_v1_0.transact_time.size + 
  txse_txseequities_feed_rake_v1_0.symbol_id.size + 
  txse_txseequities_feed_rake_v1_0.symbol.size + 
  txse_txseequities_feed_rake_v1_0.suffix.size + 
  txse_txseequities_feed_rake_v1_0.matching_engine_id.size + 
  txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.size + 
  txse_txseequities_feed_rake_v1_0.lot_size.size + 
  txse_txseequities_feed_rake_v1_0.listing_market.size

-- Display: Define Symbol Message
txse_txseequities_feed_rake_v1_0.define_symbol_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Define Symbol Message
txse_txseequities_feed_rake_v1_0.define_symbol_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_feed_rake_v1_0.symbol_id.dissect(buffer, index, packet, parent)

  -- Symbol: Str(8)
  index, symbol = txse_txseequities_feed_rake_v1_0.symbol.dissect(buffer, index, packet, parent)

  -- Suffix: Str(8)
  index, suffix = txse_txseequities_feed_rake_v1_0.suffix.dissect(buffer, index, packet, parent)

  -- Matching Engine Id: Byte
  index, matching_engine_id = txse_txseequities_feed_rake_v1_0.matching_engine_id.dissect(buffer, index, packet, parent)

  -- Define Symbol Bit Fields: Struct of 2 fields
  index, define_symbol_bit_fields = txse_txseequities_feed_rake_v1_0.define_symbol_bit_fields.dissect(buffer, index, packet, parent)

  -- Lot Size: Int
  index, lot_size = txse_txseequities_feed_rake_v1_0.lot_size.dissect(buffer, index, packet, parent)

  -- Listing Market: Byte
  index, listing_market = txse_txseequities_feed_rake_v1_0.listing_market.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Define Symbol Message
txse_txseequities_feed_rake_v1_0.define_symbol_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.define_symbol_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.define_symbol_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.define_symbol_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.define_symbol_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Session Status Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits = {}

-- Size: Trading Session Status Presence Bits
txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.size = 1

-- Parse: Trading Session Status Presence Bits
txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.parse = TvbRange.le_uint

-- Display: Trading Session Status Presence Bits
txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Trading Session Status Operational Halt Reason flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Trading Session Status Operational Halt Reason"
  end
  -- Is Has Trading Session Status Regulatory Halt Reason flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Trading Session Status Regulatory Halt Reason"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trading Session Status Presence Bits
txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.bits = function(range, value, packet, parent)

  -- Has Trading Session Status Operational Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.has_trading_session_status_operational_halt_reason, range, value)

  -- Has Trading Session Status Regulatory Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.has_trading_session_status_regulatory_halt_reason, range, value)

  -- Reserved 6: 6 Bit
  tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.reserved_6, range, value)
end

-- Dissect: Trading Session Status Presence Bits
txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.parse(range)
  local display = txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_presence_bits, range, display)

  if show.structs then
    txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trading Session Status Message: Market-wide status representing the overall state of the trading
-- session.

txse_txseequities_feed_rake_v1_0.trading_session_status_message = {}

-- Calculate size of: Trading Session Status Message
txse_txseequities_feed_rake_v1_0.trading_session_status_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.size

  index = index + txse_txseequities_feed_rake_v1_0.transact_time.size

  index = index + txse_txseequities_feed_rake_v1_0.market_hours_state.size

  index = index + txse_txseequities_feed_rake_v1_0.session_trading_state.size

  local trading_session_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(trading_session_status_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.size

  end

  local trading_session_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(trading_session_status_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.size

  end

  return index
end

-- Display: Trading Session Status Message
txse_txseequities_feed_rake_v1_0.trading_session_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Message
txse_txseequities_feed_rake_v1_0.trading_session_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Session Status Presence Bits: Struct of 3 fields
  index, trading_session_status_presence_bits = txse_txseequities_feed_rake_v1_0.trading_session_status_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_feed_rake_v1_0.transact_time.dissect(buffer, index, packet, parent)

  -- Market Hours State: Enum
  index, market_hours_state = txse_txseequities_feed_rake_v1_0.market_hours_state.dissect(buffer, index, packet, parent)

  -- Session Trading State: Enum
  index, session_trading_state = txse_txseequities_feed_rake_v1_0.session_trading_state.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Trading Session Status Operational Halt Reason
  local trading_session_status_operational_halt_reason = nil

  local trading_session_status_operational_halt_reason_exists = bit.band(trading_session_status_presence_bits, 0x01) == 1

  if trading_session_status_operational_halt_reason_exists then
    index, trading_session_status_operational_halt_reason = txse_txseequities_feed_rake_v1_0.trading_session_status_operational_halt_reason.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Trading Session Status Regulatory Halt Reason
  local trading_session_status_regulatory_halt_reason = nil

  local trading_session_status_regulatory_halt_reason_exists = bit.rshift(bit.band(trading_session_status_presence_bits, 0x02), 1) == 1

  if trading_session_status_regulatory_halt_reason_exists then
    index, trading_session_status_regulatory_halt_reason = txse_txseequities_feed_rake_v1_0.trading_session_status_regulatory_halt_reason.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Trading Session Status Message
txse_txseequities_feed_rake_v1_0.trading_session_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.trading_session_status_message, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.trading_session_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.trading_session_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.trading_session_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

txse_txseequities_feed_rake_v1_0.payload = {}

-- Dispatch: Payload
txse_txseequities_feed_rake_v1_0.payload.dispatch = {
  [105] = txse_txseequities_feed_rake_v1_0.trading_session_status_message.dissect,
  [115] = txse_txseequities_feed_rake_v1_0.define_symbol_message.dissect,
  [121] = txse_txseequities_feed_rake_v1_0.symbol_status_message.dissect,
  [97] = txse_txseequities_feed_rake_v1_0.add_order_message.dissect,
  [100] = txse_txseequities_feed_rake_v1_0.delete_order_message.dissect,
  [101] = txse_txseequities_feed_rake_v1_0.execute_order_message.dissect,
  [112] = txse_txseequities_feed_rake_v1_0.execute_order_with_price_message.dissect,
  [109] = txse_txseequities_feed_rake_v1_0.modify_size_down_message.dissect,
  [114] = txse_txseequities_feed_rake_v1_0.replace_order_message.dissect,
  [116] = txse_txseequities_feed_rake_v1_0.trade_message.dissect,
  [98] = txse_txseequities_feed_rake_v1_0.break_trade_message.dissect,
  [117] = txse_txseequities_feed_rake_v1_0.auction_preamble_message.dissect,
  [118] = txse_txseequities_feed_rake_v1_0.auction_band_window_message.dissect,
  [110] = txse_txseequities_feed_rake_v1_0.auction_print_message.dissect,
}

-- Dissect: Payload
txse_txseequities_feed_rake_v1_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = txse_txseequities_feed_rake_v1_0.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Udp Sequenced Message: Each individual message has a length, a stream id, a message type, and an
-- application payload.

txse_txseequities_feed_rake_v1_0.udp_sequenced_message = {}

-- Display: Udp Sequenced Message
txse_txseequities_feed_rake_v1_0.udp_sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Udp Sequenced Message
txse_txseequities_feed_rake_v1_0.udp_sequenced_message.fields = function(buffer, offset, packet, parent, size_of_udp_sequenced_message, udp_sequenced_message_index)
  local index = offset

  -- Implicit Udp Sequenced Message Index
  if udp_sequenced_message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.udp_sequenced_message_index, udp_sequenced_message_index)
    tree.set_generated(iteration)
  end

  -- Message Length: Short
  index, message_length = txse_txseequities_feed_rake_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Stream Id: Byte
  index, stream_id = txse_txseequities_feed_rake_v1_0.stream_id.dissect(buffer, index, packet, parent)

  -- Message Type: Byte
  index, message_type = txse_txseequities_feed_rake_v1_0.message_type.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 14 branches
  index = txse_txseequities_feed_rake_v1_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Udp Sequenced Message
txse_txseequities_feed_rake_v1_0.udp_sequenced_message.dissect = function(buffer, offset, packet, parent, size_of_udp_sequenced_message, udp_sequenced_message_index)
  local index = offset + size_of_udp_sequenced_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.udp_sequenced_message, buffer(offset, 0))
    local decoded, failure = pcall(txse_txseequities_feed_rake_v1_0.udp_sequenced_message.fields, bounded, offset, packet, parent, size_of_udp_sequenced_message, udp_sequenced_message_index)
    if not decoded then
      undecoded(failure, parent, omi_txse_txseequities_feed_rake_v1_0.experts.undecoded, "Udp Sequenced Message does not decode within its "..size_of_udp_sequenced_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_txse_txseequities_feed_rake_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Udp Sequenced Message reads "..(failure - offset).." of its "..size_of_udp_sequenced_message.." bytes")
    end
    tree.set_len(parent, size_of_udp_sequenced_message)
    local display = txse_txseequities_feed_rake_v1_0.udp_sequenced_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(txse_txseequities_feed_rake_v1_0.udp_sequenced_message.fields, bounded, offset, packet, parent, size_of_udp_sequenced_message, udp_sequenced_message_index)
    if not decoded then
      undecoded(failure, parent, omi_txse_txseequities_feed_rake_v1_0.experts.undecoded, "Udp Sequenced Message does not decode within its "..size_of_udp_sequenced_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_txse_txseequities_feed_rake_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Udp Sequenced Message reads "..(failure - offset).." of its "..size_of_udp_sequenced_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Udp Header: Rake Udp packet header

txse_txseequities_feed_rake_v1_0.udp_header = {}

-- Size: Udp Header
txse_txseequities_feed_rake_v1_0.udp_header.size =
  txse_txseequities_feed_rake_v1_0.session.size + 
  txse_txseequities_feed_rake_v1_0.sequence.size + 
  txse_txseequities_feed_rake_v1_0.message_count.size + 
  txse_txseequities_feed_rake_v1_0.packet_type.size

-- Display: Udp Header
txse_txseequities_feed_rake_v1_0.udp_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Udp Header
txse_txseequities_feed_rake_v1_0.udp_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: Long
  index, session = txse_txseequities_feed_rake_v1_0.session.dissect(buffer, index, packet, parent)

  -- Sequence: Long
  index, sequence = txse_txseequities_feed_rake_v1_0.sequence.dissect(buffer, index, packet, parent)

  -- Message Count: Short
  index, message_count = txse_txseequities_feed_rake_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Packet Type: Enum
  index, packet_type = txse_txseequities_feed_rake_v1_0.packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Udp Header
txse_txseequities_feed_rake_v1_0.udp_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0.fields.udp_header, buffer(offset, 0))
    local index = txse_txseequities_feed_rake_v1_0.udp_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_feed_rake_v1_0.udp_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_feed_rake_v1_0.udp_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Rake Udp Packet: UdpHeader followed by MessageCount UdpSequencedMessage(s)

txse_txseequities_feed_rake_v1_0.packet = {}

-- Verify required size of Udp packet
txse_txseequities_feed_rake_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= txse_txseequities_feed_rake_v1_0.udp_header.size
end

-- Dissect Packet
txse_txseequities_feed_rake_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Udp Header: Struct of 4 fields
  index, udp_header = txse_txseequities_feed_rake_v1_0.udp_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 3, 2):le_int()

  -- Repeating: Udp Sequenced Message
  for udp_sequenced_message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_int()

    -- Runtime Size Of: Udp Sequenced Message
    local size_of_udp_sequenced_message = message_length + 2

    -- Udp Sequenced Message: Struct of 4 fields
    index, udp_sequenced_message = txse_txseequities_feed_rake_v1_0.udp_sequenced_message.dissect(buffer, index, packet, parent, size_of_udp_sequenced_message, udp_sequenced_message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_txse_txseequities_feed_rake_v1_0.init()
end

-- Dissector for Txse TxseEquities Feed Rake 1.0
function omi_txse_txseequities_feed_rake_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_txse_txseequities_feed_rake_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_txse_txseequities_feed_rake_v1_0, buffer(), omi_txse_txseequities_feed_rake_v1_0.description, "("..buffer:len().." Bytes)")
  return txse_txseequities_feed_rake_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
txse_txseequities_feed_rake_v1_0.packet.fingerprint = function(buffer)
  if buffer:len() < 23 then
    return false
  end

  local message_type = buffer(22, 1):int()

  -- Trading Session Status Message
  if message_type == 105 then
    return true
  end

  -- Define Symbol Message
  if message_type == 115 then
    return true
  end

  -- Symbol Status Message
  if message_type == 121 then
    return true
  end

  -- Add Order Message
  if message_type == 97 then
    return true
  end

  -- Delete Order Message
  if message_type == 100 then
    return true
  end

  -- Execute Order Message
  if message_type == 101 then
    return true
  end

  -- Execute Order With Price Message
  if message_type == 112 then
    return true
  end

  -- Modify Size Down Message
  if message_type == 109 then
    return true
  end

  -- Replace Order Message
  if message_type == 114 then
    return true
  end

  -- Trade Message
  if message_type == 116 then
    return true
  end

  -- Break Trade Message
  if message_type == 98 then
    return true
  end

  -- Auction Preamble Message
  if message_type == 117 then
    return true
  end

  -- Auction Band Window Message
  if message_type == 118 then
    return true
  end

  -- Auction Print Message
  if message_type == 110 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Txse TxseEquities Feed Rake 1.0 (Udp)
local function omi_txse_txseequities_feed_rake_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not txse_txseequities_feed_rake_v1_0.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not txse_txseequities_feed_rake_v1_0.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_txse_txseequities_feed_rake_v1_0
  omi_txse_txseequities_feed_rake_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Txse TxseEquities Feed Rake 1.0
omi_txse_txseequities_feed_rake_v1_0:register_heuristic("udp", omi_txse_txseequities_feed_rake_v1_0_udp_heuristic)

-- Register Txse TxseEquities Feed Rake 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_txse_txseequities_feed_rake_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Texas Stock Exchange
--   Version: 1.0
--   Date: Friday, June 12, 2026
--   Specification: TXSE FEED Market Data (0.12.draft).pdf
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
