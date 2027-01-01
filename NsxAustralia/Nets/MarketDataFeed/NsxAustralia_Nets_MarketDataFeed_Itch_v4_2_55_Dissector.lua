-----------------------------------------------------------------------
-- NsxAustralia Nets MarketDataFeed Itch v4.2.55 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Nation Stock Exchange of Australia
--   Version: 4.2.55
--   Publication: Monday, April 6, 2026
--   Model: NsxAustralia.Nets.MarketDataFeed.Itch.v4.2.55
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- NsxAustralia Nets MarketDataFeed Itch 4.2.55 Protocol
local omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55 = Proto("Omi.NsxAustralia.Nets.MarketDataFeed.Itch.v4.2.55", "NsxAustralia Nets MarketDataFeed Itch 4.2.55")

-- Protocol table
local nsxaustralia_nets_marketdatafeed_itch_v4_2_55 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NsxAustralia Nets MarketDataFeed Itch 4.2.55 Fields
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.accepted_session = ProtoField.new("Accepted Session", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.aggressor_firm_id = ProtoField.new("Aggressor Firm Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.aggressorfirmid", ftypes.UINT32, nil, nil, nil, "The unique firm identifier for the aggressor order. Value of 0 indicates no applicable firm.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.asset_type = ProtoField.new("Asset Type", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.assettype", ftypes.STRING, nil, nil, nil, "Asset type code. Blank if not applicable.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.attribute_type = ProtoField.new("Attribute Type", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.attributetype", ftypes.STRING, nil, nil, nil, "Identifies the attribute type being referenced.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.attribute_value = ProtoField.new("Attribute Value", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.attributevalue", ftypes.INT64, nil, nil, nil, "The value that has been set, according to the AttributeType. Decode using the Price Decimals for the orderbook, unless otherwise specified.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_bid = ProtoField.new("Best Bid", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.bestbid", ftypes.INT64, nil, nil, nil, "Current best buy price.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_bid_size = ProtoField.new("Best Bid Size", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.bestbidsize", ftypes.UINT64, nil, nil, nil, "Aggregated quantity at best bid price.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_offer = ProtoField.new("Best Offer", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.bestoffer", ftypes.INT64, nil, nil, nil, "Current best sell price.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_offer_size = ProtoField.new("Best Offer Size", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.bestoffersize", ftypes.UINT64, nil, nil, nil, "Aggregated quantity available at best offer price.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.board = ProtoField.new("Board", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.board", ftypes.STRING, nil, nil, nil, "Identifies the Board this orderbook trades on.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.buy_firm_id = ProtoField.new("Buy Firm Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.buyfirmid", ftypes.UINT32, nil, nil, nil, "Firm ID of buy-side counterparty.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_packet_type = ProtoField.new("Packet Type", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.cross_type = ProtoField.new("Cross Type", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.crosstype", ftypes.STRING, nil, nil, nil, "Auction type identifier. Blank if not applicable.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.currency = ProtoField.new("Currency", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.currency", ftypes.STRING, nil, nil, nil, "Trading currency.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.debug_text = ProtoField.new("Debug Text", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.event_code = ProtoField.new("Event Code", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.eventcode", ftypes.STRING, nil, nil, nil, "Text identifier for the event.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.event_status = ProtoField.new("Event Status", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.eventstatus", ftypes.STRING, nil, nil, nil, "Current status of the event.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.executed_quantity = ProtoField.new("Executed Quantity", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.executedquantity", ftypes.UINT64, nil, nil, nil, "The quantity executed.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.execution_price = ProtoField.new("Execution Price", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.executionprice", ftypes.INT64, nil, nil, nil, "The price at which the execution occurred.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.expiry_utc = ProtoField.new("Expiry", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.expiry.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Expiry/delist date/time in YYYYMMDDHHMMSS format. Zero indicates none.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.expiry = ProtoField.new("Expiry", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.expiry", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Expiry/delist date/time in YYYYMMDDHHMMSS format. Zero indicates none.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.firm_code = ProtoField.new("Firm Code", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.firmcode", ftypes.STRING, nil, nil, nil, "The firm's text identifier.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.firm_id = ProtoField.new("Firm Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.firmid", ftypes.UINT32, nil, nil, nil, "Unique firm identifier.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.group = ProtoField.new("Group", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.group", ftypes.STRING, nil, nil, nil, "Identifies the Board for which this event applies. Left blank if not at Board level.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_orderbook = ProtoField.new("Index Orderbook", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.indexorderbook", ftypes.UINT32, nil, nil, nil, "Unique orderbook identifier for the index.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_value = ProtoField.new("Index Value", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.indexvalue", ftypes.UINT64, nil, nil, nil, "Value for the index, using the price decimals for the orderbook.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.isin = ProtoField.new("Isin", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.isin", ftypes.STRING, nil, nil, nil, "ISIN Code. Left blank if not applicable.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.listing_utc = ProtoField.new("Listing", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.listing.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Listing date/time in YYYYMMDDHHMMSS format. Zero indicates none.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.listing = ProtoField.new("Listing", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.listing", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Listing date/time in YYYYMMDDHHMMSS format. Zero indicates none.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.match_number = ProtoField.new("Match Number", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.matchnumber", ftypes.UINT64, nil, nil, nil, "The day unique match identifier.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.member_orderbook = ProtoField.new("Member Orderbook", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.memberorderbook", ftypes.UINT32, nil, nil, nil, "Unique orderbook identifier for the index member.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.minimumquantity", ftypes.UINT64, nil, nil, nil, "Minimum order quantity. Maximum value indicates non-tradeable.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.nanosecond_utc = ProtoField.new("Nanosecond", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.nanosecond.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Nanoseconds since Epoch.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.nanosecond = ProtoField.new("Nanosecond", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.nanosecond", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Nanoseconds since Epoch.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.new_order_number = ProtoField.new("New Order Number", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.newordernumber", ftypes.UINT64, nil, nil, nil, "The new reference number for the order following its replacement.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.news_id = ProtoField.new("News Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.newsid", ftypes.UINT32, nil, nil, nil, "Unique news item identifier.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.news_text = ProtoField.new("News Text", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.newstext", ftypes.STRING, nil, nil, nil, "News data. Null-terminated string, maximum 512 characters.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_number = ProtoField.new("Order Number", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.ordernumber", ftypes.UINT64, nil, nil, nil, "The day unique reference number assigned to the new order.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_verb = ProtoField.new("Order Verb", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderverb", ftypes.STRING, nil, nil, nil, "Buy/Sell indicator.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook = ProtoField.new("Orderbook", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderbook", ftypes.UINT32, nil, nil, nil, "Identifies the Orderbook for which this event applies. Set to 0 if not at Orderbook level.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.original_order_number = ProtoField.new("Original Order Number", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.originalordernumber", ftypes.UINT64, nil, nil, nil, "The original order number of the order being replaced.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.packet_length = ProtoField.new("Packet Length", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.password = ProtoField.new("Password", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price = ProtoField.new("Price", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.price", ftypes.INT64, nil, nil, nil, "The price of the new order.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_decimals = ProtoField.new("Price Decimals", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.pricedecimals", ftypes.UINT32, nil, nil, nil, "Decimals for price field decoding. Price = Integer / 10^PriceDecimals.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_start = ProtoField.new("Price Start", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.pricestart", ftypes.UINT64, nil, nil, nil, "Starting Price for this Tick Size.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Cross-reference to Price Tick Size [L] messages.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.printable = ProtoField.new("Printable", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.printable", ftypes.STRING, nil, nil, nil, "Indicates if execution reflects in volume calculations.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.product = ProtoField.new("Product", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.product", ftypes.STRING, nil, nil, nil, "Identifies the Product for which this event applies. Left blank if not at Product level.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity = ProtoField.new("Quantity", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.quantity", ftypes.UINT64, nil, nil, nil, "The total quantity of the order being added to the book.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_decimals = ProtoField.new("Quantity Decimals", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.quantitydecimals", ftypes.UINT32, nil, nil, nil, "Decimals for quantity field decoding. Quantity = Integer / 10^QuantityDecimals.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_start = ProtoField.new("Quantity Start", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.quantitystart", ftypes.UINT64, nil, nil, nil, "Starting Quantity for this Tick Size.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_tick_size_table_id = ProtoField.new("Quantity Tick Size Table Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.quantityticksizetableid", ftypes.UINT32, nil, nil, nil, "Cross-reference to Quantity Tick Size [M] messages.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reason = ProtoField.new("Reason", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.reason", ftypes.STRING, nil, nil, nil, "Trading state reason. Blank if not applicable.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reference_alpha_12 = ProtoField.new("Reference Alpha 12", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.referencealpha12", ftypes.STRING, nil, nil, nil, "Reserved for future use.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reference_null_terminated_char_256 = ProtoField.new("Reference Null Terminated Char 256", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.referencenullterminatedchar256", ftypes.STRING, nil, nil, nil, "Reference text for the news item (e.g. a URL, file pathname). Null-terminated string, maximum 256 characters.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.remarks = ProtoField.new("Remarks", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.remarks", ftypes.STRING, nil, nil, nil, "Security board remarks for conditional markets.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.requested_session = ProtoField.new("Requested Session", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.scheduled_time_utc = ProtoField.new("Scheduled Time", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.scheduledtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Event trigger time in nanoseconds since Epoch (UTC).")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.scheduled_time = ProtoField.new("Scheduled Time", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.scheduledtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Event trigger time in nanoseconds since Epoch (UTC).")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.security_code = ProtoField.new("Security Code", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.securitycode", ftypes.STRING, nil, nil, nil, "Unique text identifier for the security.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.security_name = ProtoField.new("Security Name", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.securityname", ftypes.STRING, nil, nil, nil, "Descriptive name for the security.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sell_firm_id = ProtoField.new("Sell Firm Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.sellfirmid", ftypes.UINT32, nil, nil, nil, "Firm ID of sell-side counterparty.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_packet_type = ProtoField.new("Packet Type", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.settle_date = ProtoField.new("Settle Date", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.settledate", ftypes.UINT32, nil, nil, nil, "Settlement date in YYYYMMDD format.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.theoretical_opening_price = ProtoField.new("Theoretical Opening Price", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.theoreticalopeningprice", ftypes.INT64, nil, nil, nil, "Theoretical price eligible for matching upon auction uncross.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.theoretical_opening_quantity = ProtoField.new("Theoretical Opening Quantity", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.theoreticalopeningquantity", ftypes.UINT64, nil, nil, nil, "Total quantity eligible for matching at current theoretical opening price.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.tick_size = ProtoField.new("Tick Size", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.ticksize", ftypes.UINT64, nil, nil, nil, "The incremental price step value.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.tick_size_table_id = ProtoField.new("Tick Size Table Id", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.ticksizetableid", ftypes.UINT32, nil, nil, nil, "Price Tick Size Table identifier, to be looked up from Orderbook Directory [R] messages.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.timestamp = ProtoField.new("Timestamp", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.timestamp", ftypes.UINT32, nil, nil, nil, "Nanoseconds since last ITCH Timestamp \"T\" message.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.title = ProtoField.new("Title", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.title", ftypes.STRING, nil, nil, nil, "News Title. Null-terminated string, maximum 81 characters.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trade_indicator = ProtoField.new("Trade Indicator", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.tradeindicator", ftypes.STRING, nil, nil, nil, "Trade type. Blank for regular trade.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trade_source = ProtoField.new("Trade Source", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.tradesource", ftypes.STRING, nil, nil, nil, "NSX source code (A-Z). Supplied only when TradeIndicator = B.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trading_state = ProtoField.new("Trading State", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.tradingstate", ftypes.STRING, nil, nil, nil, "Current trading state code for orderbook.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.username = ProtoField.new("Username", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.weight = ProtoField.new("Weight", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.weight", ftypes.UINT64, nil, nil, nil, "Index member's weighting as part of the index.")

-- NsxAustralia Nets MarketDataFeed Itch 4.2.55 Framing
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_packet = ProtoField.new("Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_packet_header = ProtoField.new("Packet Header", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_packet = ProtoField.new("Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_packet_header = ProtoField.new("Packet Header", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- NsxAustralia Nets MarketDataFeed 4.2.55 Application Messages
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.add_order_message = ProtoField.new("Add Order Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.addordermessage", ftypes.STRING, nil, nil, nil, "This message is sent when an order is added to the orderbook.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.brokentrademessage", ftypes.STRING, nil, nil, nil, "This message is sent when a trade is cancelled.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.firm_directory_message = ProtoField.new("Firm Directory Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.firmdirectorymessage", ftypes.STRING, nil, nil, nil, "This message provides reference information about system participants.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_member_directory_message = ProtoField.new("Index Member Directory Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.indexmemberdirectorymessage", ftypes.STRING, nil, nil, nil, "This message provides details about index members and their respective weightings within an index.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_value_message = ProtoField.new("Index Value Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.indexvaluemessage", ftypes.STRING, nil, nil, nil, "This message disseminates index values to market participants.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.indicative_price_quantity_message = ProtoField.new("Indicative Price Quantity Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.indicativepricequantitymessage", ftypes.STRING, nil, nil, nil, "This message provides auction information including the theoretical opening price and quantity.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.news_message = ProtoField.new("News Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.newsmessage", ftypes.STRING, nil, nil, nil, "This message disseminates exchange news.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_delete_message = ProtoField.new("Order Delete Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderdeletemessage", ftypes.STRING, nil, nil, nil, "This message indicates when an order has been removed from the orderbook.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_executed_message = ProtoField.new("Order Executed Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent when an order on the book is executed in whole or in part.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent when an order on the book is executed in whole or in part at a negotiated price different from the order price.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_replace_message = ProtoField.new("Order Replace Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderreplacemessage", ftypes.STRING, nil, nil, nil, "This message indicates when an order in the orderbook has been modified.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook_attribute_message = ProtoField.new("Orderbook Attribute Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderbookattributemessage", ftypes.STRING, nil, nil, nil, "This message provides dynamic reference values for an orderbook.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "Orderbook Directory Messages are transmitted during the reference data spin. Static data messages are sent at the beginning of the feed and contain exchange reference information.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook_trading_action_message = ProtoField.new("Orderbook Trading Action Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.orderbooktradingactionmessage", ftypes.STRING, nil, nil, nil, "This message indicates the current trading state of an orderbook.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_tick_size_message = ProtoField.new("Price Tick Size Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.priceticksizemessage", ftypes.STRING, nil, nil, nil, "This message provides the price ticks (steps) for the orderbooks in the system. It should be used as a lookup from Orderbook Directory [R] messages.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_tick_size_message = ProtoField.new("Quantity Tick Size Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.quantityticksizemessage", ftypes.STRING, nil, nil, nil, "This message provides the quantity ticks (steps) for the orderbooks in the system. It should be used as a lookup from Orderbook Directory [R] messages.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.system_event_message = ProtoField.new("System Event Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.systemeventmessage", ftypes.STRING, nil, nil, nil, "This message will be sent to provide information about events that are scheduled or triggered by the system. Events may occur at Orderbook, Board, Board+Product or System level.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.timestamp_message = ProtoField.new("Timestamp Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.timestampmessage", ftypes.STRING, nil, nil, nil, "This message is sent to provide the time since Epoch. It should be used in combination with the Timestamp field of individual messages to determine the exact time for each message.")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trade_message = ProtoField.new("Trade Message", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.trademessage", ftypes.STRING, nil, nil, nil, "This message is sent to provide information about off-book matching.")

-- NsxAustralia Nets MarketDataFeed 4.2.55 Session Messages
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.debug_packet = ProtoField.new("Debug Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.end_of_session = ProtoField.new("End Of Session", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.login_request_packet = ProtoField.new("Login Request Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.logout_request = ProtoField.new("Logout Request", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- NsxAustralia Nets MarketDataFeed Itch 4.2.55 Generated Fields
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.sequenceddatapacketsequencenumber", ftypes.UINT64)
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.composite_timestamp = ProtoField.new("Composite Timestamp", "nsxaustralia.nets.marketdatafeed.itch.v4.2.55.compositetimestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.not_a_number = ProtoExpert.new("nsxaustralia.nets.marketdatafeed.itch.v4.2.55.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.undecoded = ProtoExpert.new("nsxaustralia.nets.marketdatafeed.itch.v4.2.55.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.trailing_bytes = ProtoExpert.new("nsxaustralia.nets.marketdatafeed.itch.v4.2.55.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.packet_length_too_small = ProtoExpert.new("nsxaustralia.nets.marketdatafeed.itch.v4.2.55.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- NsxAustralia Nets MarketDataFeed Itch 4.2.55 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format = 3

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NsxAustralia Nets MarketDataFeed Itch 4.2.55 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register NsxAustralia Nets MarketDataFeed Itch 4.2.55 Show Options
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_application_messages then
    show.application_messages = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_application_messages
  end
  if show.headers ~= omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_headers then
    show.headers = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_headers
  end
  if show.session_messages ~= omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_session_messages then
    show.session_messages = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_session_messages
  end
  if show.structs ~= omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_structs then
    show.structs = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_structs
  end
  if show.sequences ~= omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_sequences then
    show.sequences = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.show_sequences
  end
  if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format ~= omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.timestamp_format then
    nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.timestamp_format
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
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation = {}
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_frame = nil
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end

-- Get/create our protocol's data record for the current packet's flow
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.data = function(packet)
  local key = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.key(packet)
  local data = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, nanosecond = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.flows[key] = data
  end
  return data
end

-- Handle to the current packet's conversation data
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.current = nil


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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-- Utc offsets Australia/Sydney keeps, in seconds, each after the second of its own clock it starts at
local australia_sydney_offsets = {
  { 39600, 39600 }, { 7527600, 36000 }, { 25671600, 39600 }, { 38977200, 36000 }, { 57726000, 39600 }, { 70426800, 36000 },
  { 89175600, 39600 }, { 101876400, 36000 }, { 120625200, 39600 }, { 133930800, 36000 }, { 152074800, 39600 }, { 165380400, 36000 },
  { 183524400, 39600 }, { 196830000, 36000 }, { 215578800, 39600 }, { 228279600, 36000 }, { 247028400, 39600 }, { 259729200, 36000 },
  { 278478000, 39600 }, { 291178800, 36000 }, { 309927600, 39600 }, { 323233200, 36000 }, { 341377200, 39600 }, { 354682800, 36000 },
  { 372826800, 39600 }, { 386132400, 36000 }, { 404881200, 39600 }, { 417582000, 36000 }, { 436330800, 39600 }, { 449031600, 36000 },
  { 467780400, 39600 }, { 481086000, 36000 }, { 499230000, 39600 }, { 512535600, 36000 }, { 530679600, 39600 }, { 543985200, 36000 },
  { 562129200, 39600 }, { 575434800, 36000 }, { 594183600, 39600 }, { 606884400, 36000 }, { 625633200, 39600 }, { 638334000, 36000 },
  { 657082800, 39600 }, { 670388400, 36000 }, { 688532400, 39600 }, { 701838000, 36000 }, { 719982000, 39600 }, { 733287600, 36000 },
  { 752036400, 39600 }, { 764737200, 36000 }, { 783486000, 39600 }, { 796186800, 36000 }, { 814935600, 39600 }, { 828241200, 36000 },
  { 846385200, 39600 }, { 859690800, 36000 }, { 877834800, 39600 }, { 891140400, 36000 }, { 909284400, 39600 }, { 922590000, 36000 },
  { 941338800, 39600 }, { 954039600, 36000 }, { 972788400, 39600 }, { 985489200, 36000 }, { 1004238000, 39600 }, { 1017543600, 36000 },
  { 1035687600, 39600 }, { 1048993200, 36000 }, { 1067137200, 39600 }, { 1080442800, 36000 }, { 1099191600, 39600 }, { 1111892400, 36000 },
  { 1130641200, 39600 }, { 1143342000, 36000 }, { 1162090800, 39600 }, { 1174791600, 36000 }, { 1193540400, 39600 }, { 1207450800, 36000 },
  { 1223175600, 39600 }, { 1238900400, 36000 }, { 1254625200, 39600 }, { 1270350000, 36000 }, { 1286074800, 39600 }, { 1301799600, 36000 },
  { 1317524400, 39600 }, { 1333249200, 36000 }, { 1349578800, 39600 }, { 1365303600, 36000 }, { 1381028400, 39600 }, { 1396753200, 36000 },
  { 1412478000, 39600 }, { 1428202800, 36000 }, { 1443927600, 39600 }, { 1459652400, 36000 }, { 1475377200, 39600 }, { 1491102000, 36000 },
  { 1506826800, 39600 }, { 1522551600, 36000 }, { 1538881200, 39600 }, { 1554606000, 36000 }, { 1570330800, 39600 }, { 1586055600, 36000 },
  { 1601780400, 39600 }, { 1617505200, 36000 }, { 1633230000, 39600 }, { 1648954800, 36000 }, { 1664679600, 39600 }, { 1680404400, 36000 },
  { 1696129200, 39600 }, { 1712458800, 36000 }, { 1728183600, 39600 }, { 1743908400, 36000 }, { 1759633200, 39600 }, { 1775358000, 36000 },
  { 1791082800, 39600 }, { 1806807600, 36000 }, { 1822532400, 39600 }, { 1838257200, 36000 }, { 1853982000, 39600 }, { 1869706800, 36000 },
  { 1886036400, 39600 }, { 1901761200, 36000 }, { 1917486000, 39600 }, { 1933210800, 36000 }, { 1948935600, 39600 }, { 1964660400, 36000 },
  { 1980385200, 39600 }, { 1996110000, 36000 }, { 2011834800, 39600 }, { 2027559600, 36000 }, { 2043284400, 39600 }, { 2059009200, 36000 },
  { 2075338800, 39600 }, { 2091063600, 36000 }, { 2106788400, 39600 }, { 2122513200, 36000 }, { 2138238000, 39600 }, { 2153962800, 36000 },
  { 2169687600, 39600 }, { 2185412400, 36000 }, { 2201137200, 39600 }, { 2216862000, 36000 }, { 2233191600, 39600 }, { 2248916400, 36000 },
  { 2264641200, 39600 }, { 2280366000, 36000 }, { 2296090800, 39600 }, { 2311815600, 36000 }, { 2327540400, 39600 }, { 2343265200, 36000 },
  { 2358990000, 39600 }, { 2374714800, 36000 }, { 2390439600, 39600 }, { 2406164400, 36000 }, { 2422494000, 39600 }, { 2438218800, 36000 },
  { 2453943600, 39600 }, { 2469668400, 36000 }, { 2485393200, 39600 }, { 2501118000, 36000 }, { 2516842800, 39600 }, { 2532567600, 36000 },
  { 2548292400, 39600 }, { 2564017200, 36000 }, { 2579742000, 39600 }, { 2596071600, 36000 }, { 2611796400, 39600 }, { 2627521200, 36000 },
  { 2643246000, 39600 }, { 2658970800, 36000 }, { 2674695600, 39600 }, { 2690420400, 36000 }, { 2706145200, 39600 }, { 2721870000, 36000 },
  { 2737594800, 39600 }, { 2753319600, 36000 }, { 2769649200, 39600 }, { 2785374000, 36000 }, { 2801098800, 39600 }, { 2816823600, 36000 },
  { 2832548400, 39600 }, { 2848273200, 36000 }, { 2863998000, 39600 }, { 2879722800, 36000 }, { 2895447600, 39600 }, { 2911172400, 36000 },
  { 2926897200, 39600 }, { 2942622000, 36000 }, { 2958951600, 39600 }, { 2974676400, 36000 }, { 2990401200, 39600 }, { 3006126000, 36000 },
  { 3021850800, 39600 }, { 3037575600, 36000 }, { 3053300400, 39600 }, { 3069025200, 36000 }, { 3084750000, 39600 }, { 3100474800, 36000 },
  { 3116804400, 39600 }, { 3132529200, 36000 }, { 3148254000, 39600 }, { 3163978800, 36000 }, { 3179703600, 39600 }
}

-- Utc seconds of a date and time on Australia/Sydney's clock, given as seconds since 1970 on that clock
local function utc_from_australia_sydney(clock)
  local low, high = 1, #australia_sydney_offsets

  while low < high do
    local middle = math.floor((low + high + 1) / 2)

    if australia_sydney_offsets[middle][1] <= clock then
      low = middle
    else
      high = middle - 1
    end
  end

  return clock - australia_sydney_offsets[low][2]
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- NsxAustralia Nets MarketDataFeed Itch 4.2.55 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session = {}

-- Size: Accepted Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session.size = 10

-- Display: Accepted Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.accepted_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Aggressor Firm Id: The unique firm identifier for the aggressor order. Value of 0 indicates no
-- applicable firm.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id = {}

-- Size: Aggressor Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.size = 4

-- Parse: Aggressor Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.parse = TvbRange.uint

-- Display: Aggressor Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.display = function(value)
  return "Aggressor Firm Id: "..value
end

-- Dissect: Aggressor Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.aggressor_firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Asset Type: Asset type code. Blank if not applicable.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type = {}

-- Size: Asset Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.size = 1

-- Parse: Asset Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.parse = TvbRange.string

-- Display: Asset Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.labels = {
  ["D"] = "Asset Type: Debt (D)",
  ["E"] = "Asset Type: Equity (E)",
  ["I"] = "Asset Type: Index (I)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.labels[value] or "Asset Type: Unknown("..value..")"
end

-- Dissect: Asset Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.asset_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Attribute Type: Identifies the attribute type being referenced.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type = {}

-- Size: Attribute Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.size = 1

-- Parse: Attribute Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.parse = TvbRange.string

-- Display: Attribute Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.labels = {
  ["R"] = "Attribute Type: Previous Day Close (R)",
  ["C"] = "Attribute Type: Close Price (C)",
  ["D"] = "Attribute Type: Etr Upper Limit Percentage (D)",
  ["d"] = "Attribute Type: Etr Lower Limit Percentage (d)",
  ["P"] = "Attribute Type: Aot Upper Limit Percentage (P)",
  ["p"] = "Attribute Type: Aot Lower Limit Percentage (p)",
  ["A"] = "Attribute Type: Aot Reference Price (A)",
  ["B"] = "Attribute Type: Etr Reference Price (B)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.labels[value] or "Attribute Type: Unknown("..value..")"
end

-- Dissect: Attribute Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.attribute_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Attribute Value: The value that has been set, according to the AttributeType. Decode using the
-- Price Decimals for the orderbook, unless otherwise specified.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value = {}

-- Size: Attribute Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.size = 8

-- Parse: Attribute Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.parse = TvbRange.int64

-- Display: Attribute Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.display = function(value)
  return "Attribute Value: "..value
end

-- Dissect: Attribute Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.attribute_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Bid: Current best buy price.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid = {}

-- Size: Best Bid
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.size = 8

-- Parse: Best Bid
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.parse = TvbRange.int64

-- Display: Best Bid
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.display = function(value)
  return "Best Bid: "..value
end

-- Dissect: Best Bid
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_bid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Bid Size: Aggregated quantity at best bid price.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size = {}

-- Size: Best Bid Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.size = 8

-- Parse: Best Bid Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.parse = TvbRange.uint64

-- Display: Best Bid Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.display = function(value)
  return "Best Bid Size: "..value
end

-- Dissect: Best Bid Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Offer: Current best sell price.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer = {}

-- Size: Best Offer
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.size = 8

-- Parse: Best Offer
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.parse = TvbRange.int64

-- Display: Best Offer
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.display = function(value)
  return "Best Offer: "..value
end

-- Dissect: Best Offer
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_offer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Offer Size: Aggregated quantity available at best offer price.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size = {}

-- Size: Best Offer Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.size = 8

-- Parse: Best Offer Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.parse = TvbRange.uint64

-- Display: Best Offer Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.display = function(value)
  return "Best Offer Size: "..value
end

-- Dissect: Best Offer Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.best_offer_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board: Identifies the Board this orderbook trades on.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board = {}

-- Size: Board
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board.size = 20

-- Display: Board
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board.display = function(value)
  return "Board: "..value
end

-- Dissect: Board
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.board, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Firm Id: Firm ID of buy-side counterparty.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id = {}

-- Size: Buy Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.size = 4

-- Parse: Buy Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.parse = TvbRange.uint

-- Display: Buy Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.display = function(value)
  return "Buy Firm Id: "..value
end

-- Dissect: Buy Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.buy_firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Packet Type: Code identifying this packet type sent by the client

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type = {}

-- Size: Client Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.size = 1

-- Parse: Client Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type: Auction type identifier. Blank if not applicable.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type = {}

-- Size: Cross Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.size = 1

-- Parse: Cross Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.parse = TvbRange.string

-- Display: Cross Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.labels = {
  ["O"] = "Cross Type: Opening Auction (O)",
  ["I"] = "Cross Type: Intraday Auction (I)",
  ["C"] = "Cross Type: Closing Auction (C)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency: Trading currency.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency = {}

-- Size: Currency
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency.size = 3

-- Display: Currency
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Debug Text: Free form human readable text

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_text = {}

-- Display: Debug Text
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.debug_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Event Code: Text identifier for the event.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code = {}

-- Size: Event Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.size = 12

-- Display: Event Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.labels = {
  ["IPXS-SOM"] = "Event Code: Intraday Ipxs Start Of Messages (IPXS-SOM)",
  ["ENQUIRY"] = "Event Code: Enquiry (ENQUIRY)",
  ["PREOPEN"] = "Event Code: Pre Open (PREOPEN)",
  ["OPEN"] = "Event Code: Open (OPEN)",
  ["HALT"] = "Event Code: Halt (HALT)",
  ["MATCH_REJOIN"] = "Event Code: Match Rejoin (MATCH_REJOIN)",
  ["CB_AUCT"] = "Event Code: Circuit Breaker Auction (CB_AUCT)",
  ["CB_AUCT_END"] = "Event Code: Circuit Breaker Auction End (CB_AUCT_END)",
  ["PRECLOSE"] = "Event Code: Pre Close (PRECLOSE)",
  ["CLOSE"] = "Event Code: Close (CLOSE)",
  ["END_OF_DAY"] = "Event Code: End Of Day (END_OF_DAY)",
  ["IPXS-EOM"] = "Event Code: Intraday Ipxs End Of Messages (IPXS-EOM)",
  ["IPXS-ENDSESS"] = "Event Code: Intraday Ipxs End Of Session (IPXS-ENDSESS)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Status: Current status of the event.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status = {}

-- Size: Event Status
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.size = 1

-- Parse: Event Status
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.parse = TvbRange.string

-- Display: Event Status
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.labels = {
  ["S"] = "Event Status: Scheduled (S)",
  ["C"] = "Event Status: Canceled (C)",
  ["T"] = "Event Status: Triggered (T)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.labels[value] or "Event Status: Unknown("..value..")"
end

-- Dissect: Event Status
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.event_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Quantity: The quantity executed.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity = {}

-- Size: Executed Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.size = 8

-- Parse: Executed Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.parse = TvbRange.uint64

-- Display: Executed Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Price: The price at which the execution occurred.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price = {}

-- Size: Execution Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.size = 8

-- Parse: Execution Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.parse = TvbRange.int64

-- Display: Execution Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Dissect: Execution Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.execution_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry: Expiry/delist date/time in YYYYMMDDHHMMSS format. Zero indicates none.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry = {}

-- Size: Expiry
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry.size = 8

-- Parse: Expiry
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry.parse = TvbRange.uint64

-- Dissect: Expiry
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry.size
  local range = buffer(offset, length)
  local packed = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry.parse(range):tonumber()

  -- The preference picks the field declared in its time base
  local field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.expiry_utc
  if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format == 2 then field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.expiry end

  local year = math.floor(packed / 10000000000)
  local month = math.floor(packed / 100000000) % 100
  local day = math.floor(packed / 1000000) % 100
  local hour = math.floor(packed / 10000) % 100
  local minute = math.floor(packed / 100) % 100
  local second = packed % 100

  if month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Expiry: " .. tostring(packed))
    return offset + length, packed
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  -- Read on the clock the model states, and moved to Utc
  local seconds = utc_from_australia_sydney(days * 86400 + hour * 3600 + minute * 60 + second)
  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, packed
end

-----------------------------------------------------------------------
-- Firm Code: The firm's text identifier.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code = {}

-- Size: Firm Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.size = 30

-- Display: Firm Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.display = function(value)
  return "Firm Code: "..value
end

-- Dissect: Firm Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.firm_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Id: Unique firm identifier.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id = {}

-- Size: Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.size = 4

-- Parse: Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.parse = TvbRange.uint

-- Display: Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group: Identifies the Board for which this event applies. Left blank if not at Board level.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group = {}

-- Size: Group
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group.size = 20

-- Display: Group
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group.display = function(value)
  return "Group: "..value
end

-- Dissect: Group
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Orderbook: Unique orderbook identifier for the index.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook = {}

-- Size: Index Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.size = 4

-- Parse: Index Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.parse = TvbRange.uint

-- Display: Index Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.display = function(value)
  return "Index Orderbook: "..value
end

-- Dissect: Index Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Value: Value for the index, using the price decimals for the orderbook.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value = {}

-- Size: Index Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.size = 8

-- Parse: Index Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.parse = TvbRange.uint64

-- Display: Index Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.display = function(value)
  return "Index Value: "..value
end

-- Dissect: Index Value
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin: ISIN Code. Left blank if not applicable.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin = {}

-- Size: Isin
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin.size = 12

-- Display: Isin
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.isin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing: Listing date/time in YYYYMMDDHHMMSS format. Zero indicates none.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing = {}

-- Size: Listing
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing.size = 8

-- Parse: Listing
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing.parse = TvbRange.uint64

-- Dissect: Listing
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing.size
  local range = buffer(offset, length)
  local packed = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing.parse(range):tonumber()

  -- The preference picks the field declared in its time base
  local field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.listing_utc
  if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format == 2 then field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.listing end

  local year = math.floor(packed / 10000000000)
  local month = math.floor(packed / 100000000) % 100
  local day = math.floor(packed / 1000000) % 100
  local hour = math.floor(packed / 10000) % 100
  local minute = math.floor(packed / 100) % 100
  local second = packed % 100

  if month < 1 or month > 12 or day < 1 or day > 31 then
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Listing: " .. tostring(packed))
    return offset + length, packed
  end

  -- Days since the Unix epoch, by civil date arithmetic, in Utc
  local y = year - (month <= 2 and 1 or 0)
  local era = math.floor((y >= 0 and y or y - 399) / 400)
  local yoe = y - era * 400
  local doy = math.floor((153 * (month + (month > 2 and -3 or 9)) + 2) / 5) + day - 1
  local doe = yoe * 365 + math.floor(yoe / 4) - math.floor(yoe / 100) + doy
  local days = era * 146097 + doe - 719468

  -- Read on the clock the model states, and moved to Utc
  local seconds = utc_from_australia_sydney(days * 86400 + hour * 3600 + minute * 60 + second)
  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, packed
end

-----------------------------------------------------------------------
-- Match Number: The day unique match identifier.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number = {}

-- Size: Match Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.size = 8

-- Parse: Match Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.parse = TvbRange.uint64

-- Display: Match Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.match_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Member Orderbook: Unique orderbook identifier for the index member.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook = {}

-- Size: Member Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.size = 4

-- Parse: Member Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.parse = TvbRange.uint

-- Display: Member Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.display = function(value)
  return "Member Orderbook: "..value
end

-- Dissect: Member Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.member_orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Quantity: Minimum order quantity. Maximum value indicates non-tradeable.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity = {}

-- Size: Minimum Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.size = 8

-- Parse: Minimum Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.parse = TvbRange.uint64

-- Display: Minimum Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanosecond: Nanoseconds since Epoch.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond = {}

-- Size: Nanosecond
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.size = 8

-- Parse: Nanosecond
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.parse = TvbRange.uint64

-- Store: Nanosecond
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.current = nil

-- Generated: Nanosecond
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.nanosecond
  if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format == 3 then field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.nanosecond_utc end
  local nanosecond = tree.add(parent, field, range, NSTime.new((value / UInt64(1000000000)):tonumber(), (value % UInt64(1000000000)):tonumber()))
  tree.set_generated(nanosecond)
end

-- Dissect: Nanosecond
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.nanosecond
  if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format == 3 then field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.nanosecond_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Order Number: The new reference number for the order following its replacement.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number = {}

-- Size: New Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.size = 8

-- Parse: New Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.parse = TvbRange.uint64

-- Display: New Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.display = function(value)
  return "New Order Number: "..value
end

-- Dissect: New Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.new_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Id: Unique news item identifier.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id = {}

-- Size: News Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.size = 4

-- Parse: News Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.parse = TvbRange.uint

-- Display: News Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.display = function(value)
  return "News Id: "..value
end

-- Dissect: News Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.news_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Text: News data. Null-terminated string, maximum 512 characters.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text = {}

-- Size: News Text
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text.size = 512

-- Display: News Text
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "News Text: No Value"
  end

  return "News Text: "..value
end

-- Dissect: News Text
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text.size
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

  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.news_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Number: The day unique reference number assigned to the new order.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number = {}

-- Size: Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.size = 8

-- Parse: Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.parse = TvbRange.uint64

-- Display: Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Verb: Buy/Sell indicator.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb = {}

-- Size: Order Verb
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.size = 1

-- Parse: Order Verb
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.parse = TvbRange.string

-- Display: Order Verb
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.labels = {
  ["B"] = "Order Verb: Buy (B)",
  ["S"] = "Order Verb: Sell (S)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.labels[value] or "Order Verb: Unknown("..value..")"
end

-- Dissect: Order Verb
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_verb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook: Identifies the Orderbook for which this event applies. Set to 0 if not at Orderbook
-- level.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook = {}

-- Size: Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size = 4

-- Parse: Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.parse = TvbRange.uint

-- Display: Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.display = function(value)
  return "Orderbook: "..value
end

-- Dissect: Orderbook
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Order Number: The original order number of the order being replaced.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number = {}

-- Size: Original Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.size = 8

-- Parse: Original Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.parse = TvbRange.uint64

-- Display: Original Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.display = function(value)
  return "Original Order Number: "..value
end

-- Dissect: Original Order Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.original_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of data message not including this field

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length = {}

-- Size: Packet Length
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.size = 2

-- Parse: Packet Length
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: Login password

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password = {}

-- Size: Password
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password.size = 10

-- Display: Password
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price of the new order.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price = {}

-- Size: Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.size = 8

-- Parse: Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.parse = TvbRange.int64

-- Display: Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Decimals: Decimals for price field decoding. Price = Integer / 10^PriceDecimals.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals = {}

-- Size: Price Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.size = 4

-- Parse: Price Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Start: Starting Price for this Tick Size.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start = {}

-- Size: Price Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.size = 8

-- Parse: Price Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.parse = TvbRange.uint64

-- Display: Price Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.display = function(value)
  return "Price Start: "..value
end

-- Dissect: Price Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_start, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Tick Size Table Id: Cross-reference to Price Tick Size [L] messages.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Printable: Indicates if execution reflects in volume calculations.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable = {}

-- Size: Printable
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.size = 1

-- Parse: Printable
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.parse = TvbRange.string

-- Display: Printable
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.labels = {
  ["Y"] = "Printable: Yes (Y)",
  ["N"] = "Printable: No (N)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.printable, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product: Identifies the Product for which this event applies. Left blank if not at Product level.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product = {}

-- Size: Product
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.size = 12

-- Display: Product
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.display = function(value)
  return "Product: "..value
end

-- Dissect: Product
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.product, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: The total quantity of the order being added to the book.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity = {}

-- Size: Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.size = 8

-- Parse: Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.parse = TvbRange.uint64

-- Display: Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Decimals: Decimals for quantity field decoding. Quantity = Integer /
-- 10^QuantityDecimals.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals = {}

-- Size: Quantity Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.size = 4

-- Parse: Quantity Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.parse = TvbRange.uint

-- Display: Quantity Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.display = function(value)
  return "Quantity Decimals: "..value
end

-- Dissect: Quantity Decimals
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Start: Starting Quantity for this Tick Size.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start = {}

-- Size: Quantity Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.size = 8

-- Parse: Quantity Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.parse = TvbRange.uint64

-- Display: Quantity Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.display = function(value)
  return "Quantity Start: "..value
end

-- Dissect: Quantity Start
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_start, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Tick Size Table Id: Cross-reference to Quantity Tick Size [M] messages.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id = {}

-- Size: Quantity Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.size = 4

-- Parse: Quantity Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.parse = TvbRange.uint

-- Display: Quantity Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.display = function(value)
  return "Quantity Tick Size Table Id: "..value
end

-- Dissect: Quantity Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason: Trading state reason. Blank if not applicable.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason = {}

-- Size: Reason
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.size = 1

-- Parse: Reason
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.parse = TvbRange.string

-- Display: Reason
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.labels = {
  ["N"] = "Reason: Normal Trading (N)",
  ["H"] = "Reason: Halted Due To Extreme Trade Range (H)",
  ["S"] = "Reason: Supervisory (S)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Alpha 12: Reserved for future use.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12 = {}

-- Size: Reference Alpha 12
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12.size = 12

-- Display: Reference Alpha 12
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12.display = function(value)
  return "Reference Alpha 12: "..value
end

-- Dissect: Reference Alpha 12
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reference_alpha_12, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Null Terminated Char 256: Reference text for the news item (e.g. a URL, file pathname).
-- Null-terminated string, maximum 256 characters.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256 = {}

-- Size: Reference Null Terminated Char 256
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256.size = 256

-- Display: Reference Null Terminated Char 256
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reference Null Terminated Char 256: No Value"
  end

  return "Reference Null Terminated Char 256: "..value
end

-- Dissect: Reference Null Terminated Char 256
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256.size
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

  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reference_null_terminated_char_256, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason Code: Login Reject Codes

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code = {}

-- Size: Reject Reason Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remarks: Security board remarks for conditional markets.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks = {}

-- Size: Remarks
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks.size = 8

-- Display: Remarks
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks.display = function(value)
  return "Remarks: "..value
end

-- Dissect: Remarks
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.remarks, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number = {}

-- Size: Requested Sequence Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session = {}

-- Size: Requested Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session.size = 10

-- Display: Requested Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scheduled Time: Event trigger time in nanoseconds since Epoch (UTC).

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time = {}

-- Size: Scheduled Time
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time.size = 8

-- Parse: Scheduled Time
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time.parse = TvbRange.uint64

-- Dissect: Scheduled Time
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.scheduled_time
  if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format == 3 then field = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.scheduled_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Code: Unique text identifier for the security.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code = {}

-- Size: Security Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code.size = 100

-- Display: Security Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code.display = function(value)
  return "Security Code: "..value
end

-- Dissect: Security Code
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.security_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Name: Descriptive name for the security.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name = {}

-- Size: Security Name
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name.size = 100

-- Display: Security Name
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name.display = function(value)
  return "Security Name: "..value
end

-- Dissect: Security Name
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.security_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Firm Id: Firm ID of sell-side counterparty.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id = {}

-- Size: Sell Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.size = 4

-- Parse: Sell Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.parse = TvbRange.uint

-- Display: Sell Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.display = function(value)
  return "Sell Firm Id: "..value
end

-- Dissect: Sell Firm Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sell_firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Value identifying sequenced message type

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type = {}

-- Size: Sequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.labels = {
  ["T"] = "Sequenced Message Type: Timestamp Message (T)",
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["L"] = "Sequenced Message Type: Price Tick Size Message (L)",
  ["M"] = "Sequenced Message Type: Quantity Tick Size Message (M)",
  ["R"] = "Sequenced Message Type: Orderbook Directory Message (R)",
  ["H"] = "Sequenced Message Type: Orderbook Trading Action Message (H)",
  ["X"] = "Sequenced Message Type: Orderbook Attribute Message (X)",
  ["F"] = "Sequenced Message Type: Firm Directory Message (F)",
  ["A"] = "Sequenced Message Type: Add Order Message (A)",
  ["E"] = "Sequenced Message Type: Order Executed Message (E)",
  ["C"] = "Sequenced Message Type: Order Executed With Price Message (C)",
  ["B"] = "Sequenced Message Type: Broken Trade Message (B)",
  ["D"] = "Sequenced Message Type: Order Delete Message (D)",
  ["U"] = "Sequenced Message Type: Order Replace Message (U)",
  ["I"] = "Sequenced Message Type: Indicative Price Quantity Message (I)",
  ["P"] = "Sequenced Message Type: Trade Message (P)",
  ["N"] = "Sequenced Message Type: News Message (N)",
  ["Y"] = "Sequenced Message Type: Index Member Directory Message (Y)",
  ["Z"] = "Sequenced Message Type: Index Value Message (Z)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Server Packet Type: Code identifying this packet type sent by the server

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type = {}

-- Size: Server Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.size = 1

-- Parse: Server Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settle Date: Settlement date in YYYYMMDD format.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date = {}

-- Size: Settle Date
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.size = 4

-- Parse: Settle Date
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.parse = TvbRange.uint

-- Display: Settle Date
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Settle Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Settle Date
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.settle_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Theoretical Opening Price: Theoretical price eligible for matching upon auction uncross.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price = {}

-- Size: Theoretical Opening Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.size = 8

-- Parse: Theoretical Opening Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.parse = TvbRange.int64

-- Display: Theoretical Opening Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.display = function(value)
  return "Theoretical Opening Price: "..value
end

-- Dissect: Theoretical Opening Price
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.theoretical_opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Theoretical Opening Quantity: Total quantity eligible for matching at current theoretical opening
-- price.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity = {}

-- Size: Theoretical Opening Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.size = 8

-- Parse: Theoretical Opening Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.parse = TvbRange.uint64

-- Display: Theoretical Opening Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.display = function(value)
  return "Theoretical Opening Quantity: "..value
end

-- Dissect: Theoretical Opening Quantity
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.theoretical_opening_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size: The incremental price step value.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size = {}

-- Size: Tick Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.size = 8

-- Parse: Tick Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.parse = TvbRange.uint64

-- Display: Tick Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size Table Id: Price Tick Size Table identifier, to be looked up from Orderbook Directory
-- [R] messages.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id = {}

-- Size: Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.size = 4

-- Parse: Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.parse = TvbRange.uint

-- Display: Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.display = function(value)
  return "Tick Size Table Id: "..value
end

-- Dissect: Tick Size Table Id
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Nanoseconds since last ITCH Timestamp "T" message.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp = {}

-- Size: Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size = 4

-- Parse: Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.parse = TvbRange.uint

-- Display: Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.display = function(value)
  return "Timestamp: "..value
end

-- Dissect: Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Title: News Title. Null-terminated string, maximum 81 characters.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title = {}

-- Size: Title
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title.size = 81

-- Display: Title
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Title: No Value"
  end

  return "Title: "..value
end

-- Dissect: Title
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title.size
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

  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.title, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Indicator: Trade type. Blank for regular trade.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator = {}

-- Size: Trade Indicator
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.size = 1

-- Parse: Trade Indicator
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.parse = TvbRange.string

-- Display: Trade Indicator
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.labels = {
  ["B"] = "Trade Indicator: Block Special (B)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.labels[value] or "Trade Indicator: Unknown("..value..")"
end

-- Dissect: Trade Indicator
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trade_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Source: NSX source code (A-Z). Supplied only when TradeIndicator = B.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source = {}

-- Size: Trade Source
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.size = 1

-- Parse: Trade Source
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.parse = TvbRange.string

-- Display: Trade Source
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.labels = {
  ["A"] = "Trade Source: Autotrade (A)",
  ["B"] = "Trade Source: Best Execution (B)",
  ["C"] = "Trade Source: Off Market Automatic Crossing (C)",
  ["D"] = "Trade Source: Directed Reporting Or Off Market Trades Crossing (D)",
  ["E"] = "Trade Source: Special Crossing Less Than A Marketable Parcel Crossing (E)",
  ["F"] = "Trade Source: Forward Delivery (F)",
  ["I"] = "Trade Source: Approved Index Crossing (I)",
  ["K"] = "Trade Source: Buy Back Sales (K)",
  ["M"] = "Trade Source: Marriage Crossing (M)",
  ["N"] = "Trade Source: Trades Including Crossings Outside Of Market Hours (N)",
  ["O"] = "Trade Source: Foreign Residents Or Recognised Overseas Exchange (O)",
  ["P"] = "Trade Source: Block Special Crossing Or Loan Securities (P)",
  ["Q"] = "Trade Source: Special Crossing Less Than A Marketable Parcel (Q)",
  ["R"] = "Trade Source: Strategy (R)",
  ["S"] = "Trade Source: Short Sales (S)",
  ["U"] = "Trade Source: For Foreign To Foreign Securities (U)",
  ["V"] = "Trade Source: Book Value Switch Sales (V)",
  ["X"] = "Trade Source: Portfolio Special Crossing (X)",
  ["Y"] = "Trade Source: Special (Y)",
  ["Z"] = "Trade Source: Special Crossing Underwriting Disposal Or Exchange Approval (Z)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.labels[value] or "Trade Source: Unknown("..value..")"
end

-- Dissect: Trade Source
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trade_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading State: Current trading state code for orderbook.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state = {}

-- Size: Trading State
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.size = 1

-- Parse: Trading State
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.parse = TvbRange.string

-- Display: Trading State
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.labels = {
  ["T"] = "Trading State: Normal Trading (T)",
  ["V"] = "Trading State: Suspended (V)",
}

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.display = function(value)
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trading_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message = {}

-- Display: Unsequenced Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Value identifying unsequenced message type

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Session username

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username = {}

-- Size: Username
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username.size = 6

-- Display: Username
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight: Index member's weighting as part of the index.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight = {}

-- Size: Weight
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.size = 8

-- Parse: Weight
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.parse = TvbRange.uint64

-- Display: Weight
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.display = function(value)
  return "Weight: "..value
end

-- Dissect: Weight
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.dissect = function(buffer, offset, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.size
  local range = buffer(offset, length)
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.parse(range)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Composite Timestamp

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp = {}

-- Translate: Composite Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.translate = function(timestamp, stored_nanosecond)
  return UInt64.new(stored_nanosecond) + timestamp
end

-- Display: Composite Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.display = function(timestamp, stored_nanosecond)
  local nanoseconds = UInt64.new(stored_nanosecond) + timestamp
  local seconds = (nanoseconds / 1000000000):tonumber()
  local fraction = (nanoseconds % 1000000000):tonumber()

  local format = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Composite Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Composite Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.composite = function(buffer, offset, stored_nanosecond, packet, parent)
  local length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size
  local range = buffer(offset, length)
  local timestamp = range:uint()
  local value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.translate(timestamp, stored_nanosecond)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.display(timestamp, stored_nanosecond, packet)
  parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.composite_timestamp, range, value, display)

  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.generated(stored_nanosecond, range, packet, parent)

  display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.display(timestamp)
  tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.timestamp, range, timestamp, display)

  return offset + length, value
end

-- Dissect: Composite Timestamp
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect = function(buffer, offset, packet, parent)
  if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_format ~= 0 then
    local stored_nanosecond = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.current

    if stored_nanosecond ~= nil then
      return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.composite(buffer, offset, stored_nanosecond, packet, parent)
    end
  end

  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect NsxAustralia Nets MarketDataFeed Itch 4.2.55
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.end_of_session = {}

-- Display: End Of Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_heartbeat = {}

-- Display: Server Heartbeat
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Index Value Message: This message disseminates index values to market participants.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message = {}

-- Size: Index Value Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.size

-- Display: Index Value Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Value Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Index Orderbook: Unsigned Integer
  index, index_orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.dissect(buffer, index, packet, parent)

  -- Index Value: Unsigned Integer
  index, index_value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Value Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_value_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Member Directory Message: This message provides details about index members and their
-- respective weightings within an index.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message = {}

-- Size: Index Member Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.size

-- Display: Index Member Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Member Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Index Orderbook: Unsigned Integer
  index, index_orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_orderbook.dissect(buffer, index, packet, parent)

  -- Member Orderbook: Unsigned Integer
  index, member_orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.member_orderbook.dissect(buffer, index, packet, parent)

  -- Weight: Unsigned Integer
  index, weight = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.weight.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Member Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.index_member_directory_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- News Message: This message disseminates exchange news.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message = {}

-- Size: News Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text.size

-- Display: News Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- News Id: Unsigned Integer
  index, news_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_id.dissect(buffer, index, packet, parent)

  -- Firm Code: Alpha
  index, firm_code = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.dissect(buffer, index, packet, parent)

  -- Title: NullTerminatedChar
  index, title = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.title.dissect(buffer, index, packet, parent)

  -- Reference Null Terminated Char 256: NullTerminatedChar
  index, reference_null_terminated_char_256 = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_null_terminated_char_256.dissect(buffer, index, packet, parent)

  -- News Text: NullTerminatedChar
  index, news_text = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.news_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Message: This message is sent to provide information about off-book matching.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message = {}

-- Size: Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.size

-- Display: Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Unsigned Integer
  index, executed_quantity = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.dissect(buffer, index, packet, parent)

  -- Execution Price: Signed Integer
  index, execution_price = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.dissect(buffer, index, packet, parent)

  -- Match Number: Unsigned Integer
  index, match_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.dissect(buffer, index, packet, parent)

  -- Trade Indicator: Alpha
  index, trade_indicator = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_indicator.dissect(buffer, index, packet, parent)

  -- Buy Firm Id: Unsigned Integer
  index, buy_firm_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.buy_firm_id.dissect(buffer, index, packet, parent)

  -- Sell Firm Id: Unsigned Integer
  index, sell_firm_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sell_firm_id.dissect(buffer, index, packet, parent)

  -- Trade Source: Alpha
  index, trade_source = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.trade_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Indicative Price Quantity Message: This message provides auction information including the
-- theoretical opening price and quantity.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message = {}

-- Size: Indicative Price Quantity Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.size

-- Display: Indicative Price Quantity Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indicative Price Quantity Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Theoretical Opening Quantity: Unsigned Integer
  index, theoretical_opening_quantity = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- Best Bid: Signed Integer
  index, best_bid = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid.dissect(buffer, index, packet, parent)

  -- Best Offer: Signed Integer
  index, best_offer = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer.dissect(buffer, index, packet, parent)

  -- Theoretical Opening Price: Signed Integer
  index, theoretical_opening_price = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.theoretical_opening_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.cross_type.dissect(buffer, index, packet, parent)

  -- Best Bid Size: Unsigned Integer
  index, best_bid_size = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_bid_size.dissect(buffer, index, packet, parent)

  -- Best Offer Size: Unsigned Integer
  index, best_offer_size = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.best_offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indicative Price Quantity Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.indicative_price_quantity_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Replace Message: This message indicates when an order in the orderbook has been modified.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message = {}

-- Size: Order Replace Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.size

-- Display: Order Replace Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Number: Unsigned Integer
  index, original_order_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.original_order_number.dissect(buffer, index, packet, parent)

  -- New Order Number: Unsigned Integer
  index, new_order_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.new_order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Unsigned Integer
  index, quantity = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.dissect(buffer, index, packet, parent)

  -- Price: Signed Integer
  index, price = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_replace_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Delete Message: This message indicates when an order has been removed from the orderbook.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message = {}

-- Size: Order Delete Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.size

-- Display: Order Delete Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Unsigned Integer
  index, order_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_delete_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broken Trade Message: This message is sent when a trade is cancelled.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message = {}

-- Size: Broken Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.size

-- Display: Broken Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Match Number: Unsigned Integer
  index, match_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.broken_trade_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed With Price Message: This message is sent when an order on the book is executed in
-- whole or in part at a negotiated price different from the order price.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.size

-- Display: Order Executed With Price Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Unsigned Integer
  index, order_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Unsigned Integer
  index, executed_quantity = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Unsigned Integer
  index, match_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.dissect(buffer, index, packet, parent)

  -- Execution Price: Signed Integer
  index, execution_price = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.execution_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed Message: This message is sent when an order on the book is executed in whole or in
-- part.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message = {}

-- Size: Order Executed Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.size

-- Display: Order Executed Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Unsigned Integer
  index, order_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Unsigned Integer
  index, executed_quantity = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Unsigned Integer
  index, match_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.match_number.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.printable.dissect(buffer, index, packet, parent)

  -- Aggressor Firm Id: Unsigned Integer
  index, aggressor_firm_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.aggressor_firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.order_executed_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message: This message is sent when an order is added to the orderbook.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message = {}

-- Size: Add Order Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.size

-- Display: Add Order Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Unsigned Integer
  index, order_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_number.dissect(buffer, index, packet, parent)

  -- Order Verb: Alpha
  index, order_verb = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_verb.dissect(buffer, index, packet, parent)

  -- Quantity: Unsigned Integer
  index, quantity = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- Price: Signed Integer
  index, price = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price.dissect(buffer, index, packet, parent)

  -- Firm Id: Unsigned Integer
  index, firm_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.add_order_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Directory Message: This message provides reference information about system participants.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message = {}

-- Size: Firm Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.size

-- Display: Firm Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Firm Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Unsigned Integer
  index, firm_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_id.dissect(buffer, index, packet, parent)

  -- Firm Code: Alpha
  index, firm_code = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Firm Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.firm_directory_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Attribute Message: This message provides dynamic reference values for an orderbook.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message = {}

-- Size: Orderbook Attribute Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.size

-- Display: Orderbook Attribute Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Attribute Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- Attribute Value: Signed Integer
  index, attribute_value = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_value.dissect(buffer, index, packet, parent)

  -- Attribute Type: Alpha
  index, attribute_type = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.attribute_type.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Attribute Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook_attribute_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Trading Action Message: This message indicates the current trading state of an
-- orderbook.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message = {}

-- Size: Orderbook Trading Action Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.size

-- Display: Orderbook Trading Action Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Trading Action Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trading_state.dissect(buffer, index, packet, parent)

  -- Reason: Alpha
  index, reason = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Trading Action Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook_trading_action_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Directory Message: Orderbook Directory Messages are transmitted during the reference
-- data spin. Static data messages are sent at the beginning of the feed and contain exchange
-- reference information.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks.size

-- Display: Orderbook Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.isin.dissect(buffer, index, packet, parent)

  -- Security Code: Alpha
  index, security_code = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_code.dissect(buffer, index, packet, parent)

  -- Security Name: Alpha
  index, security_name = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.security_name.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.currency.dissect(buffer, index, packet, parent)

  -- Board: Alpha
  index, board = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.board.dissect(buffer, index, packet, parent)

  -- Product: Alpha
  index, product = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Unsigned Integer
  index, minimum_quantity = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Quantity Tick Size Table Id: Unsigned Integer
  index, quantity_tick_size_table_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Quantity Decimals: Unsigned Integer
  index, quantity_decimals = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_decimals.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Unsigned Integer
  index, price_tick_size_table_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Unsigned Integer
  index, price_decimals = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_decimals.dissect(buffer, index, packet, parent)

  -- Listing: Unsigned Integer
  index, listing = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.listing.dissect(buffer, index, packet, parent)

  -- Expiry: Unsigned Integer
  index, expiry = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.expiry.dissect(buffer, index, packet, parent)

  -- Asset Type: Alpha
  index, asset_type = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.asset_type.dissect(buffer, index, packet, parent)

  -- Settle Date: Unsigned Integer
  index, settle_date = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.settle_date.dissect(buffer, index, packet, parent)

  -- Reference Alpha 12: Alpha
  index, reference_alpha_12 = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reference_alpha_12.dissect(buffer, index, packet, parent)

  -- Remarks: Alpha
  index, remarks = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.remarks.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Directory Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.orderbook_directory_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quantity Tick Size Message: This message provides the quantity ticks (steps) for the orderbooks
-- in the system. It should be used as a lookup from Orderbook Directory [R] messages.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message = {}

-- Size: Quantity Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.size

-- Display: Quantity Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quantity Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Tick Size Table Id: Unsigned Integer
  index, tick_size_table_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Tick Size: Unsigned Integer
  index, tick_size = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.dissect(buffer, index, packet, parent)

  -- Quantity Start: Unsigned Integer
  index, quantity_start = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quantity Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.quantity_tick_size_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Price Tick Size Message: This message provides the price ticks (steps) for the orderbooks in the
-- system. It should be used as a lookup from Orderbook Directory [R] messages.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message = {}

-- Size: Price Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.size

-- Display: Price Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Tick Size Table Id: Unsigned Integer
  index, tick_size_table_id = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Tick Size: Unsigned Integer
  index, tick_size = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.tick_size.dissect(buffer, index, packet, parent)

  -- Price Start: Unsigned Integer
  index, price_start = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Tick Size Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.price_tick_size_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message: This message will be sent to provide information about events that are
-- scheduled or triggered by the system. Events may occur at Orderbook, Board, Board+Product or
-- System level.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message = {}

-- Size: System Event Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time.size

-- Display: System Event Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Unsigned Integer
  index, timestamp = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.composite_timestamp.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.group.dissect(buffer, index, packet, parent)

  -- Product: Alpha
  index, product = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.product.dissect(buffer, index, packet, parent)

  -- Orderbook: Unsigned Integer
  index, orderbook = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_code.dissect(buffer, index, packet, parent)

  -- Event Status: Alpha
  index, event_status = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.event_status.dissect(buffer, index, packet, parent)

  -- Scheduled Time: Unsigned Integer
  index, scheduled_time = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.scheduled_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.system_event_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Timestamp Message: This message is sent to provide the time since Epoch. It should be used in
-- combination with the Timestamp field of individual messages to determine the exact time for each
-- message.

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message = {}

-- Size: Timestamp Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.size

-- Display: Timestamp Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Timestamp Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanosecond: Unsigned Integer
  index, nanosecond = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.dissect(buffer, index, packet, parent)

  -- Store Nanosecond Value
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.current = nanosecond

  if not packet.visited then
    nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.current.nanosecond.last = nanosecond
  end

  return index
end

-- Dissect: Timestamp Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.timestamp_message, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message = {}

-- Dispatch: Sequenced Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message.dispatch = {
  ["T"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.timestamp_message.dissect,
  ["S"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.system_event_message.dissect,
  ["L"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.price_tick_size_message.dissect,
  ["M"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.quantity_tick_size_message.dissect,
  ["R"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_directory_message.dissect,
  ["H"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_trading_action_message.dissect,
  ["X"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.orderbook_attribute_message.dissect,
  ["F"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.firm_directory_message.dissect,
  ["A"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.add_order_message.dissect,
  ["E"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_message.dissect,
  ["C"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_executed_with_price_message.dissect,
  ["B"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.broken_trade_message.dissect,
  ["D"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_delete_message.dissect,
  ["U"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.order_replace_message.dissect,
  ["I"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.indicative_price_quantity_message.dissect,
  ["P"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.trade_message.dissect,
  ["N"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.news_message.dissect,
  ["Y"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_member_directory_message.dissect,
  ["Z"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.index_value_message.dissect,
}

-- Dissect: Sequenced Message
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.current)
      end
      local value = flow.sequence.next
      if value ~= nil then
        if memo == nil then
          memo = {}
          flow.sequence.frames[packet.number] = memo
        end
        memo[#memo + 1] = value
        flow.sequence.next = value + 1
        if show.sequences then
          local sequence = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_frame ~= packet.number or nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_occurrence >= #memo then
          nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_frame = packet.number
          nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_occurrence = 0
        end
        nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_occurrence = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_occurrence + 1
        local value = memo[nsxaustralia_nets_marketdatafeed_itch_v4_2_55.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 19 values
  index, sequenced_message_type = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 19 branches
  index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet = {}

-- Size: Login Rejected Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.size

-- Display: Login Rejected Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.login_rejected_packet, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet = {}

-- Size: Login Accepted Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.size

-- Display: Login Accepted Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Unsigned Ascii String
  index, accepted_sequence_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.login_accepted_packet, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet = {}

-- Calculate size of: Debug Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.debug_packet, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Branch

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_payload = {}

-- Dispatch: Server Payload
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_payload.dispatch = {
  ["+"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.dissect,
  ["A"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_accepted_packet.dissect,
  ["J"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_rejected_packet.dissect,
  ["S"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.sequenced_data_packet.dissect,
  ["H"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_heartbeat.dissect,
  ["Z"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.end_of_session.dissect,
}

-- Dissect: Server Payload
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Server Packet Header: Packet header of a packet sent by the server

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header = {}

-- Size: Server Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.size

-- Display: Server Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_packet_header, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Server Packet: SoupBinTCP Packet sent by the server

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet = {}

-- Verify required size of Tcp packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet_header.size
end

-- Dissect Server Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
    data.nanosecond.frames[packet.number] = data.nanosecond.last
  end
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.current = data.nanosecond.frames[packet.number]
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.logout_request = {}

-- Display: Logout Request
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_heartbeat = {}

-- Display: Client Heartbeat
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet = {}

-- Size: Login Request Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number.size

-- Display: Login Request Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Unsigned Ascii String
  index, requested_sequence_number = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.login_request_packet, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Branch

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_payload = {}

-- Dispatch: Client Payload
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_payload.dispatch = {
  ["+"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.debug_packet.dissect,
  ["L"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.login_request_packet.dissect,
  ["U"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.unsequenced_data_packet.dissect,
  ["R"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_heartbeat.dissect,
  ["O"] = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.logout_request.dissect,
}

-- Dissect: Client Payload
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet Header: Packet header of a packet sent by the client

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header = {}

-- Size: Client Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.size =
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.size + 
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.size

-- Display: Client Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_packet_header, buffer(offset, 0))
    local index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Client Packet: SoupBinTCP Packet sent by the client

nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet = {}

-- Verify required size of Tcp packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet_header.size
end

-- Dissect Client Packet
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.init()
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.accepted_sequence_number.current = nil
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.nanosecond.current = nil
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.current = nil
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.conversation.flows = {}
end

-- Connection roles for NsxAustralia Nets MarketDataFeed Itch 4.2.55: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.role = function(packet, buffer)
  if omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet.fingerprint(buffer) and nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for NsxAustralia Nets MarketDataFeed Itch 4.2.55
function omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.name

  local role = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55, buffer(), omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.description, "("..buffer:len().." Bytes)")
    return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55, buffer(), omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.description, "("..buffer:len().." Bytes)")
  return nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  -- Unsequenced Data Packet
  if client_packet_type == "U" then
    return true
  end

  -- Client Heartbeat
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if server_packet_type == "+" then
    return true
  end

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Sequenced Data Packet
  if server_packet_type == "S" then
    return true
  end

  -- Server Heartbeat
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NsxAustralia Nets MarketDataFeed Itch 4.2.55 (Tcp)
local function omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nsxaustralia_nets_marketdatafeed_itch_v4_2_55.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55
  omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NsxAustralia Nets MarketDataFeed Itch 4.2.55 (Tcp)
local function omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nsxaustralia_nets_marketdatafeed_itch_v4_2_55.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55
  omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NsxAustralia Nets MarketDataFeed Itch 4.2.55 (Tcp): apply the heuristic of the sender's connection role
local function omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55_tcp_heuristic(buffer, packet, parent)
  local role = nsxaustralia_nets_marketdatafeed_itch_v4_2_55.role(packet)
  local initiator = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55_tcp_initiator_heuristic
  local acceptor = omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nsxaustralia_nets_marketdatafeed_itch_v4_2_55.swap(packet)

  return false
end

-- Register Heuristics for NsxAustralia Nets MarketDataFeed Itch 4.2.55
omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55:register_heuristic("tcp", omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55_tcp_heuristic)

-- Register NsxAustralia Nets MarketDataFeed Itch 4.2.55 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nsxaustralia_nets_marketdatafeed_itch_v4_2_55)
