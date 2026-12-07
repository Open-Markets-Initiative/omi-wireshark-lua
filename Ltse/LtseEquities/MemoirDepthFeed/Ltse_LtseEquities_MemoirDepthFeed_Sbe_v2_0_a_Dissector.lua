-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Protocol
local omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a = Proto("Omi.Ltse.LtseEquities.MemoirDepthFeed.Sbe.v2.0.a", "Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a")

-- Protocol table
local ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Fields
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.as_of_sequence_number = ProtoField.new("As Of Sequence Number", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.asofsequencenumber", ftypes.UINT64, nil, nil, nil, "AsOfSequenceNumber")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_id = ProtoField.new("Auction Id", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.auctionid", ftypes.UINT64, nil, nil, nil, "AuctionID")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_only_price = ProtoField.new("Auction Only Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "AuctionOnlyPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_price = ProtoField.new("Auction Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.auctionprice", ftypes.DOUBLE, nil, nil, nil, "AuctionPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_quantity = ProtoField.new("Auction Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.auctionquantity", ftypes.UINT64, nil, nil, nil, "AuctionQuantity")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_type = ProtoField.new("Auction Type", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.auctiontype", ftypes.STRING, nil, nil, nil, "AuctionType")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.block_length = ProtoField.new("Block Length", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.blocklength", ftypes.UINT16, nil, nil, nil, "Memx Udp Block length")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_auction_price = ProtoField.new("Corrected Auction Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedauctionprice", ftypes.DOUBLE, nil, nil, nil, "CorrectedAuctionPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_auction_quantity = ProtoField.new("Corrected Auction Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedauctionquantity", ftypes.UINT64, nil, nil, nil, "CorrectedAuctionQuantity")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_price = ProtoField.new("Corrected Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedprice", ftypes.DOUBLE, nil, nil, nil, "CorrectedPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_quantity = ProtoField.new("Corrected Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedquantity", ftypes.UINT32, nil, nil, nil, "CorrectedQuantity")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_1 = ProtoField.new("Corrected Sale Condition 1", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedsalecondition1", ftypes.STRING, nil, nil, nil, "CorrectedSaleCondition1")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_2 = ProtoField.new("Corrected Sale Condition 2", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedsalecondition2", ftypes.STRING, nil, nil, nil, "CorrectedSaleCondition2")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_3 = ProtoField.new("Corrected Sale Condition 3", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedsalecondition3", ftypes.STRING, nil, nil, nil, "CorrectedSaleCondition3")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_4 = ProtoField.new("Corrected Sale Condition 4", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedsalecondition4", ftypes.STRING, nil, nil, nil, "CorrectedSaleCondition4")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.halt_reason = ProtoField.new("Halt Reason", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.haltreason", ftypes.UINT8, nil, nil, nil, "HaltReason")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.header_length = ProtoField.new("Header Length", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.headerlength", ftypes.UINT8, nil, nil, nil, "Total bytes in this header")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.indicative_price = ProtoField.new("Indicative Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "IndicativePrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.is_test_symbol = ProtoField.new("Is Test Symbol", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.istestsymbol", ftypes.UINT8, nil, nil, nil, "IsTestSymbol")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.lower_collar_price = ProtoField.new("Lower Collar Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.lowercollarprice", ftypes.DOUBLE, nil, nil, nil, "LowerCollarPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message = ProtoField.new("Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.message", ftypes.STRING, nil, nil, nil, "Memx Udp Message")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_count = ProtoField.new("Message Count", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in this packet")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_length = ProtoField.new("Message Length", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes in the following message")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_type = ProtoField.new("Message Type", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.messagetype", ftypes.UINT8, nil, nil, nil, "Memx Udp Message Type")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.numberofextensions", ftypes.UINT32, nil, nil, nil, "NumberOfExtensions")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_flags = ProtoField.new("Order Flags", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.orderflags", ftypes.STRING, nil, nil, nil, "OrderFlagsType bit set")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_id = ProtoField.new("Order Id", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.orderid", ftypes.UINT64, nil, nil, nil, "OrderId")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_auction_price = ProtoField.new("Original Auction Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalauctionprice", ftypes.DOUBLE, nil, nil, nil, "OriginalAuctionPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_auction_quantity = ProtoField.new("Original Auction Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalauctionquantity", ftypes.UINT64, nil, nil, nil, "OriginalAuctionQuantity")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_price = ProtoField.new("Original Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalprice", ftypes.DOUBLE, nil, nil, nil, "OriginalPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_quantity = ProtoField.new("Original Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalquantity", ftypes.UINT32, nil, nil, nil, "OriginalQuantity")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_1 = ProtoField.new("Original Sale Condition 1", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalsalecondition1", ftypes.STRING, nil, nil, nil, "OriginalSaleCondition1")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_2 = ProtoField.new("Original Sale Condition 2", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalsalecondition2", ftypes.STRING, nil, nil, nil, "OriginalSaleCondition2")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_3 = ProtoField.new("Original Sale Condition 3", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalsalecondition3", ftypes.STRING, nil, nil, nil, "OriginalSaleCondition3")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_4 = ProtoField.new("Original Sale Condition 4", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.originalsalecondition4", ftypes.STRING, nil, nil, nil, "OriginalSaleCondition4")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.price = ProtoField.new("Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.price", ftypes.DOUBLE)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.quantity = ProtoField.new("Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.quantity", ftypes.UINT32)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reference_buy_quantity = ProtoField.new("Reference Buy Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.referencebuyquantity", ftypes.UINT64, nil, nil, nil, "ReferenceBuyQuantity")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reference_price = ProtoField.new("Reference Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.referenceprice", ftypes.DOUBLE, nil, nil, nil, "ReferencePrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reference_sell_quantity = ProtoField.new("Reference Sell Quantity", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.referencesellquantity", ftypes.UINT64, nil, nil, nil, "ReferenceSellQuantity")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reserved_2_to_8 = ProtoField.new("Reserved 2 To 8", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.reserved2to8", ftypes.UINT8, nil, base.DEC, 0xFE, "7 reserved bits")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.retail_present_on_order = ProtoField.new("Retail Present On Order", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.retailpresentonorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "RetailPresentOnOrder")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.round_lot = ProtoField.new("Round Lot", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.roundlot", ftypes.UINT32, nil, nil, nil, "RoundLot")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_1 = ProtoField.new("Sale Condition 1", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.salecondition1", ftypes.STRING, nil, nil, nil, "SaleCondition1")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_2 = ProtoField.new("Sale Condition 2", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.salecondition2", ftypes.STRING, nil, nil, nil, "SaleCondition2")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_3 = ProtoField.new("Sale Condition 3", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.salecondition3", ftypes.STRING, nil, nil, nil, "SaleCondition3")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_4 = ProtoField.new("Sale Condition 4", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.salecondition4", ftypes.STRING, nil, nil, nil, "SaleCondition4")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.schema_id = ProtoField.new("Schema Id", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.schemaid", ftypes.UINT8, nil, nil, nil, "The identifier of a message schema")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_id = ProtoField.new("Security Id", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.securityid", ftypes.UINT16, nil, nil, nil, "SecurityID")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_trading_status = ProtoField.new("Security Trading Status", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.securitytradingstatus", ftypes.STRING, nil, nil, nil, "SecurityTradingStatus")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_trading_status_reason = ProtoField.new("Security Trading Status Reason", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.securitytradingstatusreason", ftypes.STRING, nil, nil, nil, "SecurityTradingStatusReason")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sequence_number = ProtoField.new("Sequence Number", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.sequencenumber", ftypes.UINT64)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sequenced_message = ProtoField.new("Sequenced Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.sequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Udp Sequenced Message")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.session_id = ProtoField.new("Session Id", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.sessionid", ftypes.UINT64, nil, nil, nil, "session identifier")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.short_sale_restriction = ProtoField.new("Short Sale Restriction", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.shortsalerestriction", ftypes.UINT8, nil, nil, nil, "ShortSaleRestriction")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.side = ProtoField.new("Side", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.side", ftypes.STRING)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.symbol = ProtoField.new("Symbol", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.symbol", ftypes.STRING)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.symbol_sfx = ProtoField.new("Symbol Sfx", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.symbolsfx", ftypes.STRING, nil, nil, nil, "SymbolSfx")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.template_id = ProtoField.new("Template Id", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.templateid", ftypes.UINT8, nil, nil, nil, "T8 Identifier of the message template")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.tie_breaker_price = ProtoField.new("Tie Breaker Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.tiebreakerprice", ftypes.DOUBLE, nil, nil, nil, "TieBreakerPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.timestamp_utc = ProtoField.new("Timestamp", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.timestamp = ProtoField.new("Timestamp", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trade_id = ProtoField.new("Trade Id", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.tradeid", ftypes.UINT64, nil, nil, nil, "TradeId")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trading_session = ProtoField.new("Trading Session", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.tradingsession", ftypes.STRING, nil, nil, nil, "TradingSession")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.upper_collar_price = ProtoField.new("Upper Collar Price", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.uppercollarprice", ftypes.DOUBLE, nil, nil, nil, "UpperCollarPrice")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.version = ProtoField.new("Version", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.version", ftypes.UINT16, nil, nil, nil, "The version number of the message schema that was used to encode a message")

-- Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Framing
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.common_header = ProtoField.new("Common Header", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.commonheader", ftypes.STRING, nil, nil, nil, "Memx Udp Common Header")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.packet = ProtoField.new("Packet", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.packet", ftypes.STRING, nil, nil, nil, "Memx Udp Packet")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sbe_header = ProtoField.new("Sbe Header", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.sbeheader", ftypes.STRING)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sbe_message = ProtoField.new("Sbe Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.sbemessage", ftypes.STRING)

-- Ltse LtseEquities MemoirDepthFeed 2.0.a Application Messages
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_status_message = ProtoField.new("Auction Status Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.auctionstatusmessage", ftypes.STRING, nil, nil, nil, "AuctionStatusMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.auctiontrademessage", ftypes.STRING, nil, nil, nil, "AuctionTradeMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.broken_auction_trade_message = ProtoField.new("Broken Auction Trade Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.brokenauctiontrademessage", ftypes.STRING, nil, nil, nil, "BrokenAuctionTradeMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.brokentrademessage", ftypes.STRING, nil, nil, nil, "BrokenTradeMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.clear_book_message = ProtoField.new("Clear Book Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.clearbookmessage", ftypes.STRING, nil, nil, nil, "ClearBookMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_auction_trade_message = ProtoField.new("Corrected Auction Trade Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedauctiontrademessage", ftypes.STRING, nil, nil, nil, "CorrectedAuctionTradeMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_trade_message = ProtoField.new("Corrected Trade Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.correctedtrademessage", ftypes.STRING, nil, nil, nil, "CorrectedTradeMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.instrument_directory_message = ProtoField.new("Instrument Directory Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.instrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "InstrumentDirectoryMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_added_message = ProtoField.new("Order Added Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.orderaddedmessage", ftypes.STRING, nil, nil, nil, "OrderAddedMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "OrderDeletedMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_executed_message = ProtoField.new("Order Executed Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "OrderExecutedMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_reduced_message = ProtoField.new("Order Reduced Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.orderreducedmessage", ftypes.STRING, nil, nil, nil, "OrderReducedMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reg_sho_restriction_message = ProtoField.new("Reg Sho Restriction Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.regshorestrictionmessage", ftypes.STRING, nil, nil, nil, "RegSHORestrictionMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_trading_status_message = ProtoField.new("Security Trading Status Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.securitytradingstatusmessage", ftypes.STRING, nil, nil, nil, "SecurityTradingStatusMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.snapshot_complete_message = ProtoField.new("Snapshot Complete Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.snapshotcompletemessage", ftypes.STRING, nil, nil, nil, "SnapshotCompleteMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trade_message = ProtoField.new("Trade Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.trademessage", ftypes.STRING, nil, nil, nil, "TradeMessage")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trading_session_status_message = ProtoField.new("Trading Session Status Message", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.tradingsessionstatusmessage", ftypes.STRING, nil, nil, nil, "TradingSessionStatusMessage")

-- Ltse LtseEquities MemoirDepthFeed 2.0.a Session Messages
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.heartbeat = ProtoField.new("Heartbeat", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.heartbeat", ftypes.BYTES, nil, nil, nil, "Memx Udp heartbeat: the session is alive and no sequenced message follows the header")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.session_shutdown = ProtoField.new("Session Shutdown", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.sessionshutdown", ftypes.BYTES, nil, nil, nil, "Memx Udp session shutdown: no further sequenced message will be sent for this session id")

-- Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Generated Fields
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_index = ProtoField.new("Message Index", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.messageindex", ftypes.UINT16)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.undecoded = ProtoExpert.new("ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.trailing_bytes = ProtoExpert.new("ltse.ltseequities.memoirdepthfeed.sbe.v2.0.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.indexes = true
show.sequences = true

-- Register Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Show Options
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_application_messages then
    show.application_messages = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_application_messages
  end
  if show.headers ~= omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_headers then
    show.headers = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_headers
  end
  if show.structs ~= omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_structs then
    show.structs = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_structs
  end
  if show.indexes ~= omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_indexes then
    show.indexes = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_indexes
  end
  if show.sequences ~= omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_sequences then
    show.sequences = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.show_sequences
  end
  if ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp_format ~= omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.timestamp_format then
    ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp_format = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.prefs.timestamp_format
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
-- Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- As Of Sequence Number

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number = {}

-- Size: As Of Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.size = 8

-- Parse: As Of Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.parse = TvbRange.uint64

-- Display: As Of Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.display = function(value)
  return "As Of Sequence Number: "..value
end

-- Dissect: As Of Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.as_of_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id = {}

-- Size: Auction Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.size = 8

-- Parse: Auction Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.parse = TvbRange.uint64

-- Display: Auction Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price = {}

-- Size: Auction Only Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.size = 8

-- Parse: Auction Only Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.parse = TvbRange.int64

-- Display: Auction Only Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Only Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price = {}

-- Size: Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.size = 8

-- Parse: Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.parse = TvbRange.int64

-- Display: Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.display = function(value)
  return "Auction Price: "..value
end

-- Translate: Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity = {}

-- Size: Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.size = 8

-- Parse: Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.parse = TvbRange.uint64

-- Display: Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.display = function(value)
  return "Auction Quantity: "..value
end

-- Dissect: Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type = {}

-- Size: Auction Type
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.size = 1

-- Display: Auction Type
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == " " then
    return "Auction Type: Unknown (<whitespace>)"
  end
  if value == "O" then
    return "Auction Type: Opening (O)"
  end
  if value == "C" then
    return "Auction Type: Closing (C)"
  end
  if value == "H" then
    return "Auction Type: Halt (H)"
  end
  if value == "I" then
    return "Auction Type: Ipo (I)"
  end
  if value == "P" then
    return "Auction Type: Pause (P)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Memx Udp Block length

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length = {}

-- Size: Block Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.size = 2

-- Parse: Block Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.parse = TvbRange.uint

-- Display: Block Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Auction Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price = {}

-- Size: Corrected Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.size = 8

-- Parse: Corrected Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.parse = TvbRange.int64

-- Display: Corrected Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.display = function(value)
  return "Corrected Auction Price: "..value
end

-- Translate: Corrected Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_auction_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Auction Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity = {}

-- Size: Corrected Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.size = 8

-- Parse: Corrected Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.parse = TvbRange.uint64

-- Display: Corrected Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.display = function(value)
  return "Corrected Auction Quantity: "..value
end

-- Dissect: Corrected Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_auction_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price = {}

-- Size: Corrected Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.size = 8

-- Parse: Corrected Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.parse = TvbRange.int64

-- Display: Corrected Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.display = function(value)
  return "Corrected Price: "..value
end

-- Translate: Corrected Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity = {}

-- Size: Corrected Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.size = 4

-- Parse: Corrected Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.parse = TvbRange.uint

-- Display: Corrected Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.display = function(value)
  return "Corrected Quantity: "..value
end

-- Dissect: Corrected Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sale Condition 1

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1 = {}

-- Size: Corrected Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1.size = 1

-- Display: Corrected Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Corrected Sale Condition 1: No Value"
  end

  if value == "@" then
    return "Corrected Sale Condition 1: Regular Trade (@)"
  end

  return "Corrected Sale Condition 1: Unknown("..value..")"
end

-- Dissect: Corrected Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sale Condition 2

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2 = {}

-- Size: Corrected Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2.size = 1

-- Display: Corrected Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Corrected Sale Condition 2: No Value"
  end

  if value == "O" then
    return "Corrected Sale Condition 2: Market Center Opening Trade (O)"
  end
  if value == "5" then
    return "Corrected Sale Condition 2: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Corrected Sale Condition 2: Market Center Closing Trade (6)"
  end
  if value == " " then
    return "Corrected Sale Condition 2: Not Applicable (<whitespace>)"
  end

  return "Corrected Sale Condition 2: Unknown("..value..")"
end

-- Dissect: Corrected Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sale Condition 3

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3 = {}

-- Size: Corrected Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3.size = 1

-- Display: Corrected Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Corrected Sale Condition 3: No Value"
  end

  if value == "T" then
    return "Corrected Sale Condition 3: Form T (T)"
  end
  if value == " " then
    return "Corrected Sale Condition 3: Not Applicable (<whitespace>)"
  end

  return "Corrected Sale Condition 3: Unknown("..value..")"
end

-- Dissect: Corrected Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sale Condition 4

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4 = {}

-- Size: Corrected Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4.size = 1

-- Display: Corrected Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Corrected Sale Condition 4: No Value"
  end

  if value == "H" then
    return "Corrected Sale Condition 4: Price Variation (H)"
  end
  if value == "I" then
    return "Corrected Sale Condition 4: Odd Lot (I)"
  end
  if value == "X" then
    return "Corrected Sale Condition 4: Auction Trade (X)"
  end
  if value == " " then
    return "Corrected Sale Condition 4: Not Applicable (<whitespace>)"
  end

  return "Corrected Sale Condition 4: Unknown("..value..")"
end

-- Dissect: Corrected Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_sale_condition_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason = {}

-- Size: Halt Reason
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.size = 1

-- Parse: Halt Reason
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.parse = TvbRange.uint

-- Display: Halt Reason
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.labels = {
  [0] = "Halt Reason: Unknown (0)",
  [1] = "Halt Reason: Admin (1)",
  [2] = "Halt Reason: Additional Info Requested (2)",
  [3] = "Halt Reason: Regulatory Concern (3)",
  [4] = "Halt Reason: News Released (4)",
  [5] = "Halt Reason: Merger Effective (5)",
  [6] = "Halt Reason: Etf Component Prices Not Available (6)",
  [7] = "Halt Reason: Order Imbalance (7)",
  [8] = "Halt Reason: Luld Trading Pause (8)",
  [9] = "Halt Reason: Corporate Action (9)",
  [10] = "Halt Reason: New Security Offering (10)",
  [11] = "Halt Reason: News Pending (11)",
  [12] = "Halt Reason: Intraday Indicative Value Not Available (12)",
  [13] = "Halt Reason: Operational (13)",
  [14] = "Halt Reason: Sub Penny Trading (14)",
  [15] = "Halt Reason: Market Wide Circuit Breaker Level 1 (15)",
  [16] = "Halt Reason: Market Wide Circuit Breaker Level 2 (16)",
  [17] = "Halt Reason: Market Wide Circuit Breaker Level 3 (17)",
}

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.display = function(value)
  return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.labels[value] or "Halt Reason: Unknown("..value..")"
end

-- Dissect: Halt Reason
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Header Length: Total bytes in this header

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length = {}

-- Size: Header Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.size = 1

-- Parse: Header Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.parse = TvbRange.uint

-- Display: Header Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.display = function(value)
  return "Header Length: "..value
end

-- Dissect: Header Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.header_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price = {}

-- Size: Indicative Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.size = 8

-- Parse: Indicative Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.parse = TvbRange.int64

-- Display: Indicative Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Indicative Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Test Symbol

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol = {}

-- Size: Is Test Symbol
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.size = 1

-- Parse: Is Test Symbol
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.parse = TvbRange.uint

-- Display: Is Test Symbol
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.labels = {
  [0] = "Is Test Symbol: False (0)",
  [1] = "Is Test Symbol: True (1)",
}

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.display = function(value)
  return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.labels[value] or "Is Test Symbol: Unknown("..value..")"
end

-- Dissect: Is Test Symbol
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.is_test_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Collar Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price = {}

-- Size: Lower Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.size = 8

-- Parse: Lower Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.parse = TvbRange.int64

-- Display: Lower Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.display = function(value)
  return "Lower Collar Price: "..value
end

-- Translate: Lower Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Lower Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.lower_collar_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in this packet

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count = {}

-- Size: Message Count
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.size = 2

-- Parse: Message Count
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.parse = TvbRange.uint

-- Display: Message Count
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Number of bytes in the following message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length = {}

-- Size: Message Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.size = 2

-- Parse: Message Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.parse = TvbRange.uint

-- Display: Message Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Memx Udp Message Type

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type = {}

-- Size: Message Type
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.size = 1

-- Parse: Message Type
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.parse = TvbRange.uint

-- Display: Message Type
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.labels = {
  [0] = "Message Type: Heartbeat Message (0)",
  [1] = "Message Type: Session Shutdown Message (1)",
  [2] = "Message Type: Sequenced Message (2)",
}

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.display = function(value)
  return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions = {}

-- Size: Number Of Extensions
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.size = 4

-- Parse: Number Of Extensions
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id = {}

-- Size: Order Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.size = 8

-- Parse: Order Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.parse = TvbRange.uint64

-- Display: Order Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Auction Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price = {}

-- Size: Original Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.size = 8

-- Parse: Original Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.parse = TvbRange.int64

-- Display: Original Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.display = function(value)
  return "Original Auction Price: "..value
end

-- Translate: Original Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Auction Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_auction_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Auction Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity = {}

-- Size: Original Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.size = 8

-- Parse: Original Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.parse = TvbRange.uint64

-- Display: Original Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.display = function(value)
  return "Original Auction Quantity: "..value
end

-- Dissect: Original Auction Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_auction_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price = {}

-- Size: Original Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.size = 8

-- Parse: Original Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.parse = TvbRange.int64

-- Display: Original Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.display = function(value)
  return "Original Price: "..value
end

-- Translate: Original Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity = {}

-- Size: Original Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.size = 4

-- Parse: Original Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.parse = TvbRange.uint

-- Display: Original Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.display = function(value)
  return "Original Quantity: "..value
end

-- Dissect: Original Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sale Condition 1

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1 = {}

-- Size: Original Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1.size = 1

-- Display: Original Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Original Sale Condition 1: No Value"
  end

  if value == "@" then
    return "Original Sale Condition 1: Regular Trade (@)"
  end

  return "Original Sale Condition 1: Unknown("..value..")"
end

-- Dissect: Original Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sale Condition 2

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2 = {}

-- Size: Original Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2.size = 1

-- Display: Original Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Original Sale Condition 2: No Value"
  end

  if value == "O" then
    return "Original Sale Condition 2: Market Center Opening Trade (O)"
  end
  if value == "5" then
    return "Original Sale Condition 2: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Original Sale Condition 2: Market Center Closing Trade (6)"
  end
  if value == " " then
    return "Original Sale Condition 2: Not Applicable (<whitespace>)"
  end

  return "Original Sale Condition 2: Unknown("..value..")"
end

-- Dissect: Original Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sale Condition 3

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3 = {}

-- Size: Original Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3.size = 1

-- Display: Original Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Original Sale Condition 3: No Value"
  end

  if value == "T" then
    return "Original Sale Condition 3: Form T (T)"
  end
  if value == " " then
    return "Original Sale Condition 3: Not Applicable (<whitespace>)"
  end

  return "Original Sale Condition 3: Unknown("..value..")"
end

-- Dissect: Original Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sale Condition 4

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4 = {}

-- Size: Original Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4.size = 1

-- Display: Original Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Original Sale Condition 4: No Value"
  end

  if value == "H" then
    return "Original Sale Condition 4: Price Variation (H)"
  end
  if value == "I" then
    return "Original Sale Condition 4: Odd Lot (I)"
  end
  if value == "X" then
    return "Original Sale Condition 4: Auction Trade (X)"
  end
  if value == " " then
    return "Original Sale Condition 4: Not Applicable (<whitespace>)"
  end

  return "Original Sale Condition 4: Unknown("..value..")"
end

-- Dissect: Original Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.original_sale_condition_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price = {}

-- Size: Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.size = 8

-- Parse: Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.parse = TvbRange.int64

-- Display: Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity = {}

-- Size: Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.size = 4

-- Parse: Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.parse = TvbRange.uint

-- Display: Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Buy Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity = {}

-- Size: Reference Buy Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.size = 8

-- Parse: Reference Buy Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.parse = TvbRange.uint64

-- Display: Reference Buy Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.display = function(value)
  return "Reference Buy Quantity: "..value
end

-- Dissect: Reference Buy Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reference_buy_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price = {}

-- Size: Reference Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.size = 8

-- Parse: Reference Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.parse = TvbRange.int64

-- Display: Reference Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Reference Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Sell Quantity

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity = {}

-- Size: Reference Sell Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.size = 8

-- Parse: Reference Sell Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.parse = TvbRange.uint64

-- Display: Reference Sell Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.display = function(value)
  return "Reference Sell Quantity: "..value
end

-- Dissect: Reference Sell Quantity
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reference_sell_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot = {}

-- Size: Round Lot
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.size = 4

-- Parse: Round Lot
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.parse = TvbRange.uint

-- Display: Round Lot
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.display = function(value)
  return "Round Lot: "..value
end

-- Dissect: Round Lot
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.round_lot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition 1

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1 = {}

-- Size: Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1.size = 1

-- Display: Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sale Condition 1: No Value"
  end

  if value == "@" then
    return "Sale Condition 1: Regular Trade (@)"
  end

  return "Sale Condition 1: Unknown("..value..")"
end

-- Dissect: Sale Condition 1
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition 2

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2 = {}

-- Size: Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2.size = 1

-- Display: Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sale Condition 2: No Value"
  end

  if value == "O" then
    return "Sale Condition 2: Market Center Opening Trade (O)"
  end
  if value == "5" then
    return "Sale Condition 2: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Sale Condition 2: Market Center Closing Trade (6)"
  end
  if value == " " then
    return "Sale Condition 2: Not Applicable (<whitespace>)"
  end

  return "Sale Condition 2: Unknown("..value..")"
end

-- Dissect: Sale Condition 2
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition 3

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3 = {}

-- Size: Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3.size = 1

-- Display: Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sale Condition 3: No Value"
  end

  if value == "T" then
    return "Sale Condition 3: Form T (T)"
  end
  if value == " " then
    return "Sale Condition 3: Not Applicable (<whitespace>)"
  end

  return "Sale Condition 3: Unknown("..value..")"
end

-- Dissect: Sale Condition 3
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition 4

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4 = {}

-- Size: Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4.size = 1

-- Display: Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sale Condition 4: No Value"
  end

  if value == "H" then
    return "Sale Condition 4: Price Variation (H)"
  end
  if value == "I" then
    return "Sale Condition 4: Odd Lot (I)"
  end
  if value == "X" then
    return "Sale Condition 4: Auction Trade (X)"
  end
  if value == " " then
    return "Sale Condition 4: Not Applicable (<whitespace>)"
  end

  return "Sale Condition 4: Unknown("..value..")"
end

-- Dissect: Sale Condition 4
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sale_condition_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: The identifier of a message schema

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id = {}

-- Size: Schema Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.size = 1

-- Parse: Schema Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.parse = TvbRange.uint

-- Display: Schema Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.display = function(value)
  if value == 2 then
    return "Schema Id: Com Memx Us Equities Memoir Depth Sbe V2 (2)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id = {}

-- Size: Security Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size = 2

-- Parse: Security Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.parse = TvbRange.uint

-- Display: Security Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status = {}

-- Size: Security Trading Status
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status.size = 1

-- Display: Security Trading Status
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Trading Status: No Value"
  end

  if value == "H" then
    return "Security Trading Status: Halted (H)"
  end
  if value == "P" then
    return "Security Trading Status: Paused (P)"
  end
  if value == "Q" then
    return "Security Trading Status: Quoting (Q)"
  end
  if value == "T" then
    return "Security Trading Status: Trading (T)"
  end

  return "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status Reason

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason = {}

-- Size: Security Trading Status Reason
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason.size = 1

-- Display: Security Trading Status Reason
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Trading Status Reason: No Value"
  end

  if value == "X" then
    return "Security Trading Status Reason: None (X)"
  end
  if value == "R" then
    return "Security Trading Status Reason: Regulatory (R)"
  end
  if value == "A" then
    return "Security Trading Status Reason: Administrative (A)"
  end

  return "Security Trading Status Reason: Unknown("..value..")"
end

-- Dissect: Security Trading Status Reason
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_trading_status_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number = {}

-- Size: Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.size = 8

-- Parse: Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: session identifier

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id = {}

-- Size: Session Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.size = 8

-- Parse: Session Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.parse = TvbRange.uint64

-- Display: Session Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction = {}

-- Size: Short Sale Restriction
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.size = 1

-- Parse: Short Sale Restriction
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.parse = TvbRange.uint

-- Display: Short Sale Restriction
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.labels = {
  [0] = "Short Sale Restriction: False (0)",
  [1] = "Short Sale Restriction: True (1)",
}

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.display = function(value)
  return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.labels[value] or "Short Sale Restriction: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.short_sale_restriction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side = {}

-- Size: Side
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side.size = 1

-- Display: Side
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side.display = function(value)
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
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol = {}

-- Size: Symbol
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol.size = 6

-- Display: Symbol
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol.size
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

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Sfx

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx = {}

-- Size: Symbol Sfx
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx.size = 6

-- Display: Symbol Sfx
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol Sfx: No Value"
  end

  return "Symbol Sfx: "..value
end

-- Dissect: Symbol Sfx
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx.size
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

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.symbol_sfx, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: T8 Identifier of the message template

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id = {}

-- Size: Template Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.size = 1

-- Parse: Template Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.parse = TvbRange.uint

-- Display: Template Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.labels = {
  [1] = "Template Id: Instrument Directory Message (1)",
  [2] = "Template Id: Reg Sho Restriction Message (2)",
  [3] = "Template Id: Security Trading Status Message (3)",
  [5] = "Template Id: Trading Session Status Message (5)",
  [10] = "Template Id: Order Added Message (10)",
  [11] = "Template Id: Order Deleted Message (11)",
  [12] = "Template Id: Order Reduced Message (12)",
  [13] = "Template Id: Order Executed Message (13)",
  [14] = "Template Id: Trade Message (14)",
  [15] = "Template Id: Broken Trade Message (15)",
  [16] = "Template Id: Corrected Trade Message (16)",
  [18] = "Template Id: Clear Book Message (18)",
  [19] = "Template Id: Auction Status Message (19)",
  [20] = "Template Id: Auction Trade Message (20)",
  [21] = "Template Id: Broken Auction Trade Message (21)",
  [22] = "Template Id: Corrected Auction Trade Message (22)",
  [100] = "Template Id: Snapshot Complete Message (100)",
}

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.display = function(value)
  return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tie Breaker Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price = {}

-- Size: Tie Breaker Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.size = 8

-- Parse: Tie Breaker Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.parse = TvbRange.int64

-- Display: Tie Breaker Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.display = function(value)
  return "Tie Breaker Price: "..value
end

-- Translate: Tie Breaker Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Tie Breaker Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.tie_breaker_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp = {}

-- Size: Timestamp
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size = 8

-- Parse: Timestamp
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.parse = TvbRange.uint64

-- Dissect: Timestamp
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.timestamp
  if ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp_format == 3 then field = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id = {}

-- Size: Trade Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size = 8

-- Parse: Trade Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.parse = TvbRange.uint64

-- Display: Trade Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session = {}

-- Size: Trading Session
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session.size = 1

-- Display: Trading Session
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Session: No Value"
  end

  if value == "0" then
    return "Trading Session: Overnight (0)"
  end
  if value == "1" then
    return "Trading Session: Opening (1)"
  end
  if value == "2" then
    return "Trading Session: Trading (2)"
  end
  if value == "3" then
    return "Trading Session: Post Trading (3)"
  end
  if value == "4" then
    return "Trading Session: Closed (4)"
  end

  return "Trading Session: Unknown("..value..")"
end

-- Dissect: Trading Session
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trading_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Collar Price

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price = {}

-- Size: Upper Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.size = 8

-- Parse: Upper Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.parse = TvbRange.int64

-- Display: Upper Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.display = function(value)
  return "Upper Collar Price: "..value
end

-- Translate: Upper Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Upper Collar Price
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.size
  local range = buffer(offset, length)
  local raw = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.parse(range)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.translate(raw)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.upper_collar_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: The version number of the message schema that was used to encode a message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version = {}

-- Size: Version
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.size = 2

-- Parse: Version
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.parse = TvbRange.uint

-- Display: Version
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.display = function(value)
  if value == 512 then
    return "Version: 512"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.dissect = function(buffer, offset, packet, parent)
  local length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.size
  local range = buffer(offset, length)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Snapshot Complete Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message = {}

-- Size: Snapshot Complete Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.size

-- Display: Snapshot Complete Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Complete Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- As Of Sequence Number: uint64
  index, as_of_sequence_number = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.as_of_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Complete Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.snapshot_complete_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Auction Trade Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message = {}

-- Size: Corrected Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4.size

-- Display: Corrected Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corrected Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Auction Id: uint64
  index, auction_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect(buffer, index, packet, parent)

  -- Original Auction Quantity: uint64
  index, original_auction_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.dissect(buffer, index, packet, parent)

  -- Original Auction Price: Price
  index, original_auction_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.dissect(buffer, index, packet, parent)

  -- Original Sale Condition 1: SCSettlementType
  index, original_sale_condition_1 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_1.dissect(buffer, index, packet, parent)

  -- Original Sale Condition 2: SCTradeThroughExemptionType
  index, original_sale_condition_2 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_2.dissect(buffer, index, packet, parent)

  -- Original Sale Condition 3: SCExtendedHoursOrSoldType
  index, original_sale_condition_3 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_3.dissect(buffer, index, packet, parent)

  -- Original Sale Condition 4: SCSROTradeDetailType
  index, original_sale_condition_4 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_sale_condition_4.dissect(buffer, index, packet, parent)

  -- Corrected Auction Quantity: uint64
  index, corrected_auction_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_quantity.dissect(buffer, index, packet, parent)

  -- Corrected Auction Price: Price
  index, corrected_auction_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_price.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition 1: SCSettlementType
  index, corrected_sale_condition_1 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_1.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition 2: SCTradeThroughExemptionType
  index, corrected_sale_condition_2 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_2.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition 3: SCExtendedHoursOrSoldType
  index, corrected_sale_condition_3 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_3.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition 4: SCSROTradeDetailType
  index, corrected_sale_condition_4 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_sale_condition_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corrected Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_auction_trade_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Auction Trade Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message = {}

-- Size: Broken Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.size

-- Display: Broken Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Auction Id: uint64
  index, auction_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect(buffer, index, packet, parent)

  -- Original Auction Quantity: uint64
  index, original_auction_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_quantity.dissect(buffer, index, packet, parent)

  -- Original Auction Price: Price
  index, original_auction_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_auction_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.broken_auction_trade_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message = {}

-- Size: Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4.size

-- Display: Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Auction Id: uint64
  index, auction_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: AuctionType
  index, auction_type = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Quantity: uint64
  index, auction_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: Price
  index, auction_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_price.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect(buffer, index, packet, parent)

  -- Sale Condition 1: SCSettlementType
  index, sale_condition_1 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_1.dissect(buffer, index, packet, parent)

  -- Sale Condition 2: SCTradeThroughExemptionType
  index, sale_condition_2 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_2.dissect(buffer, index, packet, parent)

  -- Sale Condition 3: SCExtendedHoursOrSoldType
  index, sale_condition_3 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_3.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: SCSROTradeDetailType
  index, sale_condition_4 = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sale_condition_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_trade_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Status Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message = {}

-- Size: Auction Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.size

-- Display: Auction Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Auction Id: uint64
  index, auction_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: AuctionType
  index, auction_type = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_type.dissect(buffer, index, packet, parent)

  -- Tie Breaker Price: Price
  index, tie_breaker_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.tie_breaker_price.dissect(buffer, index, packet, parent)

  -- Lower Collar Price: Price
  index, lower_collar_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.lower_collar_price.dissect(buffer, index, packet, parent)

  -- Upper Collar Price: Price
  index, upper_collar_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.upper_collar_price.dissect(buffer, index, packet, parent)

  -- Reference Price: Price
  index, reference_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_price.dissect(buffer, index, packet, parent)

  -- Reference Buy Quantity: uint64
  index, reference_buy_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_buy_quantity.dissect(buffer, index, packet, parent)

  -- Reference Sell Quantity: uint64
  index, reference_sell_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reference_sell_quantity.dissect(buffer, index, packet, parent)

  -- Indicative Price: Price
  index, indicative_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Price
  index, auction_only_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_only_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: uint32
  index, number_of_extensions = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.number_of_extensions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.auction_status_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Clear Book Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message = {}

-- Size: Clear Book Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size

-- Display: Clear Book Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clear Book Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clear Book Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.clear_book_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Trade Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message = {}

-- Size: Corrected Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.size

-- Display: Corrected Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corrected Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect(buffer, index, packet, parent)

  -- Original Quantity: uint32
  index, original_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.dissect(buffer, index, packet, parent)

  -- Original Price: Price
  index, original_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.dissect(buffer, index, packet, parent)

  -- Corrected Quantity: uint32
  index, corrected_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_quantity.dissect(buffer, index, packet, parent)

  -- Corrected Price: Price
  index, corrected_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corrected Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.corrected_trade_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message = {}

-- Size: Broken Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.size

-- Display: Broken Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect(buffer, index, packet, parent)

  -- Original Quantity: uint32
  index, original_quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_quantity.dissect(buffer, index, packet, parent)

  -- Original Price: Price
  index, original_price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.original_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.broken_trade_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message = {}

-- Size: Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.size

-- Display: Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trade_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message = {}

-- Size: Order Executed Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.size

-- Display: Order Executed Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.dissect(buffer, index, packet, parent)

  -- Trade Id: uint64
  index, trade_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_id.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_executed_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Reduced Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message = {}

-- Size: Order Reduced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.size

-- Display: Order Reduced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Reduced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Reduced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_reduced_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message = {}

-- Size: Order Deleted Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.size

-- Display: Order Deleted Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_deleted_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Flags: OrderFlagsType bit set

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags = {}

-- Size: Order Flags
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.size = 1

-- Parse: Order Flags
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.parse = TvbRange.le_uint

-- Display: Order Flags
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Retail Present On Order flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Retail Present On Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Flags
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.bits = function(range, value, packet, parent)

  -- Retail Present On Order: 1 Bit
  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.retail_present_on_order, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reserved_2_to_8, range, value)
end

-- Dissect: Order Flags
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.dissect = function(buffer, offset, packet, parent)
  local size = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.size
  local range = buffer(offset, size)
  local value = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.parse(range)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_flags, range, display)

  if show.structs then
    ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Added Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message = {}

-- Size: Order Added Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.size

-- Display: Order Added Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.side.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.price.dissect(buffer, index, packet, parent)

  -- Order Flags: Struct of 2 fields
  index, order_flags = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.order_added_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Session Status Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message = {}

-- Size: Trading Session Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session.size

-- Display: Trading Session Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Trading Session: TradingSessionType
  index, trading_session = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.trading_session_status_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Trading Status Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message = {}

-- Size: Security Trading Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.size

-- Display: Security Trading Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Trading Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Security Trading Status: SecurityTradingStatusType
  index, security_trading_status = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status.dissect(buffer, index, packet, parent)

  -- Security Trading Status Reason: SecurityTradingStatusReasonType
  index, security_trading_status_reason = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_reason.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReasonType
  index, halt_reason = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Trading Status Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.security_trading_status_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Restriction Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message = {}

-- Size: Reg Sho Restriction Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.size

-- Display: Reg Sho Restriction Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Restriction Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction: BooleanType
  index, short_sale_restriction = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.short_sale_restriction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Restriction Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.reg_sho_restriction_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Directory Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message = {}

-- Size: Instrument Directory Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.size

-- Display: Instrument Directory Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Directory Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: UTCTimestampNanos
  index, timestamp = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Security Id: uint16
  index, security_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_id.dissect(buffer, index, packet, parent)

  -- Symbol: InstrumentDirectorySymbol
  index, symbol = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: InstrumentDirectorySymbolSfx
  index, symbol_sfx = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Round Lot: uint32
  index, round_lot = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.round_lot.dissect(buffer, index, packet, parent)

  -- Is Test Symbol: BooleanType
  index, is_test_symbol = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.is_test_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Directory Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.instrument_directory_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.payload = {}

-- Dispatch: Payload
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.payload.dispatch = {
  [1] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.instrument_directory_message.dissect,
  [2] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.reg_sho_restriction_message.dissect,
  [3] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.security_trading_status_message.dissect,
  [5] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trading_session_status_message.dissect,
  [10] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_added_message.dissect,
  [11] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_deleted_message.dissect,
  [12] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_reduced_message.dissect,
  [13] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.order_executed_message.dissect,
  [14] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.trade_message.dissect,
  [15] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_trade_message.dissect,
  [16] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_trade_message.dissect,
  [18] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.clear_book_message.dissect,
  [19] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_status_message.dissect,
  [20] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.auction_trade_message.dissect,
  [21] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.broken_auction_trade_message.dissect,
  [22] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.corrected_auction_trade_message.dissect,
  [100] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.snapshot_complete_message.dissect,
}

-- Dissect: Payload
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sbe Header

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header = {}

-- Size: Sbe Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.size

-- Display: Sbe Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: 2 Byte Unsigned Fixed Width Integer
  index, block_length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 1 Byte Unsigned Fixed Width Integer Enum with 17 values
  index, template_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 1 Byte Unsigned Fixed Width Integer Static
  index, schema_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer Static
  index, version = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sbe_header, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message = {}

-- Display: Sbe Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message.fields = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 4, 1):uint()

  -- Payload: Runtime Type with 17 branches
  index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Sbe Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message.dissect = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset + size_of_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_sbe_message)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Message: Memx Udp Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message = {}

-- Display: Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message_sequence_number, UInt64.new(ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_length.dissect(buffer, index, packet, parent)

  -- Dependency element: Block Length
  local block_length = buffer(index, 2):uint()

  -- Runtime Size Of: Sbe Message
  local size_of_sbe_message = block_length + 6

  -- Sbe Message: Struct of 2 fields
  index, sbe_message = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sbe_message.dissect(buffer, index, packet, parent, size_of_sbe_message)

  return index
end

-- Dissect: Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sequenced Message: Memx Udp Sequenced Message

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message = {}

-- Calculate size of: Sequenced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.size

  -- Parse runtime size of: Message
  local message_length = buffer(offset + index - 0, 2):uint()
  index = index + message_length + 2

  return index
end

-- Display: Sequenced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_count.dissect(buffer, index, packet, parent)

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    index, message = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message.dissect(buffer, index, packet, parent, size_of_message, message_index)
  end

  return index
end

-- Dissect: Sequenced Message
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.sequenced_message, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Shutdown: Memx Udp session shutdown: no further sequenced message will be sent for this
-- session id

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_shutdown = {}

-- Display: Session Shutdown
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_shutdown.display = function(packet, parent, length)
  return "Session Shutdown"
end


-- Dissect: Session Shutdown
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_shutdown.dissect = function(buffer, offset, packet, parent)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_shutdown.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Memx Udp heartbeat: the session is alive and no sequenced message follows the header

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.heartbeat = {}

-- Display: Heartbeat
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequenced Messages: Branch

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_messages = {}

-- Dispatch: Sequenced Messages
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_messages.dispatch = {
  [0] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.heartbeat.dissect,
  [1] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_shutdown.dissect,
  [2] = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_message.dissect,
}

-- Dissect: Sequenced Messages
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_messages.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_messages.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Common Header: Memx Udp Common Header

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header = {}

-- Size: Common Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.size =
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.size + 
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.size

-- Display: Common Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Common Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, message_type = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.message_type.dissect(buffer, index, packet, parent)

  -- Header Length: 1 Byte Unsigned Fixed Width Integer
  index, header_length = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.header_length.dissect(buffer, index, packet, parent)

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.session_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet_sequence = sequence_number

  return index
end

-- Dissect: Common Header
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.fields.common_header, buffer(offset, 0))
    local index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Memx Udp Packet

ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet = {}

-- Verify required size of Udp packet
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet.requiredsize = function(buffer)
  return buffer:len() >= ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.size
end

-- Dissect Packet
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 4 fields
  index, common_header = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 18, 1):uint()

  -- Sequenced Messages: Runtime Type with 3 branches
  index = ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.sequenced_messages.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.init()
end

-- Dissector for Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a
function omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a, buffer(), omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.description, "("..buffer:len().." Bytes)")
  return ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local message_type = buffer(0, 1):uint()

  -- Heartbeat
  if message_type == 0 then
    return true
  end

  -- Session Shutdown
  if message_type == 1 then
    return true
  end

  -- Sequenced Message
  if message_type == 2 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a (Udp)
local function omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a
  omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a
omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a:register_heuristic("udp", omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a_udp_heuristic)

-- Register Ltse LtseEquities MemoirDepthFeed Sbe 2.0.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_ltse_ltseequities_memoirdepthfeed_sbe_v2_0_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Long-Term Stock Exchange
--   Version: 2.0.a
--   Date: Tuesday, August 4, 2026
--   Specification: MEMOIR Depth Feed for LTSE-v2.0a.pdf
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
