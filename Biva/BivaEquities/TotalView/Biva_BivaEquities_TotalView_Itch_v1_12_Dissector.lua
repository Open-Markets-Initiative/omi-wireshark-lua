-----------------------------------------------------------------------
-- Biva BivaEquities TotalView Itch v1.12 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Bolsa Institucional de Valores
--   Version: 1.12
--   Publication: Saturday, January 1, 2022
--   Model: Biva.BivaEquities.TotalView.Itch.v1.12
--   Specification: BIVA_X-Stream_External_ITCH_Specification_v1.12.0.pdf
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

-- Biva BivaEquities TotalView Itch 1.12 Protocol
local omi_biva_bivaequities_totalview_itch_v1_12 = Proto("Omi.Biva.BivaEquities.TotalView.Itch.v1.12", "Biva BivaEquities TotalView Itch 1.12")

-- Protocol table
local biva_bivaequities_totalview_itch_v1_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Biva BivaEquities TotalView Itch 1.12 Fields
omi_biva_bivaequities_totalview_itch_v1_12.fields.aggressor_participant_id = ProtoField.new("Aggressor Participant Id", "biva.bivaequities.totalview.itch.v1.12.aggressorparticipantid", ftypes.UINT32, nil, nil, nil, "Unique participant firm identifier for the aggressor order")
omi_biva_bivaequities_totalview_itch_v1_12.fields.best_bid = ProtoField.new("Best Bid", "biva.bivaequities.totalview.itch.v1.12.bestbid", ftypes.UINT32, nil, nil, nil, "The current best buy price")
omi_biva_bivaequities_totalview_itch_v1_12.fields.best_offer = ProtoField.new("Best Offer", "biva.bivaequities.totalview.itch.v1.12.bestoffer", ftypes.UINT32, nil, nil, nil, "The current best sell price")
omi_biva_bivaequities_totalview_itch_v1_12.fields.broken_trade_reason = ProtoField.new("Broken Trade Reason", "biva.bivaequities.totalview.itch.v1.12.brokentradereason", ftypes.STRING, nil, nil, nil, "The reason the trade was broken")
omi_biva_bivaequities_totalview_itch_v1_12.fields.buy_participant_id = ProtoField.new("Buy Participant Id", "biva.bivaequities.totalview.itch.v1.12.buyparticipantid", ftypes.UINT32, nil, nil, nil, "Unique participant firm identifier for the buyer")
omi_biva_bivaequities_totalview_itch_v1_12.fields.counterparty_participant_id = ProtoField.new("Counterparty Participant Id", "biva.bivaequities.totalview.itch.v1.12.counterpartyparticipantid", ftypes.UINT32, nil, nil, nil, "Unique participant firm identifier for the aggressor order")
omi_biva_bivaequities_totalview_itch_v1_12.fields.cross_type = ProtoField.new("Cross Type", "biva.bivaequities.totalview.itch.v1.12.crosstype", ftypes.STRING, nil, nil, nil, "Cross type code")
omi_biva_bivaequities_totalview_itch_v1_12.fields.currency = ProtoField.new("Currency", "biva.bivaequities.totalview.itch.v1.12.currency", ftypes.STRING, nil, nil, nil, "Trading currency")
omi_biva_bivaequities_totalview_itch_v1_12.fields.delisting_or_maturity_date = ProtoField.new("Delisting Or Maturity Date", "biva.bivaequities.totalview.itch.v1.12.delistingormaturitydate", ftypes.UINT32, nil, nil, nil, "Yyyymmdd, 0 represents no delisting date")
omi_biva_bivaequities_totalview_itch_v1_12.fields.delisting_time = ProtoField.new("Delisting Time", "biva.bivaequities.totalview.itch.v1.12.delistingtime", ftypes.UINT32, nil, nil, nil, "Hhmmss, ignore if delisting date is 0")
omi_biva_bivaequities_totalview_itch_v1_12.fields.event_code = ProtoField.new("Event Code", "biva.bivaequities.totalview.itch.v1.12.eventcode", ftypes.STRING)
omi_biva_bivaequities_totalview_itch_v1_12.fields.executed_quantity = ProtoField.new("Executed Quantity", "biva.bivaequities.totalview.itch.v1.12.executedquantity", ftypes.UINT64, nil, nil, nil, "The number of shares executed")
omi_biva_bivaequities_totalview_itch_v1_12.fields.execution_price = ProtoField.new("Execution Price", "biva.bivaequities.totalview.itch.v1.12.executionprice", ftypes.UINT32, nil, nil, nil, "The price at which the execution occurred")
omi_biva_bivaequities_totalview_itch_v1_12.fields.group = ProtoField.new("Group", "biva.bivaequities.totalview.itch.v1.12.group", ftypes.STRING, nil, nil, nil, "Id for symbol grouping Board level only")
omi_biva_bivaequities_totalview_itch_v1_12.fields.instrument = ProtoField.new("Instrument", "biva.bivaequities.totalview.itch.v1.12.instrument", ftypes.STRING, nil, nil, nil, "The instrument name")
omi_biva_bivaequities_totalview_itch_v1_12.fields.isin = ProtoField.new("Isin", "biva.bivaequities.totalview.itch.v1.12.isin", ftypes.STRING, nil, nil, nil, "Isin code")
omi_biva_bivaequities_totalview_itch_v1_12.fields.listing_exchange = ProtoField.new("Listing Exchange", "biva.bivaequities.totalview.itch.v1.12.listingexchange", ftypes.STRING, nil, nil, nil, "Identifies the security listing exchange")
omi_biva_bivaequities_totalview_itch_v1_12.fields.listing_type = ProtoField.new("Listing Type", "biva.bivaequities.totalview.itch.v1.12.listingtype", ftypes.STRING, nil, nil, nil, "Regular or Sub-Rm securities")
omi_biva_bivaequities_totalview_itch_v1_12.fields.match_number = ProtoField.new("Match Number", "biva.bivaequities.totalview.itch.v1.12.matchnumber", ftypes.UINT64, nil, nil, nil, "The unique match identifier")
omi_biva_bivaequities_totalview_itch_v1_12.fields.message_count = ProtoField.new("Message Count", "biva.bivaequities.totalview.itch.v1.12.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_biva_bivaequities_totalview_itch_v1_12.fields.message_length = ProtoField.new("Message Length", "biva.bivaequities.totalview.itch.v1.12.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_biva_bivaequities_totalview_itch_v1_12.fields.message_type = ProtoField.new("Message Type", "biva.bivaequities.totalview.itch.v1.12.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_biva_bivaequities_totalview_itch_v1_12.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "biva.bivaequities.totalview.itch.v1.12.minimumquantity", ftypes.UINT64)
omi_biva_bivaequities_totalview_itch_v1_12.fields.nanoseconds = ProtoField.new("Nanoseconds", "biva.bivaequities.totalview.itch.v1.12.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds since last Time Stamp seconds message")
omi_biva_bivaequities_totalview_itch_v1_12.fields.new_order_number = ProtoField.new("New Order Number", "biva.bivaequities.totalview.itch.v1.12.newordernumber", ftypes.UINT64, nil, nil, nil, "The new reference number for the order at the time of replacement")
omi_biva_bivaequities_totalview_itch_v1_12.fields.order_number = ProtoField.new("Order Number", "biva.bivaequities.totalview.itch.v1.12.ordernumber", ftypes.UINT64, nil, nil, nil, "Unique reference number assigned to the new order, zero indicates a reference price update")
omi_biva_bivaequities_totalview_itch_v1_12.fields.order_verb = ProtoField.new("Order Verb", "biva.bivaequities.totalview.itch.v1.12.orderverb", ftypes.STRING, nil, nil, nil, "Buy or Sell, blank if reference price update")
omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook = ProtoField.new("Orderbook", "biva.bivaequities.totalview.itch.v1.12.orderbook", ftypes.UINT32, nil, nil, nil, "Used to identify if the event applies to a single orderbook within the Group")
omi_biva_bivaequities_totalview_itch_v1_12.fields.original_order_number = ProtoField.new("Original Order Number", "biva.bivaequities.totalview.itch.v1.12.originalordernumber", ftypes.UINT64, nil, nil, nil, "The original order number of the order being replaced")
omi_biva_bivaequities_totalview_itch_v1_12.fields.participant_code = ProtoField.new("Participant Code", "biva.bivaequities.totalview.itch.v1.12.participantcode", ftypes.STRING, nil, nil, nil, "Company participant code")
omi_biva_bivaequities_totalview_itch_v1_12.fields.participant_id = ProtoField.new("Participant Id", "biva.bivaequities.totalview.itch.v1.12.participantid", ftypes.UINT32, nil, nil, nil, "Unique identifier for the market participant")
omi_biva_bivaequities_totalview_itch_v1_12.fields.price = ProtoField.new("Price", "biva.bivaequities.totalview.itch.v1.12.price", ftypes.UINT32, nil, nil, nil, "The price of the new order, 0x7FFFFFFF for a market order")
omi_biva_bivaequities_totalview_itch_v1_12.fields.price_decimals = ProtoField.new("Price Decimals", "biva.bivaequities.totalview.itch.v1.12.pricedecimals", ftypes.UINT32)
omi_biva_bivaequities_totalview_itch_v1_12.fields.price_start = ProtoField.new("Price Start", "biva.bivaequities.totalview.itch.v1.12.pricestart", ftypes.UINT32, nil, nil, nil, "Start of price for this tick size")
omi_biva_bivaequities_totalview_itch_v1_12.fields.price_tick_size = ProtoField.new("Price Tick Size", "biva.bivaequities.totalview.itch.v1.12.priceticksize", ftypes.UINT32)
omi_biva_bivaequities_totalview_itch_v1_12.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "biva.bivaequities.totalview.itch.v1.12.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Price tick size table cross reference")
omi_biva_bivaequities_totalview_itch_v1_12.fields.price_type = ProtoField.new("Price Type", "biva.bivaequities.totalview.itch.v1.12.pricetype", ftypes.STRING, nil, nil, nil, "Reference price type")
omi_biva_bivaequities_totalview_itch_v1_12.fields.printable = ProtoField.new("Printable", "biva.bivaequities.totalview.itch.v1.12.printable", ftypes.STRING, nil, nil, nil, "Indicates if the execution should be reflected in volume calculations")
omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity = ProtoField.new("Quantity", "biva.bivaequities.totalview.itch.v1.12.quantity", ftypes.UINT64, nil, nil, nil, "Total quantity of the order being added to the book")
omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_decimals = ProtoField.new("Quantity Decimals", "biva.bivaequities.totalview.itch.v1.12.quantitydecimals", ftypes.UINT32)
omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_start = ProtoField.new("Quantity Start", "biva.bivaequities.totalview.itch.v1.12.quantitystart", ftypes.UINT64, nil, nil, nil, "Start of quantity for this tick size")
omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_tick_size = ProtoField.new("Quantity Tick Size", "biva.bivaequities.totalview.itch.v1.12.quantityticksize", ftypes.UINT64)
omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_tick_size_table_id = ProtoField.new("Quantity Tick Size Table Id", "biva.bivaequities.totalview.itch.v1.12.quantityticksizetableid", ftypes.UINT32, nil, nil, nil, "Quantity tick size table cross reference")
omi_biva_bivaequities_totalview_itch_v1_12.fields.quotation_basis = ProtoField.new("Quotation Basis", "biva.bivaequities.totalview.itch.v1.12.quotationbasis", ftypes.STRING, nil, nil, nil, "Quotation basis indicator, blank if not set")
omi_biva_bivaequities_totalview_itch_v1_12.fields.reference_price = ProtoField.new("Reference Price", "biva.bivaequities.totalview.itch.v1.12.referenceprice", ftypes.UINT32, nil, nil, nil, "The reference price, 0x7FFFFFFF when unavailable")
omi_biva_bivaequities_totalview_itch_v1_12.fields.reference_price_reason = ProtoField.new("Reference Price Reason", "biva.bivaequities.totalview.itch.v1.12.referencepricereason", ftypes.STRING)
omi_biva_bivaequities_totalview_itch_v1_12.fields.sec_code = ProtoField.new("Sec Code", "biva.bivaequities.totalview.itch.v1.12.seccode", ftypes.STRING, nil, nil, nil, "Security code")
omi_biva_bivaequities_totalview_itch_v1_12.fields.second = ProtoField.new("Second", "biva.bivaequities.totalview.itch.v1.12.second", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight of the first day of the system cycle")
omi_biva_bivaequities_totalview_itch_v1_12.fields.sell_participant_id = ProtoField.new("Sell Participant Id", "biva.bivaequities.totalview.itch.v1.12.sellparticipantid", ftypes.UINT32, nil, nil, nil, "Unique participant firm identifier for the seller")
omi_biva_bivaequities_totalview_itch_v1_12.fields.sequence_number = ProtoField.new("Sequence Number", "biva.bivaequities.totalview.itch.v1.12.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_biva_bivaequities_totalview_itch_v1_12.fields.session = ProtoField.new("Session", "biva.bivaequities.totalview.itch.v1.12.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_biva_bivaequities_totalview_itch_v1_12.fields.stat_update = ProtoField.new("Stat Update", "biva.bivaequities.totalview.itch.v1.12.statupdate", ftypes.STRING, nil, nil, nil, "Indicates which stats are updated by this trade")
omi_biva_bivaequities_totalview_itch_v1_12.fields.theoretical_opening_price = ProtoField.new("Theoretical Opening Price", "biva.bivaequities.totalview.itch.v1.12.theoreticalopeningprice", ftypes.UINT32, nil, nil, nil, "The current opening price for this orderbook")
omi_biva_bivaequities_totalview_itch_v1_12.fields.theoretical_opening_quantity = ProtoField.new("Theoretical Opening Quantity", "biva.bivaequities.totalview.itch.v1.12.theoreticalopeningquantity", ftypes.UINT64, nil, nil, nil, "Total quantity eligible to be matched at the current Theoretical Opening Price")
omi_biva_bivaequities_totalview_itch_v1_12.fields.tick_size_table_id = ProtoField.new("Tick Size Table Id", "biva.bivaequities.totalview.itch.v1.12.ticksizetableid", ftypes.UINT32, nil, nil, nil, "Indicates the Tick Size Table id")
omi_biva_bivaequities_totalview_itch_v1_12.fields.trade_indicator = ProtoField.new("Trade Indicator", "biva.bivaequities.totalview.itch.v1.12.tradeindicator", ftypes.STRING, nil, nil, nil, "Regular trade or unintentional self-cross")
omi_biva_bivaequities_totalview_itch_v1_12.fields.trading_action_reason = ProtoField.new("Trading Action Reason", "biva.bivaequities.totalview.itch.v1.12.tradingactionreason", ftypes.STRING)
omi_biva_bivaequities_totalview_itch_v1_12.fields.trading_state = ProtoField.new("Trading State", "biva.bivaequities.totalview.itch.v1.12.tradingstate", ftypes.STRING, nil, nil, nil, "Current trading state for orderbook")
omi_biva_bivaequities_totalview_itch_v1_12.fields.turnover_ratio = ProtoField.new("Turnover Ratio", "biva.bivaequities.totalview.itch.v1.12.turnoverratio", ftypes.STRING, nil, nil, nil, "High, Medium or Low, blank if Opel-W")

-- Biva BivaEquities TotalView Itch 1.12 Framing
omi_biva_bivaequities_totalview_itch_v1_12.fields.message = ProtoField.new("Message", "biva.bivaequities.totalview.itch.v1.12.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_biva_bivaequities_totalview_itch_v1_12.fields.message_header = ProtoField.new("Message Header", "biva.bivaequities.totalview.itch.v1.12.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_biva_bivaequities_totalview_itch_v1_12.fields.packet = ProtoField.new("Packet", "biva.bivaequities.totalview.itch.v1.12.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_biva_bivaequities_totalview_itch_v1_12.fields.packet_header = ProtoField.new("Packet Header", "biva.bivaequities.totalview.itch.v1.12.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Biva BivaEquities TotalView 1.12 Application Messages
omi_biva_bivaequities_totalview_itch_v1_12.fields.add_order_message = ProtoField.new("Add Order Message", "biva.bivaequities.totalview.itch.v1.12.addordermessage", ftypes.STRING)
omi_biva_bivaequities_totalview_itch_v1_12.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "biva.bivaequities.totalview.itch.v1.12.brokentrademessage", ftypes.STRING, nil, nil, nil, "Busted trade message")
omi_biva_bivaequities_totalview_itch_v1_12.fields.indicative_price_quantity_message = ProtoField.new("Indicative Price Quantity Message", "biva.bivaequities.totalview.itch.v1.12.indicativepricequantitymessage", ftypes.STRING)
omi_biva_bivaequities_totalview_itch_v1_12.fields.order_delete_message = ProtoField.new("Order Delete Message", "biva.bivaequities.totalview.itch.v1.12.orderdeletemessage", ftypes.STRING, nil, nil, nil, "Delete order")
omi_biva_bivaequities_totalview_itch_v1_12.fields.order_executed_message = ProtoField.new("Order Executed Message", "biva.bivaequities.totalview.itch.v1.12.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order executed")
omi_biva_bivaequities_totalview_itch_v1_12.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "biva.bivaequities.totalview.itch.v1.12.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "Order executed with price")
omi_biva_bivaequities_totalview_itch_v1_12.fields.order_replace_message = ProtoField.new("Order Replace Message", "biva.bivaequities.totalview.itch.v1.12.orderreplacemessage", ftypes.STRING, nil, nil, nil, "Updated order")
omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "biva.bivaequities.totalview.itch.v1.12.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "Orderbook directory")
omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook_reference_price_message = ProtoField.new("Orderbook Reference Price Message", "biva.bivaequities.totalview.itch.v1.12.orderbookreferencepricemessage", ftypes.STRING)
omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook_trading_action_message = ProtoField.new("Orderbook Trading Action Message", "biva.bivaequities.totalview.itch.v1.12.orderbooktradingactionmessage", ftypes.STRING, nil, nil, nil, "Trading action message")
omi_biva_bivaequities_totalview_itch_v1_12.fields.participant_directory_message = ProtoField.new("Participant Directory Message", "biva.bivaequities.totalview.itch.v1.12.participantdirectorymessage", ftypes.STRING, nil, nil, nil, "Participant directory")
omi_biva_bivaequities_totalview_itch_v1_12.fields.price_tick_size_message = ProtoField.new("Price Tick Size Message", "biva.bivaequities.totalview.itch.v1.12.priceticksizemessage", ftypes.STRING, nil, nil, nil, "Orderbook price tick table")
omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_tick_size_message = ProtoField.new("Quantity Tick Size Message", "biva.bivaequities.totalview.itch.v1.12.quantityticksizemessage", ftypes.STRING, nil, nil, nil, "Orderbook quantity tick table")
omi_biva_bivaequities_totalview_itch_v1_12.fields.system_event_message = ProtoField.new("System Event Message", "biva.bivaequities.totalview.itch.v1.12.systemeventmessage", ftypes.STRING)
omi_biva_bivaequities_totalview_itch_v1_12.fields.time_stamp_seconds_message = ProtoField.new("Time Stamp Seconds Message", "biva.bivaequities.totalview.itch.v1.12.timestampsecondsmessage", ftypes.STRING, nil, nil, nil, "Itch timestamp, number of seconds since midnight of the system start")
omi_biva_bivaequities_totalview_itch_v1_12.fields.trade_message = ProtoField.new("Trade Message", "biva.bivaequities.totalview.itch.v1.12.trademessage", ftypes.STRING)

-- Biva BivaEquities TotalView 1.12 Session Messages
omi_biva_bivaequities_totalview_itch_v1_12.fields.end_of_session = ProtoField.new("End Of Session", "biva.bivaequities.totalview.itch.v1.12.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_biva_bivaequities_totalview_itch_v1_12.fields.heartbeat = ProtoField.new("Heartbeat", "biva.bivaequities.totalview.itch.v1.12.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Biva BivaEquities TotalView Itch 1.12 Generated Fields
omi_biva_bivaequities_totalview_itch_v1_12.fields.message_index = ProtoField.new("Message Index", "biva.bivaequities.totalview.itch.v1.12.messageindex", ftypes.UINT16)
omi_biva_bivaequities_totalview_itch_v1_12.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "biva.bivaequities.totalview.itch.v1.12.messagesequencenumber", ftypes.UINT64)
omi_biva_bivaequities_totalview_itch_v1_12.fields.timestamp = ProtoField.new("Timestamp", "biva.bivaequities.totalview.itch.v1.12.timestamp", ftypes.UINT64)
omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_execution_price = ProtoField.new("Scaled Execution Price", "biva.bivaequities.totalview.itch.v1.12.scaledexecutionprice", ftypes.DOUBLE)
omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_price = ProtoField.new("Scaled Price", "biva.bivaequities.totalview.itch.v1.12.scaledprice", ftypes.DOUBLE)
omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_reference_price = ProtoField.new("Scaled Reference Price", "biva.bivaequities.totalview.itch.v1.12.scaledreferenceprice", ftypes.DOUBLE)
omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_theoretical_opening_price = ProtoField.new("Scaled Theoretical Opening Price", "biva.bivaequities.totalview.itch.v1.12.scaledtheoreticalopeningprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Biva BivaEquities TotalView Itch 1.12 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
biva_bivaequities_totalview_itch_v1_12.timestamp_format = 3

-- Scaled Reference Price format (true = decimal-scaled, false = raw mantissa)
biva_bivaequities_totalview_itch_v1_12.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Biva BivaEquities TotalView Itch 1.12 Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Biva BivaEquities TotalView Itch 1.12 Show Options
omi_biva_bivaequities_totalview_itch_v1_12.prefs.resolve_records = Pref.bool("Orderbook Directory Message", show.records, "Cache records and resolve cross-packet lookups")
omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_biva_bivaequities_totalview_itch_v1_12.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_biva_bivaequities_totalview_itch_v1_12.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_biva_bivaequities_totalview_itch_v1_12.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.resolve_records then
    show.records = omi_biva_bivaequities_totalview_itch_v1_12.prefs.resolve_records
  end
  if show.application_messages ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_application_messages then
    show.application_messages = omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_application_messages
  end
  if show.headers ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_headers then
    show.headers = omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_headers
  end
  if show.structs ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_structs then
    show.structs = omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_structs
  end
  if show.indexes ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_indexes then
    show.indexes = omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_indexes
  end
  if show.sequences ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_sequences then
    show.sequences = omi_biva_bivaequities_totalview_itch_v1_12.prefs.show_sequences
  end
  if biva_bivaequities_totalview_itch_v1_12.format_decimals ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.format_decimals then
    biva_bivaequities_totalview_itch_v1_12.format_decimals = omi_biva_bivaequities_totalview_itch_v1_12.prefs.format_decimals
  end
  if biva_bivaequities_totalview_itch_v1_12.timestamp_format ~= omi_biva_bivaequities_totalview_itch_v1_12.prefs.timestamp_format then
    biva_bivaequities_totalview_itch_v1_12.timestamp_format = omi_biva_bivaequities_totalview_itch_v1_12.prefs.timestamp_format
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
biva_bivaequities_totalview_itch_v1_12.conversation = {}
biva_bivaequities_totalview_itch_v1_12.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
biva_bivaequities_totalview_itch_v1_12.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
biva_bivaequities_totalview_itch_v1_12.conversation.data = function(packet)
  local key = biva_bivaequities_totalview_itch_v1_12.conversation.key(packet)
  local data = biva_bivaequities_totalview_itch_v1_12.conversation.flows[key]
  if data == nil then
    data = { second = { last = nil, frames = {} }, orderbook_directory_message = {} }
    biva_bivaequities_totalview_itch_v1_12.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
biva_bivaequities_totalview_itch_v1_12.conversation.current = nil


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
-- Biva BivaEquities TotalView Itch 1.12 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Aggressor Participant Id: Unique participant firm identifier for the aggressor order

biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id = {}

-- Size: Aggressor Participant Id
biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.size = 4

-- Parse: Aggressor Participant Id
biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.parse = TvbRange.uint

-- Display: Aggressor Participant Id
biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.display = function(value)
  return "Aggressor Participant Id: "..value
end

-- Dissect: Aggressor Participant Id
biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.aggressor_participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Bid: The current best buy price

biva_bivaequities_totalview_itch_v1_12.best_bid = {}

-- Size: Best Bid
biva_bivaequities_totalview_itch_v1_12.best_bid.size = 4

-- Parse: Best Bid
biva_bivaequities_totalview_itch_v1_12.best_bid.parse = TvbRange.uint

-- Display: Best Bid
biva_bivaequities_totalview_itch_v1_12.best_bid.display = function(value)
  return "Best Bid: "..value
end

-- Dissect: Best Bid
biva_bivaequities_totalview_itch_v1_12.best_bid.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.best_bid.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.best_bid.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.best_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.best_bid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Offer: The current best sell price

biva_bivaequities_totalview_itch_v1_12.best_offer = {}

-- Size: Best Offer
biva_bivaequities_totalview_itch_v1_12.best_offer.size = 4

-- Parse: Best Offer
biva_bivaequities_totalview_itch_v1_12.best_offer.parse = TvbRange.uint

-- Display: Best Offer
biva_bivaequities_totalview_itch_v1_12.best_offer.display = function(value)
  return "Best Offer: "..value
end

-- Dissect: Best Offer
biva_bivaequities_totalview_itch_v1_12.best_offer.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.best_offer.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.best_offer.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.best_offer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.best_offer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broken Trade Reason: The reason the trade was broken

biva_bivaequities_totalview_itch_v1_12.broken_trade_reason = {}

-- Size: Broken Trade Reason
biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.size = 1

-- Parse: Broken Trade Reason
biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.parse = TvbRange.string

-- Display: Broken Trade Reason
biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.labels = {
  ["S"] = "Broken Trade Reason: Supervisory (S)",
}

biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.labels[value] or "Broken Trade Reason: Unknown("..value..")"
end

-- Dissect: Broken Trade Reason
biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.broken_trade_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Participant Id: Unique participant firm identifier for the buyer

biva_bivaequities_totalview_itch_v1_12.buy_participant_id = {}

-- Size: Buy Participant Id
biva_bivaequities_totalview_itch_v1_12.buy_participant_id.size = 4

-- Parse: Buy Participant Id
biva_bivaequities_totalview_itch_v1_12.buy_participant_id.parse = TvbRange.uint

-- Display: Buy Participant Id
biva_bivaequities_totalview_itch_v1_12.buy_participant_id.display = function(value)
  return "Buy Participant Id: "..value
end

-- Dissect: Buy Participant Id
biva_bivaequities_totalview_itch_v1_12.buy_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.buy_participant_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.buy_participant_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.buy_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.buy_participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counterparty Participant Id: Unique participant firm identifier for the aggressor order

biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id = {}

-- Size: Counterparty Participant Id
biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.size = 4

-- Parse: Counterparty Participant Id
biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.parse = TvbRange.uint

-- Display: Counterparty Participant Id
biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.display = function(value)
  return "Counterparty Participant Id: "..value
end

-- Dissect: Counterparty Participant Id
biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.counterparty_participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type: Cross type code

biva_bivaequities_totalview_itch_v1_12.cross_type = {}

-- Size: Cross Type
biva_bivaequities_totalview_itch_v1_12.cross_type.size = 1

-- Parse: Cross Type
biva_bivaequities_totalview_itch_v1_12.cross_type.parse = TvbRange.string

-- Display: Cross Type
biva_bivaequities_totalview_itch_v1_12.cross_type.labels = {
  ["O"] = "Cross Type: Pre Opening Session (O)",
  ["I"] = "Cross Type: Intraday Auction (I)",
}

biva_bivaequities_totalview_itch_v1_12.cross_type.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
biva_bivaequities_totalview_itch_v1_12.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.cross_type.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.cross_type.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency: Trading currency

biva_bivaequities_totalview_itch_v1_12.currency = {}

-- Size: Currency
biva_bivaequities_totalview_itch_v1_12.currency.size = 3

-- Display: Currency
biva_bivaequities_totalview_itch_v1_12.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
biva_bivaequities_totalview_itch_v1_12.currency.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delisting Or Maturity Date: Yyyymmdd, 0 represents no delisting date

biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date = {}

-- Size: Delisting Or Maturity Date
biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.size = 4

-- Parse: Delisting Or Maturity Date
biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.parse = TvbRange.uint

-- Display: Delisting Or Maturity Date
biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Delisting Or Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Delisting Or Maturity Date
biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.delisting_or_maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delisting Time: Hhmmss, ignore if delisting date is 0

biva_bivaequities_totalview_itch_v1_12.delisting_time = {}

-- Size: Delisting Time
biva_bivaequities_totalview_itch_v1_12.delisting_time.size = 4

-- Parse: Delisting Time
biva_bivaequities_totalview_itch_v1_12.delisting_time.parse = TvbRange.uint

-- Display: Delisting Time
biva_bivaequities_totalview_itch_v1_12.delisting_time.display = function(value)
  local hour = math.floor(value / 10000)
  local minute = math.floor(value / 100) % 100
  local second = value % 100

  return string.format("Delisting Time: %02d:%02d:%02d", hour, minute, second)
end

-- Dissect: Delisting Time
biva_bivaequities_totalview_itch_v1_12.delisting_time.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.delisting_time.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.delisting_time.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.delisting_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.delisting_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Code

biva_bivaequities_totalview_itch_v1_12.event_code = {}

-- Size: Event Code
biva_bivaequities_totalview_itch_v1_12.event_code.size = 1

-- Parse: Event Code
biva_bivaequities_totalview_itch_v1_12.event_code.parse = TvbRange.string

-- Display: Event Code
biva_bivaequities_totalview_itch_v1_12.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["V"] = "Event Code: Scheduled Auction Starts (V)",
  ["U"] = "Event Code: Scheduled Auction Closes (U)",
  ["P"] = "Event Code: Start Of Post Close Session (P)",
  ["T"] = "Event Code: End Of Post Close Session (T)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

biva_bivaequities_totalview_itch_v1_12.event_code.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
biva_bivaequities_totalview_itch_v1_12.event_code.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.event_code.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.event_code.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Quantity: The number of shares executed

biva_bivaequities_totalview_itch_v1_12.executed_quantity = {}

-- Size: Executed Quantity
biva_bivaequities_totalview_itch_v1_12.executed_quantity.size = 8

-- Parse: Executed Quantity
biva_bivaequities_totalview_itch_v1_12.executed_quantity.parse = TvbRange.uint64

-- Display: Executed Quantity
biva_bivaequities_totalview_itch_v1_12.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
biva_bivaequities_totalview_itch_v1_12.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.executed_quantity.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.executed_quantity.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Price: The price at which the execution occurred

biva_bivaequities_totalview_itch_v1_12.execution_price = {}

-- Size: Execution Price
biva_bivaequities_totalview_itch_v1_12.execution_price.size = 4

-- Parse: Execution Price
biva_bivaequities_totalview_itch_v1_12.execution_price.parse = TvbRange.uint

-- Display: Execution Price
biva_bivaequities_totalview_itch_v1_12.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Dissect: Execution Price
biva_bivaequities_totalview_itch_v1_12.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.execution_price.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.execution_price.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.execution_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group: Id for symbol grouping Board level only

biva_bivaequities_totalview_itch_v1_12.group = {}

-- Size: Group
biva_bivaequities_totalview_itch_v1_12.group.size = 8

-- Display: Group
biva_bivaequities_totalview_itch_v1_12.group.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Group: No Value"
  end

  return "Group: "..value
end

-- Dissect: Group
biva_bivaequities_totalview_itch_v1_12.group.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.group.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Group: No Value"
  end

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument: The instrument name

biva_bivaequities_totalview_itch_v1_12.instrument = {}

-- Size: Instrument
biva_bivaequities_totalview_itch_v1_12.instrument.size = 12

-- Display: Instrument
biva_bivaequities_totalview_itch_v1_12.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
biva_bivaequities_totalview_itch_v1_12.instrument.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.instrument.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.instrument, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin: Isin code

biva_bivaequities_totalview_itch_v1_12.isin = {}

-- Size: Isin
biva_bivaequities_totalview_itch_v1_12.isin.size = 12

-- Display: Isin
biva_bivaequities_totalview_itch_v1_12.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
biva_bivaequities_totalview_itch_v1_12.isin.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.isin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Exchange: Identifies the security listing exchange

biva_bivaequities_totalview_itch_v1_12.listing_exchange = {}

-- Size: Listing Exchange
biva_bivaequities_totalview_itch_v1_12.listing_exchange.size = 4

-- Display: Listing Exchange
biva_bivaequities_totalview_itch_v1_12.listing_exchange.display = function(value)
  return "Listing Exchange: "..value
end

-- Dissect: Listing Exchange
biva_bivaequities_totalview_itch_v1_12.listing_exchange.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.listing_exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.listing_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.listing_exchange, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Type: Regular or Sub-Rm securities

biva_bivaequities_totalview_itch_v1_12.listing_type = {}

-- Size: Listing Type
biva_bivaequities_totalview_itch_v1_12.listing_type.size = 1

-- Parse: Listing Type
biva_bivaequities_totalview_itch_v1_12.listing_type.parse = TvbRange.string

-- Display: Listing Type
biva_bivaequities_totalview_itch_v1_12.listing_type.labels = {
  ["R"] = "Listing Type: Regular Securities (R)",
  ["S"] = "Listing Type: Sub Rm Securities (S)",
}

biva_bivaequities_totalview_itch_v1_12.listing_type.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.listing_type.labels[value] or "Listing Type: Unknown("..value..")"
end

-- Dissect: Listing Type
biva_bivaequities_totalview_itch_v1_12.listing_type.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.listing_type.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.listing_type.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.listing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.listing_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Number: The unique match identifier

biva_bivaequities_totalview_itch_v1_12.match_number = {}

-- Size: Match Number
biva_bivaequities_totalview_itch_v1_12.match_number.size = 8

-- Parse: Match Number
biva_bivaequities_totalview_itch_v1_12.match_number.parse = TvbRange.uint64

-- Display: Match Number
biva_bivaequities_totalview_itch_v1_12.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
biva_bivaequities_totalview_itch_v1_12.match_number.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.match_number.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.match_number.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.match_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: Number of messages to follow this header

biva_bivaequities_totalview_itch_v1_12.message_count = {}

-- Size: Message Count
biva_bivaequities_totalview_itch_v1_12.message_count.size = 2

-- Parse: Message Count
biva_bivaequities_totalview_itch_v1_12.message_count.parse = TvbRange.uint

-- Display: Message Count
biva_bivaequities_totalview_itch_v1_12.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
biva_bivaequities_totalview_itch_v1_12.message_count.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.message_count.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.message_count.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of data message not including this field

biva_bivaequities_totalview_itch_v1_12.message_length = {}

-- Size: Message Length
biva_bivaequities_totalview_itch_v1_12.message_length.size = 2

-- Parse: Message Length
biva_bivaequities_totalview_itch_v1_12.message_length.parse = TvbRange.uint

-- Display: Message Length
biva_bivaequities_totalview_itch_v1_12.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
biva_bivaequities_totalview_itch_v1_12.message_length.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.message_length.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.message_length.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

biva_bivaequities_totalview_itch_v1_12.message_type = {}

-- Size: Message Type
biva_bivaequities_totalview_itch_v1_12.message_type.size = 1

-- Parse: Message Type
biva_bivaequities_totalview_itch_v1_12.message_type.parse = TvbRange.string

-- Display: Message Type
biva_bivaequities_totalview_itch_v1_12.message_type.labels = {
  ["T"] = "Message Type: Time Stamp Seconds Message (T)",
  ["S"] = "Message Type: System Event Message (S)",
  ["L"] = "Message Type: Price Tick Size Message (L)",
  ["M"] = "Message Type: Quantity Tick Size Message (M)",
  ["R"] = "Message Type: Orderbook Directory Message (R)",
  ["F"] = "Message Type: Participant Directory Message (F)",
  ["H"] = "Message Type: Orderbook Trading Action Message (H)",
  ["X"] = "Message Type: Orderbook Reference Price Message (X)",
  ["A"] = "Message Type: Add Order Message (A)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["P"] = "Message Type: Trade Message (P)",
  ["B"] = "Message Type: Broken Trade Message (B)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["I"] = "Message Type: Indicative Price Quantity Message (I)",
}

biva_bivaequities_totalview_itch_v1_12.message_type.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
biva_bivaequities_totalview_itch_v1_12.message_type.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.message_type.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.message_type.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Quantity

biva_bivaequities_totalview_itch_v1_12.minimum_quantity = {}

-- Size: Minimum Quantity
biva_bivaequities_totalview_itch_v1_12.minimum_quantity.size = 8

-- Parse: Minimum Quantity
biva_bivaequities_totalview_itch_v1_12.minimum_quantity.parse = TvbRange.uint64

-- Display: Minimum Quantity
biva_bivaequities_totalview_itch_v1_12.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
biva_bivaequities_totalview_itch_v1_12.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.minimum_quantity.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.minimum_quantity.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: Nanoseconds since last Time Stamp seconds message

biva_bivaequities_totalview_itch_v1_12.nanoseconds = {}

-- Size: Nanoseconds
biva_bivaequities_totalview_itch_v1_12.nanoseconds.size = 4

-- Parse: Nanoseconds
biva_bivaequities_totalview_itch_v1_12.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
biva_bivaequities_totalview_itch_v1_12.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
biva_bivaequities_totalview_itch_v1_12.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.nanoseconds.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.nanoseconds.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Order Number: The new reference number for the order at the time of replacement

biva_bivaequities_totalview_itch_v1_12.new_order_number = {}

-- Size: New Order Number
biva_bivaequities_totalview_itch_v1_12.new_order_number.size = 8

-- Parse: New Order Number
biva_bivaequities_totalview_itch_v1_12.new_order_number.parse = TvbRange.uint64

-- Display: New Order Number
biva_bivaequities_totalview_itch_v1_12.new_order_number.display = function(value)
  return "New Order Number: "..value
end

-- Dissect: New Order Number
biva_bivaequities_totalview_itch_v1_12.new_order_number.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.new_order_number.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.new_order_number.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.new_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.new_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Number: Unique reference number assigned to the new order, zero indicates a reference price
-- update

biva_bivaequities_totalview_itch_v1_12.order_number = {}

-- Size: Order Number
biva_bivaequities_totalview_itch_v1_12.order_number.size = 8

-- Parse: Order Number
biva_bivaequities_totalview_itch_v1_12.order_number.parse = TvbRange.uint64

-- Display: Order Number
biva_bivaequities_totalview_itch_v1_12.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
biva_bivaequities_totalview_itch_v1_12.order_number.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.order_number.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.order_number.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Verb: Buy or Sell, blank if reference price update

biva_bivaequities_totalview_itch_v1_12.order_verb = {}

-- Size: Order Verb
biva_bivaequities_totalview_itch_v1_12.order_verb.size = 1

-- Display: Order Verb
biva_bivaequities_totalview_itch_v1_12.order_verb.labels = {
  ["B"] = "Order Verb: Buy (B)",
  ["S"] = "Order Verb: Sell (S)",
}

biva_bivaequities_totalview_itch_v1_12.order_verb.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.order_verb.labels[value] or "Order Verb: Unknown("..value..")"
end

-- Dissect: Order Verb
biva_bivaequities_totalview_itch_v1_12.order_verb.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.order_verb.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = biva_bivaequities_totalview_itch_v1_12.order_verb.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Order Verb: No Value"
  end

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.order_verb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook: Used to identify if the event applies to a single orderbook within the Group

biva_bivaequities_totalview_itch_v1_12.orderbook = {}

-- Size: Orderbook
biva_bivaequities_totalview_itch_v1_12.orderbook.size = 4

-- Parse: Orderbook
biva_bivaequities_totalview_itch_v1_12.orderbook.parse = TvbRange.uint

-- Lookup: Orderbook
biva_bivaequities_totalview_itch_v1_12.orderbook.lookup = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.orderbook.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.orderbook.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.orderbook.display(value, buffer, offset, packet, parent)

  if not show.records then
    biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.current = nil
    tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook, range, value, display)

    return offset + length, value
  end

  -- Lookup Orderbook Directory Message record
  local record = biva_bivaequities_totalview_itch_v1_12.conversation.current.orderbook_directory_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.current = record
  if record ~= nil and record.isin ~= nil then
    display = "Orderbook: " .. tostring(record.isin) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook, range, value, display)

  if record ~= nil then
    if record.isin ~= nil then
      local entry_isin = tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.isin, record.isin)
      tree.set_generated(entry_isin)
    end
    if record.price_decimals ~= nil then
      local entry_price_decimals = tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.price_decimals, record.price_decimals)
      tree.set_generated(entry_price_decimals)
    end
  end

  return offset + length, value, record
end

-- Display: Orderbook
biva_bivaequities_totalview_itch_v1_12.orderbook.display = function(value)
  return "Orderbook: "..value
end

-- Dissect: Orderbook
biva_bivaequities_totalview_itch_v1_12.orderbook.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.orderbook.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.orderbook.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Order Number: The original order number of the order being replaced

biva_bivaequities_totalview_itch_v1_12.original_order_number = {}

-- Size: Original Order Number
biva_bivaequities_totalview_itch_v1_12.original_order_number.size = 8

-- Parse: Original Order Number
biva_bivaequities_totalview_itch_v1_12.original_order_number.parse = TvbRange.uint64

-- Display: Original Order Number
biva_bivaequities_totalview_itch_v1_12.original_order_number.display = function(value)
  return "Original Order Number: "..value
end

-- Dissect: Original Order Number
biva_bivaequities_totalview_itch_v1_12.original_order_number.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.original_order_number.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.original_order_number.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.original_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.original_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Code: Company participant code

biva_bivaequities_totalview_itch_v1_12.participant_code = {}

-- Size: Participant Code
biva_bivaequities_totalview_itch_v1_12.participant_code.size = 12

-- Display: Participant Code
biva_bivaequities_totalview_itch_v1_12.participant_code.display = function(value)
  return "Participant Code: "..value
end

-- Dissect: Participant Code
biva_bivaequities_totalview_itch_v1_12.participant_code.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.participant_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.participant_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.participant_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Id: Unique identifier for the market participant

biva_bivaequities_totalview_itch_v1_12.participant_id = {}

-- Size: Participant Id
biva_bivaequities_totalview_itch_v1_12.participant_id.size = 4

-- Parse: Participant Id
biva_bivaequities_totalview_itch_v1_12.participant_id.parse = TvbRange.uint

-- Display: Participant Id
biva_bivaequities_totalview_itch_v1_12.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
biva_bivaequities_totalview_itch_v1_12.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.participant_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.participant_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price of the new order, 0x7FFFFFFF for a market order

biva_bivaequities_totalview_itch_v1_12.price = {}

-- Size: Price
biva_bivaequities_totalview_itch_v1_12.price.size = 4

-- Parse: Price
biva_bivaequities_totalview_itch_v1_12.price.parse = TvbRange.uint

-- Display: Price
biva_bivaequities_totalview_itch_v1_12.price.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Price: Market Order"
  end

  return "Price: "..value
end

-- Dissect: Price
biva_bivaequities_totalview_itch_v1_12.price.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.price.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.price.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Decimals

biva_bivaequities_totalview_itch_v1_12.price_decimals = {}

-- Size: Price Decimals
biva_bivaequities_totalview_itch_v1_12.price_decimals.size = 4

-- Parse: Price Decimals
biva_bivaequities_totalview_itch_v1_12.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
biva_bivaequities_totalview_itch_v1_12.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
biva_bivaequities_totalview_itch_v1_12.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.price_decimals.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.price_decimals.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.price_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Start: Start of price for this tick size

biva_bivaequities_totalview_itch_v1_12.price_start = {}

-- Size: Price Start
biva_bivaequities_totalview_itch_v1_12.price_start.size = 4

-- Parse: Price Start
biva_bivaequities_totalview_itch_v1_12.price_start.parse = TvbRange.uint

-- Display: Price Start
biva_bivaequities_totalview_itch_v1_12.price_start.display = function(value)
  return "Price Start: "..value
end

-- Dissect: Price Start
biva_bivaequities_totalview_itch_v1_12.price_start.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.price_start.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.price_start.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.price_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.price_start, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Tick Size

biva_bivaequities_totalview_itch_v1_12.price_tick_size = {}

-- Size: Price Tick Size
biva_bivaequities_totalview_itch_v1_12.price_tick_size.size = 4

-- Parse: Price Tick Size
biva_bivaequities_totalview_itch_v1_12.price_tick_size.parse = TvbRange.uint

-- Display: Price Tick Size
biva_bivaequities_totalview_itch_v1_12.price_tick_size.display = function(value)
  return "Price Tick Size: "..value
end

-- Dissect: Price Tick Size
biva_bivaequities_totalview_itch_v1_12.price_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.price_tick_size.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.price_tick_size.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.price_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.price_tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Tick Size Table Id: Price tick size table cross reference

biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Type: Reference price type

biva_bivaequities_totalview_itch_v1_12.price_type = {}

-- Size: Price Type
biva_bivaequities_totalview_itch_v1_12.price_type.size = 1

-- Parse: Price Type
biva_bivaequities_totalview_itch_v1_12.price_type.parse = TvbRange.string

-- Display: Price Type
biva_bivaequities_totalview_itch_v1_12.price_type.labels = {
  ["C"] = "Price Type: Close Price (C)",
  ["R"] = "Price Type: Reference Price (R)",
  ["I"] = "Price Type: Inav (I)",
  ["V"] = "Price Type: Vwap Or Ppp (V)",
}

biva_bivaequities_totalview_itch_v1_12.price_type.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
biva_bivaequities_totalview_itch_v1_12.price_type.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.price_type.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.price_type.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Printable: Indicates if the execution should be reflected in volume calculations

biva_bivaequities_totalview_itch_v1_12.printable = {}

-- Size: Printable
biva_bivaequities_totalview_itch_v1_12.printable.size = 1

-- Parse: Printable
biva_bivaequities_totalview_itch_v1_12.printable.parse = TvbRange.string

-- Display: Printable
biva_bivaequities_totalview_itch_v1_12.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

biva_bivaequities_totalview_itch_v1_12.printable.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
biva_bivaequities_totalview_itch_v1_12.printable.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.printable.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.printable.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.printable, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Total quantity of the order being added to the book

biva_bivaequities_totalview_itch_v1_12.quantity = {}

-- Size: Quantity
biva_bivaequities_totalview_itch_v1_12.quantity.size = 8

-- Parse: Quantity
biva_bivaequities_totalview_itch_v1_12.quantity.parse = TvbRange.uint64

-- Display: Quantity
biva_bivaequities_totalview_itch_v1_12.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
biva_bivaequities_totalview_itch_v1_12.quantity.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.quantity.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.quantity.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Decimals

biva_bivaequities_totalview_itch_v1_12.quantity_decimals = {}

-- Size: Quantity Decimals
biva_bivaequities_totalview_itch_v1_12.quantity_decimals.size = 4

-- Parse: Quantity Decimals
biva_bivaequities_totalview_itch_v1_12.quantity_decimals.parse = TvbRange.uint

-- Display: Quantity Decimals
biva_bivaequities_totalview_itch_v1_12.quantity_decimals.display = function(value)
  return "Quantity Decimals: "..value
end

-- Dissect: Quantity Decimals
biva_bivaequities_totalview_itch_v1_12.quantity_decimals.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.quantity_decimals.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.quantity_decimals.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.quantity_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Start: Start of quantity for this tick size

biva_bivaequities_totalview_itch_v1_12.quantity_start = {}

-- Size: Quantity Start
biva_bivaequities_totalview_itch_v1_12.quantity_start.size = 8

-- Parse: Quantity Start
biva_bivaequities_totalview_itch_v1_12.quantity_start.parse = TvbRange.uint64

-- Display: Quantity Start
biva_bivaequities_totalview_itch_v1_12.quantity_start.display = function(value)
  return "Quantity Start: "..value
end

-- Dissect: Quantity Start
biva_bivaequities_totalview_itch_v1_12.quantity_start.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.quantity_start.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.quantity_start.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.quantity_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_start, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Tick Size

biva_bivaequities_totalview_itch_v1_12.quantity_tick_size = {}

-- Size: Quantity Tick Size
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.size = 8

-- Parse: Quantity Tick Size
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.parse = TvbRange.uint64

-- Display: Quantity Tick Size
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.display = function(value)
  return "Quantity Tick Size: "..value
end

-- Dissect: Quantity Tick Size
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Tick Size Table Id: Quantity tick size table cross reference

biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id = {}

-- Size: Quantity Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.size = 4

-- Parse: Quantity Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.parse = TvbRange.uint

-- Display: Quantity Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.display = function(value)
  return "Quantity Tick Size Table Id: "..value
end

-- Dissect: Quantity Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quotation Basis: Quotation basis indicator, blank if not set

biva_bivaequities_totalview_itch_v1_12.quotation_basis = {}

-- Size: Quotation Basis
biva_bivaequities_totalview_itch_v1_12.quotation_basis.size = 3

-- Display: Quotation Basis
biva_bivaequities_totalview_itch_v1_12.quotation_basis.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quotation Basis: No Value"
  end

  return "Quotation Basis: "..value
end

-- Dissect: Quotation Basis
biva_bivaequities_totalview_itch_v1_12.quotation_basis.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.quotation_basis.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.quotation_basis.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Quotation Basis: No Value"
  end

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.quotation_basis, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: The reference price, 0x7FFFFFFF when unavailable

biva_bivaequities_totalview_itch_v1_12.reference_price = {}

-- Size: Reference Price
biva_bivaequities_totalview_itch_v1_12.reference_price.size = 4

-- Parse: Reference Price
biva_bivaequities_totalview_itch_v1_12.reference_price.parse = TvbRange.uint

-- Display: Reference Price
biva_bivaequities_totalview_itch_v1_12.reference_price.display = function(value)
  -- Check if field has value
  if value == 2147483647 then
    return "Reference Price: Unavailable"
  end

  return "Reference Price: "..value
end

-- Dissect: Reference Price
biva_bivaequities_totalview_itch_v1_12.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.reference_price.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.reference_price.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Reason

biva_bivaequities_totalview_itch_v1_12.reference_price_reason = {}

-- Size: Reference Price Reason
biva_bivaequities_totalview_itch_v1_12.reference_price_reason.size = 1

-- Parse: Reference Price Reason
biva_bivaequities_totalview_itch_v1_12.reference_price_reason.parse = TvbRange.string

-- Display: Reference Price Reason
biva_bivaequities_totalview_itch_v1_12.reference_price_reason.display = function(value)
  if value == " " then
    return "Reference Price Reason: None (<whitespace>)"
  end

  return "Reference Price Reason: Unknown("..value..")"
end

-- Dissect: Reference Price Reason
biva_bivaequities_totalview_itch_v1_12.reference_price_reason.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.reference_price_reason.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.reference_price_reason.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.reference_price_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.reference_price_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sec Code: Security code

biva_bivaequities_totalview_itch_v1_12.sec_code = {}

-- Size: Sec Code
biva_bivaequities_totalview_itch_v1_12.sec_code.size = 15

-- Display: Sec Code
biva_bivaequities_totalview_itch_v1_12.sec_code.display = function(value)
  return "Sec Code: "..value
end

-- Dissect: Sec Code
biva_bivaequities_totalview_itch_v1_12.sec_code.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.sec_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = biva_bivaequities_totalview_itch_v1_12.sec_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.sec_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second: Number of seconds since midnight of the first day of the system cycle

biva_bivaequities_totalview_itch_v1_12.second = {}

-- Size: Second
biva_bivaequities_totalview_itch_v1_12.second.size = 4

-- Parse: Second
biva_bivaequities_totalview_itch_v1_12.second.parse = TvbRange.uint

-- Store: Second
biva_bivaequities_totalview_itch_v1_12.second.current = nil

-- Generated: Second
biva_bivaequities_totalview_itch_v1_12.second.generated = function(value, range, packet, parent)
  local display = biva_bivaequities_totalview_itch_v1_12.second.display(value)
  local second = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.second, range, value, display)
  tree.set_generated(second)
end

-- Display: Second
biva_bivaequities_totalview_itch_v1_12.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
biva_bivaequities_totalview_itch_v1_12.second.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.second.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.second.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.second, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Participant Id: Unique participant firm identifier for the seller

biva_bivaequities_totalview_itch_v1_12.sell_participant_id = {}

-- Size: Sell Participant Id
biva_bivaequities_totalview_itch_v1_12.sell_participant_id.size = 4

-- Parse: Sell Participant Id
biva_bivaequities_totalview_itch_v1_12.sell_participant_id.parse = TvbRange.uint

-- Display: Sell Participant Id
biva_bivaequities_totalview_itch_v1_12.sell_participant_id.display = function(value)
  return "Sell Participant Id: "..value
end

-- Dissect: Sell Participant Id
biva_bivaequities_totalview_itch_v1_12.sell_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.sell_participant_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.sell_participant_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.sell_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.sell_participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Sequence number of the first message to follow this header

biva_bivaequities_totalview_itch_v1_12.sequence_number = {}

-- Size: Sequence Number
biva_bivaequities_totalview_itch_v1_12.sequence_number.size = 8

-- Parse: Sequence Number
biva_bivaequities_totalview_itch_v1_12.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
biva_bivaequities_totalview_itch_v1_12.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
biva_bivaequities_totalview_itch_v1_12.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.sequence_number.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.sequence_number.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session: Identity of the multicast session

biva_bivaequities_totalview_itch_v1_12.session = {}

-- Size: Session
biva_bivaequities_totalview_itch_v1_12.session.size = 10

-- Display: Session
biva_bivaequities_totalview_itch_v1_12.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
biva_bivaequities_totalview_itch_v1_12.session.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.session.size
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

  local display = biva_bivaequities_totalview_itch_v1_12.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stat Update: Indicates which stats are updated by this trade

biva_bivaequities_totalview_itch_v1_12.stat_update = {}

-- Size: Stat Update
biva_bivaequities_totalview_itch_v1_12.stat_update.size = 1

-- Parse: Stat Update
biva_bivaequities_totalview_itch_v1_12.stat_update.parse = TvbRange.string

-- Display: Stat Update
biva_bivaequities_totalview_itch_v1_12.stat_update.labels = {
  ["A"] = "Stat Update: All Stats (A)",
  ["V"] = "Stat Update: Last Traded Price And Volume (V)",
  ["L"] = "Stat Update: Last Traded Price Only (L)",
  ["C"] = "Stat Update: Volume Only (C)",
  ["N"] = "Stat Update: None (N)",
}

biva_bivaequities_totalview_itch_v1_12.stat_update.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.stat_update.labels[value] or "Stat Update: Unknown("..value..")"
end

-- Dissect: Stat Update
biva_bivaequities_totalview_itch_v1_12.stat_update.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.stat_update.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.stat_update.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.stat_update.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.stat_update, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Theoretical Opening Price: The current opening price for this orderbook

biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price = {}

-- Size: Theoretical Opening Price
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.size = 4

-- Parse: Theoretical Opening Price
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.parse = TvbRange.uint

-- Display: Theoretical Opening Price
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.display = function(value)
  return "Theoretical Opening Price: "..value
end

-- Dissect: Theoretical Opening Price
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.theoretical_opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Theoretical Opening Quantity: Total quantity eligible to be matched at the current Theoretical
-- Opening Price

biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity = {}

-- Size: Theoretical Opening Quantity
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.size = 8

-- Parse: Theoretical Opening Quantity
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.parse = TvbRange.uint64

-- Display: Theoretical Opening Quantity
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.display = function(value)
  return "Theoretical Opening Quantity: "..value
end

-- Dissect: Theoretical Opening Quantity
biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.theoretical_opening_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size Table Id: Indicates the Tick Size Table id

biva_bivaequities_totalview_itch_v1_12.tick_size_table_id = {}

-- Size: Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.size = 4

-- Parse: Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.parse = TvbRange.uint

-- Display: Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.display = function(value)
  return "Tick Size Table Id: "..value
end

-- Dissect: Tick Size Table Id
biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.tick_size_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Indicator: Regular trade or unintentional self-cross

biva_bivaequities_totalview_itch_v1_12.trade_indicator = {}

-- Size: Trade Indicator
biva_bivaequities_totalview_itch_v1_12.trade_indicator.size = 1

-- Parse: Trade Indicator
biva_bivaequities_totalview_itch_v1_12.trade_indicator.parse = TvbRange.string

-- Display: Trade Indicator
biva_bivaequities_totalview_itch_v1_12.trade_indicator.labels = {
  ["C"] = "Trade Indicator: Intentional Cross Trade (C)",
  ["E"] = "Trade Indicator: Exceptional Cross Trade At Vwap (E)",
  ["I"] = "Trade Indicator: Ipo Cross (I)",
  ["R"] = "Trade Indicator: Regular Trade (R)",
  ["U"] = "Trade Indicator: Unintentional Self Cross (U)",
}

biva_bivaequities_totalview_itch_v1_12.trade_indicator.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.trade_indicator.labels[value] or "Trade Indicator: Unknown("..value..")"
end

-- Dissect: Trade Indicator
biva_bivaequities_totalview_itch_v1_12.trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.trade_indicator.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.trade_indicator.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.trade_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Action Reason

biva_bivaequities_totalview_itch_v1_12.trading_action_reason = {}

-- Size: Trading Action Reason
biva_bivaequities_totalview_itch_v1_12.trading_action_reason.size = 1

-- Parse: Trading Action Reason
biva_bivaequities_totalview_itch_v1_12.trading_action_reason.parse = TvbRange.string

-- Display: Trading Action Reason
biva_bivaequities_totalview_itch_v1_12.trading_action_reason.labels = {
  ["N"] = "Trading Action Reason: Normal Trading (N)",
  ["H"] = "Trading Action Reason: Volatility Auction (H)",
  ["A"] = "Trading Action Reason: Continuous Auction Start (A)",
  ["B"] = "Trading Action Reason: Continuous Auction End (B)",
  ["Q"] = "Trading Action Reason: News Pending (Q)",
  ["S"] = "Trading Action Reason: Static Price Band Breach (S)",
  ["M"] = "Trading Action Reason: Market Surveillance Suspension (M)",
  ["O"] = "Trading Action Reason: Suspension By Market Of Origin (O)",
  ["C"] = "Trading Action Reason: Non Compliance (C)",
  ["I"] = "Trading Action Reason: Start Of Indication Of Interest (I)",
  ["E"] = "Trading Action Reason: Expired Security Is Unavailable For Trading (E)",
  ["L"] = "Trading Action Reason: Not Yet Available For Trading (L)",
}

biva_bivaequities_totalview_itch_v1_12.trading_action_reason.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.trading_action_reason.labels[value] or "Trading Action Reason: Unknown("..value..")"
end

-- Dissect: Trading Action Reason
biva_bivaequities_totalview_itch_v1_12.trading_action_reason.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.trading_action_reason.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.trading_action_reason.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.trading_action_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.trading_action_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading State: Current trading state for orderbook

biva_bivaequities_totalview_itch_v1_12.trading_state = {}

-- Size: Trading State
biva_bivaequities_totalview_itch_v1_12.trading_state.size = 1

-- Parse: Trading State
biva_bivaequities_totalview_itch_v1_12.trading_state.parse = TvbRange.string

-- Display: Trading State
biva_bivaequities_totalview_itch_v1_12.trading_state.labels = {
  ["T"] = "Trading State: Trading (T)",
  ["V"] = "Trading State: Suspended (V)",
}

biva_bivaequities_totalview_itch_v1_12.trading_state.display = function(value)
  return biva_bivaequities_totalview_itch_v1_12.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
biva_bivaequities_totalview_itch_v1_12.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.trading_state.size
  local range = buffer(offset, length)
  local value = biva_bivaequities_totalview_itch_v1_12.trading_state.parse(range)
  local display = biva_bivaequities_totalview_itch_v1_12.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.trading_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover Ratio: High, Medium or Low, blank if Opel-W

biva_bivaequities_totalview_itch_v1_12.turnover_ratio = {}

-- Size: Turnover Ratio
biva_bivaequities_totalview_itch_v1_12.turnover_ratio.size = 1

-- Display: Turnover Ratio
biva_bivaequities_totalview_itch_v1_12.turnover_ratio.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Turnover Ratio: No Value"
  end

  return "Turnover Ratio: "..value
end

-- Dissect: Turnover Ratio
biva_bivaequities_totalview_itch_v1_12.turnover_ratio.dissect = function(buffer, offset, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.turnover_ratio.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = biva_bivaequities_totalview_itch_v1_12.turnover_ratio.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Turnover Ratio: No Value"
  end

  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.turnover_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scaled Execution Price

biva_bivaequities_totalview_itch_v1_12.scaled_execution_price = {}

-- Display: Scaled Execution Price
biva_bivaequities_totalview_itch_v1_12.scaled_execution_price.display = function(value)
  return "Scaled Execution Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Execution Price
biva_bivaequities_totalview_itch_v1_12.scaled_execution_price.composite = function(buffer, offset, record, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.execution_price.size
  local range = buffer(offset, length)
  local mantissa = range:uint()
  local value = mantissa / (10 ^ record.price_decimals)
  local display = biva_bivaequities_totalview_itch_v1_12.scaled_execution_price.display(value)
  local field_tree = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_execution_price, range, value, display)
  local mantissa_display = biva_bivaequities_totalview_itch_v1_12.execution_price.display(mantissa)

  tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.execution_price, range, mantissa, mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Execution Price
biva_bivaequities_totalview_itch_v1_12.scaled_execution_price.dissect = function(buffer, offset, packet, parent)
  if biva_bivaequities_totalview_itch_v1_12.format_decimals then
    local record = biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return biva_bivaequities_totalview_itch_v1_12.scaled_execution_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return biva_bivaequities_totalview_itch_v1_12.execution_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

biva_bivaequities_totalview_itch_v1_12.timestamp = {}

-- Translate: Timestamp
biva_bivaequities_totalview_itch_v1_12.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
biva_bivaequities_totalview_itch_v1_12.timestamp.display = function(nanoseconds, stored_second, packet)
  -- Raw display mode
  if biva_bivaequities_totalview_itch_v1_12.timestamp_format == 0 then
    return "Timestamp: "..(stored_second * 1000000000 + nanoseconds)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if biva_bivaequities_totalview_itch_v1_12.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = biva_bivaequities_totalview_itch_v1_12.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
biva_bivaequities_totalview_itch_v1_12.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = biva_bivaequities_totalview_itch_v1_12.timestamp.translate(nanoseconds, stored_second)
  local display = biva_bivaequities_totalview_itch_v1_12.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.timestamp, range, value, display)

  biva_bivaequities_totalview_itch_v1_12.second.generated(stored_second, range, packet, parent)

  display = biva_bivaequities_totalview_itch_v1_12.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
biva_bivaequities_totalview_itch_v1_12.timestamp.dissect = function(buffer, offset, packet, parent)
  if biva_bivaequities_totalview_itch_v1_12.timestamp_format ~= 0 then
    local stored_second = biva_bivaequities_totalview_itch_v1_12.second.current

    if stored_second ~= nil then
      return biva_bivaequities_totalview_itch_v1_12.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return biva_bivaequities_totalview_itch_v1_12.nanoseconds.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Price

biva_bivaequities_totalview_itch_v1_12.scaled_price = {}

-- Display: Scaled Price
biva_bivaequities_totalview_itch_v1_12.scaled_price.display = function(value)
  return "Scaled Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price
biva_bivaequities_totalview_itch_v1_12.scaled_price.composite = function(buffer, offset, record, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.price.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_price, range, 0/0, "Scaled Price: Market Order")
    local mantissa_display = biva_bivaequities_totalview_itch_v1_12.price.display(mantissa)

    tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.price_decimals)
  local display = biva_bivaequities_totalview_itch_v1_12.scaled_price.display(value)
  local field_tree = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_price, range, value, display)
  local mantissa_display = biva_bivaequities_totalview_itch_v1_12.price.display(mantissa)

  tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.price, range, mantissa, mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Price
biva_bivaequities_totalview_itch_v1_12.scaled_price.dissect = function(buffer, offset, packet, parent)
  if biva_bivaequities_totalview_itch_v1_12.format_decimals then
    local record = biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return biva_bivaequities_totalview_itch_v1_12.scaled_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return biva_bivaequities_totalview_itch_v1_12.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Reference Price

biva_bivaequities_totalview_itch_v1_12.scaled_reference_price = {}

-- Display: Scaled Reference Price
biva_bivaequities_totalview_itch_v1_12.scaled_reference_price.display = function(value)
  return "Scaled Reference Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Reference Price
biva_bivaequities_totalview_itch_v1_12.scaled_reference_price.composite = function(buffer, offset, record, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.reference_price.size
  local range = buffer(offset, length)
  local mantissa = range:uint()

  if mantissa == 2147483647 then
    local field_tree = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_reference_price, range, 0/0, "Scaled Reference Price: Unavailable")
    local mantissa_display = biva_bivaequities_totalview_itch_v1_12.reference_price.display(mantissa)

    tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.reference_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  local value = mantissa / (10 ^ record.price_decimals)
  local display = biva_bivaequities_totalview_itch_v1_12.scaled_reference_price.display(value)
  local field_tree = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_reference_price, range, value, display)
  local mantissa_display = biva_bivaequities_totalview_itch_v1_12.reference_price.display(mantissa)

  tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.reference_price, range, mantissa, mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Reference Price
biva_bivaequities_totalview_itch_v1_12.scaled_reference_price.dissect = function(buffer, offset, packet, parent)
  if biva_bivaequities_totalview_itch_v1_12.format_decimals then
    local record = biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return biva_bivaequities_totalview_itch_v1_12.scaled_reference_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return biva_bivaequities_totalview_itch_v1_12.reference_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Scaled Theoretical Opening Price

biva_bivaequities_totalview_itch_v1_12.scaled_theoretical_opening_price = {}

-- Display: Scaled Theoretical Opening Price
biva_bivaequities_totalview_itch_v1_12.scaled_theoretical_opening_price.display = function(value)
  return "Scaled Theoretical Opening Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Theoretical Opening Price
biva_bivaequities_totalview_itch_v1_12.scaled_theoretical_opening_price.composite = function(buffer, offset, record, packet, parent)
  local length = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.size
  local range = buffer(offset, length)
  local mantissa = range:uint()
  local value = mantissa / (10 ^ record.price_decimals)
  local display = biva_bivaequities_totalview_itch_v1_12.scaled_theoretical_opening_price.display(value)
  local field_tree = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.scaled_theoretical_opening_price, range, value, display)
  local mantissa_display = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.display(mantissa)

  tree.add(field_tree, omi_biva_bivaequities_totalview_itch_v1_12.fields.theoretical_opening_price, range, mantissa, mantissa_display)

  local price_decimals_entry = tree.add(field_tree, "Price Decimals: " .. tostring(record.price_decimals))
  tree.set_generated(price_decimals_entry)

  return offset + length, value
end

-- Dissect: Scaled Theoretical Opening Price
biva_bivaequities_totalview_itch_v1_12.scaled_theoretical_opening_price.dissect = function(buffer, offset, packet, parent)
  if biva_bivaequities_totalview_itch_v1_12.format_decimals then
    local record = biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.current
    if record ~= nil and record.price_decimals ~= nil then
      return biva_bivaequities_totalview_itch_v1_12.scaled_theoretical_opening_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Biva BivaEquities TotalView Itch 1.12
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Indicative Price Quantity Message

biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message = {}

-- Size: Indicative Price Quantity Message
biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.size + 
  biva_bivaequities_totalview_itch_v1_12.orderbook.size + 
  biva_bivaequities_totalview_itch_v1_12.best_bid.size + 
  biva_bivaequities_totalview_itch_v1_12.best_offer.size + 
  biva_bivaequities_totalview_itch_v1_12.theoretical_opening_price.size + 
  biva_bivaequities_totalview_itch_v1_12.cross_type.size

-- Display: Indicative Price Quantity Message
biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indicative Price Quantity Message
biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Theoretical Opening Quantity: Integer
  index, theoretical_opening_quantity = biva_bivaequities_totalview_itch_v1_12.theoretical_opening_quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = biva_bivaequities_totalview_itch_v1_12.orderbook.lookup(buffer, index, packet, parent)

  -- Best Bid: Integer
  index, best_bid = biva_bivaequities_totalview_itch_v1_12.best_bid.dissect(buffer, index, packet, parent)

  -- Best Offer: Integer
  index, best_offer = biva_bivaequities_totalview_itch_v1_12.best_offer.dissect(buffer, index, packet, parent)

  -- Theoretical Opening Price: Integer
  index, theoretical_opening_price = biva_bivaequities_totalview_itch_v1_12.scaled_theoretical_opening_price.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = biva_bivaequities_totalview_itch_v1_12.cross_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indicative Price Quantity Message
biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.indicative_price_quantity_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Replace Message: Updated order

biva_bivaequities_totalview_itch_v1_12.order_replace_message = {}

-- Size: Order Replace Message
biva_bivaequities_totalview_itch_v1_12.order_replace_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.original_order_number.size + 
  biva_bivaequities_totalview_itch_v1_12.new_order_number.size + 
  biva_bivaequities_totalview_itch_v1_12.quantity.size + 
  biva_bivaequities_totalview_itch_v1_12.price.size

-- Display: Order Replace Message
biva_bivaequities_totalview_itch_v1_12.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
biva_bivaequities_totalview_itch_v1_12.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Number: Integer
  index, original_order_number = biva_bivaequities_totalview_itch_v1_12.original_order_number.dissect(buffer, index, packet, parent)

  -- New Order Number: Integer
  index, new_order_number = biva_bivaequities_totalview_itch_v1_12.new_order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = biva_bivaequities_totalview_itch_v1_12.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = biva_bivaequities_totalview_itch_v1_12.scaled_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
biva_bivaequities_totalview_itch_v1_12.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.order_replace_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Delete Message: Delete order

biva_bivaequities_totalview_itch_v1_12.order_delete_message = {}

-- Size: Order Delete Message
biva_bivaequities_totalview_itch_v1_12.order_delete_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.order_number.size

-- Display: Order Delete Message
biva_bivaequities_totalview_itch_v1_12.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
biva_bivaequities_totalview_itch_v1_12.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = biva_bivaequities_totalview_itch_v1_12.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
biva_bivaequities_totalview_itch_v1_12.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.order_delete_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broken Trade Message: Busted trade message

biva_bivaequities_totalview_itch_v1_12.broken_trade_message = {}

-- Size: Broken Trade Message
biva_bivaequities_totalview_itch_v1_12.broken_trade_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.match_number.size + 
  biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.size

-- Display: Broken Trade Message
biva_bivaequities_totalview_itch_v1_12.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
biva_bivaequities_totalview_itch_v1_12.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = biva_bivaequities_totalview_itch_v1_12.match_number.dissect(buffer, index, packet, parent)

  -- Broken Trade Reason: Alpha
  index, broken_trade_reason = biva_bivaequities_totalview_itch_v1_12.broken_trade_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
biva_bivaequities_totalview_itch_v1_12.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.broken_trade_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Message

biva_bivaequities_totalview_itch_v1_12.trade_message = {}

-- Size: Trade Message
biva_bivaequities_totalview_itch_v1_12.trade_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.executed_quantity.size + 
  biva_bivaequities_totalview_itch_v1_12.orderbook.size + 
  biva_bivaequities_totalview_itch_v1_12.printable.size + 
  biva_bivaequities_totalview_itch_v1_12.execution_price.size + 
  biva_bivaequities_totalview_itch_v1_12.match_number.size + 
  biva_bivaequities_totalview_itch_v1_12.trade_indicator.size + 
  biva_bivaequities_totalview_itch_v1_12.stat_update.size + 
  biva_bivaequities_totalview_itch_v1_12.buy_participant_id.size + 
  biva_bivaequities_totalview_itch_v1_12.sell_participant_id.size

-- Display: Trade Message
biva_bivaequities_totalview_itch_v1_12.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
biva_bivaequities_totalview_itch_v1_12.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = biva_bivaequities_totalview_itch_v1_12.executed_quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = biva_bivaequities_totalview_itch_v1_12.orderbook.lookup(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = biva_bivaequities_totalview_itch_v1_12.printable.dissect(buffer, index, packet, parent)

  -- Execution Price: Integer
  index, execution_price = biva_bivaequities_totalview_itch_v1_12.scaled_execution_price.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = biva_bivaequities_totalview_itch_v1_12.match_number.dissect(buffer, index, packet, parent)

  -- Trade Indicator: Alpha
  index, trade_indicator = biva_bivaequities_totalview_itch_v1_12.trade_indicator.dissect(buffer, index, packet, parent)

  -- Stat Update: Alpha
  index, stat_update = biva_bivaequities_totalview_itch_v1_12.stat_update.dissect(buffer, index, packet, parent)

  -- Buy Participant Id: Integer
  index, buy_participant_id = biva_bivaequities_totalview_itch_v1_12.buy_participant_id.dissect(buffer, index, packet, parent)

  -- Sell Participant Id: Integer
  index, sell_participant_id = biva_bivaequities_totalview_itch_v1_12.sell_participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
biva_bivaequities_totalview_itch_v1_12.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.trade_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed With Price Message: Order executed with price

biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.order_number.size + 
  biva_bivaequities_totalview_itch_v1_12.executed_quantity.size + 
  biva_bivaequities_totalview_itch_v1_12.match_number.size + 
  biva_bivaequities_totalview_itch_v1_12.trade_indicator.size + 
  biva_bivaequities_totalview_itch_v1_12.printable.size + 
  biva_bivaequities_totalview_itch_v1_12.execution_price.size + 
  biva_bivaequities_totalview_itch_v1_12.stat_update.size + 
  biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.size

-- Display: Order Executed With Price Message
biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = biva_bivaequities_totalview_itch_v1_12.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = biva_bivaequities_totalview_itch_v1_12.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = biva_bivaequities_totalview_itch_v1_12.match_number.dissect(buffer, index, packet, parent)

  -- Trade Indicator: Alpha
  index, trade_indicator = biva_bivaequities_totalview_itch_v1_12.trade_indicator.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = biva_bivaequities_totalview_itch_v1_12.printable.dissect(buffer, index, packet, parent)

  -- Execution Price: Integer
  index, execution_price = biva_bivaequities_totalview_itch_v1_12.scaled_execution_price.dissect(buffer, index, packet, parent)

  -- Stat Update: Alpha
  index, stat_update = biva_bivaequities_totalview_itch_v1_12.stat_update.dissect(buffer, index, packet, parent)

  -- Counterparty Participant Id: Integer
  index, counterparty_participant_id = biva_bivaequities_totalview_itch_v1_12.counterparty_participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed Message: Order executed

biva_bivaequities_totalview_itch_v1_12.order_executed_message = {}

-- Size: Order Executed Message
biva_bivaequities_totalview_itch_v1_12.order_executed_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.order_number.size + 
  biva_bivaequities_totalview_itch_v1_12.executed_quantity.size + 
  biva_bivaequities_totalview_itch_v1_12.match_number.size + 
  biva_bivaequities_totalview_itch_v1_12.trade_indicator.size + 
  biva_bivaequities_totalview_itch_v1_12.stat_update.size + 
  biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.size

-- Display: Order Executed Message
biva_bivaequities_totalview_itch_v1_12.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
biva_bivaequities_totalview_itch_v1_12.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = biva_bivaequities_totalview_itch_v1_12.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = biva_bivaequities_totalview_itch_v1_12.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = biva_bivaequities_totalview_itch_v1_12.match_number.dissect(buffer, index, packet, parent)

  -- Trade Indicator: Alpha
  index, trade_indicator = biva_bivaequities_totalview_itch_v1_12.trade_indicator.dissect(buffer, index, packet, parent)

  -- Stat Update: Alpha
  index, stat_update = biva_bivaequities_totalview_itch_v1_12.stat_update.dissect(buffer, index, packet, parent)

  -- Aggressor Participant Id: Integer
  index, aggressor_participant_id = biva_bivaequities_totalview_itch_v1_12.aggressor_participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
biva_bivaequities_totalview_itch_v1_12.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.order_executed_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message

biva_bivaequities_totalview_itch_v1_12.add_order_message = {}

-- Size: Add Order Message
biva_bivaequities_totalview_itch_v1_12.add_order_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.order_number.size + 
  biva_bivaequities_totalview_itch_v1_12.order_verb.size + 
  biva_bivaequities_totalview_itch_v1_12.quantity.size + 
  biva_bivaequities_totalview_itch_v1_12.orderbook.size + 
  biva_bivaequities_totalview_itch_v1_12.price.size + 
  biva_bivaequities_totalview_itch_v1_12.participant_id.size

-- Display: Add Order Message
biva_bivaequities_totalview_itch_v1_12.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
biva_bivaequities_totalview_itch_v1_12.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = biva_bivaequities_totalview_itch_v1_12.order_number.dissect(buffer, index, packet, parent)

  -- Order Verb: Alpha
  index, order_verb = biva_bivaequities_totalview_itch_v1_12.order_verb.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = biva_bivaequities_totalview_itch_v1_12.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = biva_bivaequities_totalview_itch_v1_12.orderbook.lookup(buffer, index, packet, parent)

  -- Price: Integer
  index, price = biva_bivaequities_totalview_itch_v1_12.scaled_price.dissect(buffer, index, packet, parent)

  -- Participant Id: Integer
  index, participant_id = biva_bivaequities_totalview_itch_v1_12.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
biva_bivaequities_totalview_itch_v1_12.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.add_order_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Reference Price Message

biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message = {}

-- Size: Orderbook Reference Price Message
biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.orderbook.size + 
  biva_bivaequities_totalview_itch_v1_12.reference_price.size + 
  biva_bivaequities_totalview_itch_v1_12.price_type.size + 
  biva_bivaequities_totalview_itch_v1_12.reference_price_reason.size

-- Display: Orderbook Reference Price Message
biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Reference Price Message
biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = biva_bivaequities_totalview_itch_v1_12.orderbook.lookup(buffer, index, packet, parent)

  -- Reference Price: Integer
  index, reference_price = biva_bivaequities_totalview_itch_v1_12.scaled_reference_price.dissect(buffer, index, packet, parent)

  -- Price Type: Alpha
  index, price_type = biva_bivaequities_totalview_itch_v1_12.price_type.dissect(buffer, index, packet, parent)

  -- Reference Price Reason: Alpha
  index, reference_price_reason = biva_bivaequities_totalview_itch_v1_12.reference_price_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Reference Price Message
biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook_reference_price_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Trading Action Message: Trading action message

biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message = {}

-- Size: Orderbook Trading Action Message
biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.orderbook.size + 
  biva_bivaequities_totalview_itch_v1_12.trading_state.size + 
  biva_bivaequities_totalview_itch_v1_12.trading_action_reason.size

-- Display: Orderbook Trading Action Message
biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Trading Action Message
biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = biva_bivaequities_totalview_itch_v1_12.orderbook.lookup(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = biva_bivaequities_totalview_itch_v1_12.trading_state.dissect(buffer, index, packet, parent)

  -- Trading Action Reason: Alpha
  index, trading_action_reason = biva_bivaequities_totalview_itch_v1_12.trading_action_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Trading Action Message
biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook_trading_action_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Participant Directory Message: Participant directory

biva_bivaequities_totalview_itch_v1_12.participant_directory_message = {}

-- Size: Participant Directory Message
biva_bivaequities_totalview_itch_v1_12.participant_directory_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.participant_id.size + 
  biva_bivaequities_totalview_itch_v1_12.participant_code.size

-- Display: Participant Directory Message
biva_bivaequities_totalview_itch_v1_12.participant_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Directory Message
biva_bivaequities_totalview_itch_v1_12.participant_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Participant Id: Integer
  index, participant_id = biva_bivaequities_totalview_itch_v1_12.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Code: Alpha
  index, participant_code = biva_bivaequities_totalview_itch_v1_12.participant_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Directory Message
biva_bivaequities_totalview_itch_v1_12.participant_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.participant_directory_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.participant_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.participant_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.participant_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orderbook Directory Message: Orderbook directory

biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.orderbook.size + 
  biva_bivaequities_totalview_itch_v1_12.isin.size + 
  biva_bivaequities_totalview_itch_v1_12.sec_code.size + 
  biva_bivaequities_totalview_itch_v1_12.currency.size + 
  biva_bivaequities_totalview_itch_v1_12.group.size + 
  biva_bivaequities_totalview_itch_v1_12.minimum_quantity.size + 
  biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.size + 
  biva_bivaequities_totalview_itch_v1_12.quantity_decimals.size + 
  biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.size + 
  biva_bivaequities_totalview_itch_v1_12.price_decimals.size + 
  biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.size + 
  biva_bivaequities_totalview_itch_v1_12.delisting_time.size + 
  biva_bivaequities_totalview_itch_v1_12.turnover_ratio.size + 
  biva_bivaequities_totalview_itch_v1_12.quotation_basis.size + 
  biva_bivaequities_totalview_itch_v1_12.instrument.size + 
  biva_bivaequities_totalview_itch_v1_12.listing_type.size + 
  biva_bivaequities_totalview_itch_v1_12.listing_exchange.size

-- Display: Orderbook Directory Message
biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer
  index, orderbook = biva_bivaequities_totalview_itch_v1_12.orderbook.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = biva_bivaequities_totalview_itch_v1_12.isin.dissect(buffer, index, packet, parent)

  -- Sec Code: Alpha
  index, sec_code = biva_bivaequities_totalview_itch_v1_12.sec_code.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = biva_bivaequities_totalview_itch_v1_12.currency.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = biva_bivaequities_totalview_itch_v1_12.group.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = biva_bivaequities_totalview_itch_v1_12.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Quantity Tick Size Table Id: Integer
  index, quantity_tick_size_table_id = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Quantity Decimals: Integer
  index, quantity_decimals = biva_bivaequities_totalview_itch_v1_12.quantity_decimals.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = biva_bivaequities_totalview_itch_v1_12.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Integer
  index, price_decimals = biva_bivaequities_totalview_itch_v1_12.price_decimals.dissect(buffer, index, packet, parent)

  -- Delisting Or Maturity Date: Integer
  index, delisting_or_maturity_date = biva_bivaequities_totalview_itch_v1_12.delisting_or_maturity_date.dissect(buffer, index, packet, parent)

  -- Delisting Time: Integer
  index, delisting_time = biva_bivaequities_totalview_itch_v1_12.delisting_time.dissect(buffer, index, packet, parent)

  -- Turnover Ratio: Alpha
  index, turnover_ratio = biva_bivaequities_totalview_itch_v1_12.turnover_ratio.dissect(buffer, index, packet, parent)

  -- Quotation Basis: Alpha
  index, quotation_basis = biva_bivaequities_totalview_itch_v1_12.quotation_basis.dissect(buffer, index, packet, parent)

  -- Instrument: Alpha
  index, instrument = biva_bivaequities_totalview_itch_v1_12.instrument.dissect(buffer, index, packet, parent)

  -- Listing Type: Alpha
  index, listing_type = biva_bivaequities_totalview_itch_v1_12.listing_type.dissect(buffer, index, packet, parent)

  -- Listing Exchange: Alpha
  index, listing_exchange = biva_bivaequities_totalview_itch_v1_12.listing_exchange.dissect(buffer, index, packet, parent)

  -- Cache Orderbook Directory Message record by orderbook
  if show.records and not packet.visited then
    biva_bivaequities_totalview_itch_v1_12.conversation.current.orderbook_directory_message[orderbook] = {
      record_frame = packet.number,
      record_previous = biva_bivaequities_totalview_itch_v1_12.conversation.current.orderbook_directory_message[orderbook],
      orderbook = orderbook,
      isin = isin,
      price_decimals = price_decimals,
    }
  end

  return index
end

-- Dissect: Orderbook Directory Message
biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.orderbook_directory_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quantity Tick Size Message: Orderbook quantity tick table

biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message = {}

-- Size: Quantity Tick Size Message
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.size + 
  biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.size + 
  biva_bivaequities_totalview_itch_v1_12.quantity_start.size

-- Display: Quantity Tick Size Message
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quantity Tick Size Message
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Tick Size Table Id: Integer
  index, tick_size_table_id = biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Quantity Tick Size: Integer
  index, quantity_tick_size = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size.dissect(buffer, index, packet, parent)

  -- Quantity Start: Integer
  index, quantity_start = biva_bivaequities_totalview_itch_v1_12.quantity_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quantity Tick Size Message
biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.quantity_tick_size_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Price Tick Size Message: Orderbook price tick table

biva_bivaequities_totalview_itch_v1_12.price_tick_size_message = {}

-- Size: Price Tick Size Message
biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.size + 
  biva_bivaequities_totalview_itch_v1_12.price_tick_size.size + 
  biva_bivaequities_totalview_itch_v1_12.price_start.size

-- Display: Price Tick Size Message
biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Tick Size Message
biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Tick Size Table Id: Integer
  index, tick_size_table_id = biva_bivaequities_totalview_itch_v1_12.tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size: Integer
  index, price_tick_size = biva_bivaequities_totalview_itch_v1_12.price_tick_size.dissect(buffer, index, packet, parent)

  -- Price Start: Integer
  index, price_start = biva_bivaequities_totalview_itch_v1_12.price_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Tick Size Message
biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.price_tick_size_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message

biva_bivaequities_totalview_itch_v1_12.system_event_message = {}

-- Size: System Event Message
biva_bivaequities_totalview_itch_v1_12.system_event_message.size =
  biva_bivaequities_totalview_itch_v1_12.nanoseconds.size + 
  biva_bivaequities_totalview_itch_v1_12.group.size + 
  biva_bivaequities_totalview_itch_v1_12.event_code.size + 
  biva_bivaequities_totalview_itch_v1_12.orderbook.size

-- Display: System Event Message
biva_bivaequities_totalview_itch_v1_12.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
biva_bivaequities_totalview_itch_v1_12.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = biva_bivaequities_totalview_itch_v1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = biva_bivaequities_totalview_itch_v1_12.group.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = biva_bivaequities_totalview_itch_v1_12.event_code.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = biva_bivaequities_totalview_itch_v1_12.orderbook.lookup(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
biva_bivaequities_totalview_itch_v1_12.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.system_event_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Time Stamp Seconds Message: Itch timestamp, number of seconds since midnight of the system start

biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message = {}

-- Size: Time Stamp Seconds Message
biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.size =
  biva_bivaequities_totalview_itch_v1_12.second.size

-- Display: Time Stamp Seconds Message
biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Stamp Seconds Message
biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Integer
  index, second = biva_bivaequities_totalview_itch_v1_12.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  biva_bivaequities_totalview_itch_v1_12.second.current = second

  if not packet.visited then
    biva_bivaequities_totalview_itch_v1_12.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Time Stamp Seconds Message
biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.time_stamp_seconds_message, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

biva_bivaequities_totalview_itch_v1_12.payload = {}

-- Dispatch: Payload
biva_bivaequities_totalview_itch_v1_12.payload.dispatch = {
  ["T"] = biva_bivaequities_totalview_itch_v1_12.time_stamp_seconds_message.dissect,
  ["S"] = biva_bivaequities_totalview_itch_v1_12.system_event_message.dissect,
  ["L"] = biva_bivaequities_totalview_itch_v1_12.price_tick_size_message.dissect,
  ["M"] = biva_bivaequities_totalview_itch_v1_12.quantity_tick_size_message.dissect,
  ["R"] = biva_bivaequities_totalview_itch_v1_12.orderbook_directory_message.dissect,
  ["F"] = biva_bivaequities_totalview_itch_v1_12.participant_directory_message.dissect,
  ["H"] = biva_bivaequities_totalview_itch_v1_12.orderbook_trading_action_message.dissect,
  ["X"] = biva_bivaequities_totalview_itch_v1_12.orderbook_reference_price_message.dissect,
  ["A"] = biva_bivaequities_totalview_itch_v1_12.add_order_message.dissect,
  ["E"] = biva_bivaequities_totalview_itch_v1_12.order_executed_message.dissect,
  ["C"] = biva_bivaequities_totalview_itch_v1_12.order_executed_with_price_message.dissect,
  ["P"] = biva_bivaequities_totalview_itch_v1_12.trade_message.dissect,
  ["B"] = biva_bivaequities_totalview_itch_v1_12.broken_trade_message.dissect,
  ["D"] = biva_bivaequities_totalview_itch_v1_12.order_delete_message.dissect,
  ["U"] = biva_bivaequities_totalview_itch_v1_12.order_replace_message.dissect,
  ["I"] = biva_bivaequities_totalview_itch_v1_12.indicative_price_quantity_message.dissect,
}

-- Dissect: Payload
biva_bivaequities_totalview_itch_v1_12.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = biva_bivaequities_totalview_itch_v1_12.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Mold Udp 64 Message Header

biva_bivaequities_totalview_itch_v1_12.message_header = {}

-- Size: Message Header
biva_bivaequities_totalview_itch_v1_12.message_header.size =
  biva_bivaequities_totalview_itch_v1_12.message_length.size + 
  biva_bivaequities_totalview_itch_v1_12.message_type.size

-- Display: Message Header
biva_bivaequities_totalview_itch_v1_12.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
biva_bivaequities_totalview_itch_v1_12.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = biva_bivaequities_totalview_itch_v1_12.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 16 values
  index, message_type = biva_bivaequities_totalview_itch_v1_12.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
biva_bivaequities_totalview_itch_v1_12.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.message_header, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Mold Udp64 Message

biva_bivaequities_totalview_itch_v1_12.message = {}

-- Read runtime size of: Message
biva_bivaequities_totalview_itch_v1_12.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
biva_bivaequities_totalview_itch_v1_12.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
biva_bivaequities_totalview_itch_v1_12.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and biva_bivaequities_totalview_itch_v1_12.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.message_sequence_number, UInt64.new(biva_bivaequities_totalview_itch_v1_12.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = biva_bivaequities_totalview_itch_v1_12.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 16 branches
  index = biva_bivaequities_totalview_itch_v1_12.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
biva_bivaequities_totalview_itch_v1_12.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = biva_bivaequities_totalview_itch_v1_12.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.message, buffer(offset, 0))
    local current = biva_bivaequities_totalview_itch_v1_12.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = biva_bivaequities_totalview_itch_v1_12.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    biva_bivaequities_totalview_itch_v1_12.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-----------------------------------------------------------------------
-- End Of Session: Mold Udp64 end of session

biva_bivaequities_totalview_itch_v1_12.end_of_session = {}

-- Display: End Of Session
biva_bivaequities_totalview_itch_v1_12.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
biva_bivaequities_totalview_itch_v1_12.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = biva_bivaequities_totalview_itch_v1_12.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Heartbeat: Mold Udp64 heartbeat

biva_bivaequities_totalview_itch_v1_12.heartbeat = {}

-- Display: Heartbeat
biva_bivaequities_totalview_itch_v1_12.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
biva_bivaequities_totalview_itch_v1_12.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = biva_bivaequities_totalview_itch_v1_12.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Messages: Branch

biva_bivaequities_totalview_itch_v1_12.messages = {}

-- Dispatch: Messages
biva_bivaequities_totalview_itch_v1_12.messages.dispatch = {
  [0] = biva_bivaequities_totalview_itch_v1_12.heartbeat.dissect,
  [65535] = biva_bivaequities_totalview_itch_v1_12.end_of_session.dissect,
}

-- Dissect: Messages
biva_bivaequities_totalview_itch_v1_12.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = biva_bivaequities_totalview_itch_v1_12.messages.dispatch[message_count]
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
    offset = biva_bivaequities_totalview_itch_v1_12.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-----------------------------------------------------------------------
-- Packet Header: Itch Mold Udp 64 Packet Header

biva_bivaequities_totalview_itch_v1_12.packet_header = {}

-- Size: Packet Header
biva_bivaequities_totalview_itch_v1_12.packet_header.size =
  biva_bivaequities_totalview_itch_v1_12.session.size + 
  biva_bivaequities_totalview_itch_v1_12.sequence_number.size + 
  biva_bivaequities_totalview_itch_v1_12.message_count.size

-- Display: Packet Header
biva_bivaequities_totalview_itch_v1_12.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
biva_bivaequities_totalview_itch_v1_12.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = biva_bivaequities_totalview_itch_v1_12.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = biva_bivaequities_totalview_itch_v1_12.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = biva_bivaequities_totalview_itch_v1_12.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  biva_bivaequities_totalview_itch_v1_12.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
biva_bivaequities_totalview_itch_v1_12.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12.fields.packet_header, buffer(offset, 0))
    local index = biva_bivaequities_totalview_itch_v1_12.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = biva_bivaequities_totalview_itch_v1_12.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return biva_bivaequities_totalview_itch_v1_12.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Itch Mold Udp 64 Packet

biva_bivaequities_totalview_itch_v1_12.packet = {}

-- Verify required size of Udp packet
biva_bivaequities_totalview_itch_v1_12.packet.requiredsize = function(buffer)
  return buffer:len() >= biva_bivaequities_totalview_itch_v1_12.packet_header.size
end

-- Dissect Packet
biva_bivaequities_totalview_itch_v1_12.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = biva_bivaequities_totalview_itch_v1_12.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  biva_bivaequities_totalview_itch_v1_12.second.current = data.second.frames[packet.number]
  biva_bivaequities_totalview_itch_v1_12.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = biva_bivaequities_totalview_itch_v1_12.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = biva_bivaequities_totalview_itch_v1_12.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_biva_bivaequities_totalview_itch_v1_12.init()
  biva_bivaequities_totalview_itch_v1_12.second.current = nil
  biva_bivaequities_totalview_itch_v1_12.conversation.current = nil
  biva_bivaequities_totalview_itch_v1_12.conversation.flows = {}
end

-- Dissector for Biva BivaEquities TotalView Itch 1.12
function omi_biva_bivaequities_totalview_itch_v1_12.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_biva_bivaequities_totalview_itch_v1_12.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_biva_bivaequities_totalview_itch_v1_12, buffer(), omi_biva_bivaequities_totalview_itch_v1_12.description, "("..buffer:len().." Bytes)")
  return biva_bivaequities_totalview_itch_v1_12.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Biva BivaEquities TotalView Itch 1.12 (Udp)
local function omi_biva_bivaequities_totalview_itch_v1_12_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not biva_bivaequities_totalview_itch_v1_12.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_biva_bivaequities_totalview_itch_v1_12
  omi_biva_bivaequities_totalview_itch_v1_12.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Biva BivaEquities TotalView Itch 1.12
omi_biva_bivaequities_totalview_itch_v1_12:register_heuristic("udp", omi_biva_bivaequities_totalview_itch_v1_12_udp_heuristic)

-- Register Biva BivaEquities TotalView Itch 1.12 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_biva_bivaequities_totalview_itch_v1_12)
