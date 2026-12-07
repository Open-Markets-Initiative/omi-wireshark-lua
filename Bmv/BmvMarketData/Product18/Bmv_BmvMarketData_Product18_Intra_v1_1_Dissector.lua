-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bmv BmvMarketData Product18 Intra 1.1 Protocol
local omi_bmv_bmvmarketdata_product18_intra_v1_1 = Proto("Omi.Bmv.BmvMarketData.Product18.Intra.v1.1", "Bmv BmvMarketData Product18 Intra 1.1")

-- Protocol table
local bmv_bmvmarketdata_product18_intra_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bmv BmvMarketData Product18 Intra 1.1 Fields
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.amount = ProtoField.new("Amount", "bmv.bmvmarketdata.product18.intra.v1.1.amount", ftypes.DOUBLE)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.auction_indicator = ProtoField.new("Auction Indicator", "bmv.bmvmarketdata.product18.intra.v1.1.auctionindicator", ftypes.STRING, nil, nil, nil, "\"P\" – Opening Auction \"S\" – Other Auctions \" \" – Continuous Market \"N\" – Not Applicable")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.average = ProtoField.new("Average", "bmv.bmvmarketdata.product18.intra.v1.1.average", ftypes.DOUBLE, nil, nil, nil, "Average price of the day")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.beginning_time_of_auction_utc = ProtoField.new("Beginning Time Of Auction", "bmv.bmvmarketdata.product18.intra.v1.1.beginningtimeofauction.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time at which auction begins")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.beginning_time_of_auction = ProtoField.new("Beginning Time Of Auction", "bmv.bmvmarketdata.product18.intra.v1.1.beginningtimeofauction", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time at which auction begins")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.book_value = ProtoField.new("Book Value", "bmv.bmvmarketdata.product18.intra.v1.1.bookvalue", ftypes.DOUBLE, nil, nil, nil, "Book value by stock")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.buy = ProtoField.new("Buy", "bmv.bmvmarketdata.product18.intra.v1.1.buy", ftypes.STRING, nil, nil, nil, "Buyers’ brokerage house short key")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.buy_volume = ProtoField.new("Buy Volume", "bmv.bmvmarketdata.product18.intra.v1.1.buyvolume", ftypes.INT64)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.component = ProtoField.new("Component", "bmv.bmvmarketdata.product18.intra.v1.1.component", ftypes.STRING, nil, nil, nil, "See Indices Components Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.concertation = ProtoField.new("Concertation", "bmv.bmvmarketdata.product18.intra.v1.1.concertation", ftypes.STRING, nil, nil, nil, "See the table of Concertation Type Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.concertation_type = ProtoField.new("Concertation Type", "bmv.bmvmarketdata.product18.intra.v1.1.concertationtype", ftypes.STRING, nil, nil, nil, "See the table of Concertation Type Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.datetime_utc = ProtoField.new("Datetime", "bmv.bmvmarketdata.product18.intra.v1.1.datetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time the packet is created")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.datetime = ProtoField.new("Datetime", "bmv.bmvmarketdata.product18.intra.v1.1.datetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time the packet is created")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.end_auction_time_utc = ProtoField.new("End Auction Time", "bmv.bmvmarketdata.product18.intra.v1.1.endauctiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time at which auction ends")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.end_auction_time = ProtoField.new("End Auction Time", "bmv.bmvmarketdata.product18.intra.v1.1.endauctiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time at which auction ends")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.ending_time_utc = ProtoField.new("Ending Time", "bmv.bmvmarketdata.product18.intra.v1.1.endingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Recess official ending time. Only used when an official recess or automatic recess occurred.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.ending_time = ProtoField.new("Ending Time", "bmv.bmvmarketdata.product18.intra.v1.1.endingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Recess official ending time. Only used when an official recess or automatic recess occurred.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.event_code = ProtoField.new("Event Code", "bmv.bmvmarketdata.product18.intra.v1.1.eventcode", ftypes.STRING, nil, nil, nil, "See the table of System Event Codes Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.existing_postures = ProtoField.new("Existing Postures", "bmv.bmvmarketdata.product18.intra.v1.1.existingpostures", ftypes.STRING, nil, nil, nil, "For value equal to \"1\", True (there are postures), otherwise False (there are no postures).")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.firm = ProtoField.new("Firm", "bmv.bmvmarketdata.product18.intra.v1.1.firm", ftypes.STRING, nil, nil, nil, "Managing Brokerage Firm")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.income = ProtoField.new("Income", "bmv.bmvmarketdata.product18.intra.v1.1.income", ftypes.STRING, nil, nil, nil, "V-Variable income F-Fixed Income W-Warrants")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices = ProtoField.new("Indices", "bmv.bmvmarketdata.product18.intra.v1.1.indices", ftypes.DOUBLE, nil, nil, nil, "Indices value")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices_hour_utc = ProtoField.new("Indices Hour", "bmv.bmvmarketdata.product18.intra.v1.1.indiceshour.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time Indices was calculated")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices_hour = ProtoField.new("Indices Hour", "bmv.bmvmarketdata.product18.intra.v1.1.indiceshour", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time Indices was calculated")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices_status = ProtoField.new("Indices Status", "bmv.bmvmarketdata.product18.intra.v1.1.indicesstatus", ftypes.STRING, nil, nil, nil, "See Indices Status Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.instrument_number = ProtoField.new("Instrument Number", "bmv.bmvmarketdata.product18.intra.v1.1.instrumentnumber", ftypes.INT32, nil, nil, nil, "Always zero")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.instrument_status = ProtoField.new("Instrument Status", "bmv.bmvmarketdata.product18.intra.v1.1.instrumentstatus", ftypes.STRING, nil, nil, nil, "See the table of Instrument Status Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.issuer = ProtoField.new("Issuer", "bmv.bmvmarketdata.product18.intra.v1.1.issuer", ftypes.STRING, nil, nil, nil, "Issuers code")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.last = ProtoField.new("Last", "bmv.bmvmarketdata.product18.intra.v1.1.last", ftypes.DOUBLE, nil, nil, nil, "Last time price")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.length = ProtoField.new("Length", "bmv.bmvmarketdata.product18.intra.v1.1.length", ftypes.INT16, nil, nil, nil, "Packet length, including header and all attached messages")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.market = ProtoField.new("Market", "bmv.bmvmarketdata.product18.intra.v1.1.market", ftypes.STRING, nil, nil, nil, "See the table of Markets Catalog (only used when there is an official recess) on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.market_data_group = ProtoField.new("Market Data Group", "bmv.bmvmarketdata.product18.intra.v1.1.marketdatagroup", ftypes.INT8, nil, nil, nil, "See Market Data Groups Catalog")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.maximum = ProtoField.new("Maximum", "bmv.bmvmarketdata.product18.intra.v1.1.maximum", ftypes.DOUBLE, nil, nil, nil, "Maximum price")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.maximum_volume = ProtoField.new("Maximum Volume", "bmv.bmvmarketdata.product18.intra.v1.1.maximumvolume", ftypes.INT64)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_length = ProtoField.new("Message Length", "bmv.bmvmarketdata.product18.intra.v1.1.messagelength", ftypes.INT16, nil, nil, nil, "Indicates message length contained in this message block")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_type = ProtoField.new("Message Type", "bmv.bmvmarketdata.product18.intra.v1.1.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying the message")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.minimum = ProtoField.new("Minimum", "bmv.bmvmarketdata.product18.intra.v1.1.minimum", ftypes.DOUBLE, nil, nil, nil, "Minimum price")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.movement = ProtoField.new("Movement", "bmv.bmvmarketdata.product18.intra.v1.1.movement", ftypes.STRING, nil, nil, nil, "A-Registry operation U-Operation authorization C-Placement operation B-Delete operation")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number = ProtoField.new("Number", "bmv.bmvmarketdata.product18.intra.v1.1.number", ftypes.INT32, nil, nil, nil, "Virtual trade number")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_buy_transactions = ProtoField.new("Number Of Buy Transactions", "bmv.bmvmarketdata.product18.intra.v1.1.numberofbuytransactions", ftypes.INT32)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_operations = ProtoField.new("Number Of Operations", "bmv.bmvmarketdata.product18.intra.v1.1.numberofoperations", ftypes.INT32)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_orders = ProtoField.new("Number Of Orders", "bmv.bmvmarketdata.product18.intra.v1.1.numberoforders", ftypes.INT16, nil, nil, nil, "Level number of orders (Document label: Number of orders-1)")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_sales_transactions = ProtoField.new("Number Of Sales Transactions", "bmv.bmvmarketdata.product18.intra.v1.1.numberofsalestransactions", ftypes.INT32)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.offer_direction = ProtoField.new("Offer Direction", "bmv.bmvmarketdata.product18.intra.v1.1.offerdirection", ftypes.STRING, nil, nil, nil, "C-Buy V-Sell")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.offer_type = ProtoField.new("Offer Type", "bmv.bmvmarketdata.product18.intra.v1.1.offertype", ftypes.STRING, nil, nil, nil, "See the Public Offerings Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.opening_price = ProtoField.new("Opening Price", "bmv.bmvmarketdata.product18.intra.v1.1.openingprice", ftypes.DOUBLE)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.operation_type = ProtoField.new("Operation Type", "bmv.bmvmarketdata.product18.intra.v1.1.operationtype", ftypes.STRING, nil, nil, nil, "See the table of Type of Operation Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.percentage = ProtoField.new("Percentage", "bmv.bmvmarketdata.product18.intra.v1.1.percentage", ftypes.DOUBLE, nil, nil, nil, "Percentage points")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price = ProtoField.new("Price", "bmv.bmvmarketdata.product18.intra.v1.1.price", ftypes.DOUBLE, nil, nil, nil, "Operation price")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_level = ProtoField.new("Price Level", "bmv.bmvmarketdata.product18.intra.v1.1.pricelevel", ftypes.STRING, nil, nil, nil, "One price level of the Depth message")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_rate = ProtoField.new("Price Rate", "bmv.bmvmarketdata.product18.intra.v1.1.pricerate", ftypes.DOUBLE, nil, nil, nil, "Operation registry price")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_setter = ProtoField.new("Price Setter", "bmv.bmvmarketdata.product18.intra.v1.1.pricesetter", ftypes.STRING, nil, nil, nil, "For value equal to 1, be taken as true; otherwise, false.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.probable_allocation_price = ProtoField.new("Probable Allocation Price", "bmv.bmvmarketdata.product18.intra.v1.1.probableallocationprice", ftypes.DOUBLE)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.purchase_or_sale_levels = ProtoField.new("Purchase Or Sale Levels", "bmv.bmvmarketdata.product18.intra.v1.1.purchaseorsalelevels", ftypes.INT8, nil, nil, nil, "Number of buy or sale levels to be sent")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.registered_volume = ProtoField.new("Registered Volume", "bmv.bmvmarketdata.product18.intra.v1.1.registeredvolume", ftypes.INT64)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sales_volume = ProtoField.new("Sales Volume", "bmv.bmvmarketdata.product18.intra.v1.1.salesvolume", ftypes.INT64)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sector = ProtoField.new("Sector", "bmv.bmvmarketdata.product18.intra.v1.1.sector", ftypes.INT8, nil, nil, nil, "See Industry Classification on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sell = ProtoField.new("Sell", "bmv.bmvmarketdata.product18.intra.v1.1.sell", ftypes.STRING, nil, nil, nil, "Seller’s brokerage house short key")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sending_time_utc = ProtoField.new("Sending Time", "bmv.bmvmarketdata.product18.intra.v1.1.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Recess’s official sending time. Only used when official recess has occurred.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sending_time = ProtoField.new("Sending Time", "bmv.bmvmarketdata.product18.intra.v1.1.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Recess’s official sending time. Only used when official recess has occurred.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sequence_number = ProtoField.new("Sequence Number", "bmv.bmvmarketdata.product18.intra.v1.1.sequencenumber", ftypes.INT32, nil, nil, nil, "Sequence number of the first message attached to header")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.series = ProtoField.new("Series", "bmv.bmvmarketdata.product18.intra.v1.1.series", ftypes.STRING, nil, nil, nil, "Series code")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.session = ProtoField.new("Session", "bmv.bmvmarketdata.product18.intra.v1.1.session", ftypes.INT8, nil, nil, nil, "Current session identifier")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.settlement = ProtoField.new("Settlement", "bmv.bmvmarketdata.product18.intra.v1.1.settlement", ftypes.STRING, nil, nil, nil, "See the table of Settlement Type Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.settlement_date_utc = ProtoField.new("Settlement Date", "bmv.bmvmarketdata.product18.intra.v1.1.settlementdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.settlement_date = ProtoField.new("Settlement Date", "bmv.bmvmarketdata.product18.intra.v1.1.settlementdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.side = ProtoField.new("Side", "bmv.bmvmarketdata.product18.intra.v1.1.side", ftypes.INT8, nil, nil, nil, "O - Buy, 1 - Sell")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.theoretical_current_price = ProtoField.new("Theoretical Current Price", "bmv.bmvmarketdata.product18.intra.v1.1.theoreticalcurrentprice", ftypes.DOUBLE, nil, nil, nil, "Tracs' last theoretical price")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.total_messages = ProtoField.new("Total Messages", "bmv.bmvmarketdata.product18.intra.v1.1.totalmessages", ftypes.INT8, nil, nil, nil, "Number of messages after the header")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trac_number = ProtoField.new("Trac Number", "bmv.bmvmarketdata.product18.intra.v1.1.tracnumber", ftypes.INT32, nil, nil, nil, "Unique code during TRACs life")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_date_utc = ProtoField.new("Trade Date", "bmv.bmvmarketdata.product18.intra.v1.1.tradedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date operation was carried out")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_date = ProtoField.new("Trade Date", "bmv.bmvmarketdata.product18.intra.v1.1.tradedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date operation was carried out")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_number = ProtoField.new("Trade Number", "bmv.bmvmarketdata.product18.intra.v1.1.tradenumber", ftypes.INT32, nil, nil, nil, "Stamp number by instrument")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_time_utc = ProtoField.new("Trade Time", "bmv.bmvmarketdata.product18.intra.v1.1.tradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the operation was carried out")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_time = ProtoField.new("Trade Time", "bmv.bmvmarketdata.product18.intra.v1.1.tradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the operation was carried out")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trend = ProtoField.new("Trend", "bmv.bmvmarketdata.product18.intra.v1.1.trend", ftypes.STRING, nil, nil, nil, "See Trend Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.value_type = ProtoField.new("Value Type", "bmv.bmvmarketdata.product18.intra.v1.1.valuetype", ftypes.STRING)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.variation = ProtoField.new("Variation", "bmv.bmvmarketdata.product18.intra.v1.1.variation", ftypes.DOUBLE, nil, nil, nil, "Variation points")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.virtual_trades_status = ProtoField.new("Virtual Trades Status", "bmv.bmvmarketdata.product18.intra.v1.1.virtualtradesstatus", ftypes.STRING, nil, nil, nil, "A-Addition B-Deletion (Document label: Status)")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.volatility = ProtoField.new("Volatility", "bmv.bmvmarketdata.product18.intra.v1.1.volatility", ftypes.DOUBLE, nil, nil, nil, "Volatility instrument.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.volume = ProtoField.new("Volume", "bmv.bmvmarketdata.product18.intra.v1.1.volume", ftypes.INT32, nil, nil, nil, "Traded stocks")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.volume_long = ProtoField.new("Volume Long", "bmv.bmvmarketdata.product18.intra.v1.1.volumelong", ftypes.INT64, nil, nil, nil, "Traded volume")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.weighted_average_price = ProtoField.new("Weighted Average Price", "bmv.bmvmarketdata.product18.intra.v1.1.weightedaverageprice", ftypes.DOUBLE, nil, nil, nil, "Average price instrument.")

-- Bmv BmvMarketData Product18 Intra 1.1 Framing
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.intra_multicast_header = ProtoField.new("INTRA Multicast Header", "bmv.bmvmarketdata.product18.intra.v1.1.intramulticastheader", ftypes.STRING, nil, nil, nil, "BMV INTRA Multicast Header")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_block = ProtoField.new("Message Block", "bmv.bmvmarketdata.product18.intra.v1.1.messageblock", ftypes.STRING, nil, nil, nil, "BMV INTRA Multicast message block")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_header = ProtoField.new("Message Header", "bmv.bmvmarketdata.product18.intra.v1.1.messageheader", ftypes.STRING, nil, nil, nil, "Message length and message type")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.packet = ProtoField.new("Packet", "bmv.bmvmarketdata.product18.intra.v1.1.packet", ftypes.STRING, nil, nil, nil, "Bmv INTRA Multicast Udp Packet")

-- Bmv BmvMarketData Product18 1.1 Application Messages
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.best_offer_message = ProtoField.new("Best Offer Message", "bmv.bmvmarketdata.product18.intra.v1.1.bestoffermessage", ftypes.STRING, nil, nil, nil, "Message sent by instrument when best offer changes in the electronic book.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.capital_trades_message = ProtoField.new("Capital Trades Message", "bmv.bmvmarketdata.product18.intra.v1.1.capitaltradesmessage", ftypes.STRING, nil, nil, nil, "Contains information on any BMV accepted transaction.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.continuous_auctions_beginning_message = ProtoField.new("Continuous Auctions Beginning Message", "bmv.bmvmarketdata.product18.intra.v1.1.continuousauctionsbeginningmessage", ftypes.STRING, nil, nil, nil, "Sent at the moment one of the Continuous, Volatility or SIC auctions is generated.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.depth_message = ProtoField.new("Depth Message", "bmv.bmvmarketdata.product18.intra.v1.1.depthmessage", ftypes.STRING, nil, nil, nil, "Market depth: up to 20 best buy or sale price levels (10 on the derivatives groups 7, 8 and 19), as many as Purchase or sale levels.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.events_system_message = ProtoField.new("Events System Message", "bmv.bmvmarketdata.product18.intra.v1.1.eventssystemmessage", ftypes.STRING, nil, nil, nil, "The system of events message is used to inform that an event has occurred, which needs to be of public domain.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.general_indices_message = ProtoField.new("General Indices Message", "bmv.bmvmarketdata.product18.intra.v1.1.generalindicesmessage", ftypes.STRING, nil, nil, nil, "Information about the MSE Indices.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.inav_message = ProtoField.new("Inav Message", "bmv.bmvmarketdata.product18.intra.v1.1.inavmessage", ftypes.STRING, nil, nil, nil, "TRACS dissemination during continuous market trading hours.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.middle_price_existing_quotes_message = ProtoField.new("Middle Price Existing Quotes Message", "bmv.bmvmarketdata.product18.intra.v1.1.middlepriceexistingquotesmessage", ftypes.STRING, nil, nil, nil, "Generated when an instrument enters a posture in the hidden electronic Middle Price book.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.mutual_fund_trades_message = ProtoField.new("Mutual Fund Trades Message", "bmv.bmvmarketdata.product18.intra.v1.1.mutualfundtradesmessage", ftypes.STRING, nil, nil, nil, "Contains any mutual funds operation realized.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.probable_allocation_price_message = ProtoField.new("Probable Allocation Price Message", "bmv.bmvmarketdata.product18.intra.v1.1.probableallocationpricemessage", ftypes.STRING, nil, nil, nil, "Sent during any auction type (Opening, Continuous, Volatility and Intraday) and only on instruments where there is already a virtual match or pre-allocation.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.registry_operations_message = ProtoField.new("Registry Operations Message", "bmv.bmvmarketdata.product18.intra.v1.1.registryoperationsmessage", ftypes.STRING, nil, nil, nil, "Sent whenever there is a debt or capital instrument placement.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.status_changes_message = ProtoField.new("Status Changes Message", "bmv.bmvmarketdata.product18.intra.v1.1.statuschangesmessage", ftypes.STRING, nil, nil, nil, "All instruments are in a certain status before and during trading session.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.tradability_message = ProtoField.new("Tradability Message", "bmv.bmvmarketdata.product18.intra.v1.1.tradabilitymessage", ftypes.STRING, nil, nil, nil, "Message sent every half hour during trading session, informing general tradability by instrument.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_cancellation_message = ProtoField.new("Trade Cancellation Message", "bmv.bmvmarketdata.product18.intra.v1.1.tradecancellationmessage", ftypes.STRING, nil, nil, nil, "This message is sent when a transaction is cancelled from the BMV system.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.virtual_trades_message = ProtoField.new("Virtual Trades Message", "bmv.bmvmarketdata.product18.intra.v1.1.virtualtradesmessage", ftypes.STRING, nil, nil, nil, "When an operation has been pre-assigned to the at closing and average day Price electronic books, a virtual trade message is sent, where also notifying of this operation.")
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.weighted_average_price_settlement_prices_message = ProtoField.new("Weighted Average Price Settlement Prices Message", "bmv.bmvmarketdata.product18.intra.v1.1.weightedaveragepricesettlementpricesmessage", ftypes.STRING, nil, nil, nil, "For equities market, this message will be sent for each operation containing weighted average price per instrument generated within WAP calculation period (last 20 minutes of trading).")

-- Bmv BmvMarketData Product18 Intra 1.1 Generated Fields
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_block_index = ProtoField.new("Message Block Index", "bmv.bmvmarketdata.product18.intra.v1.1.messageblockindex", ftypes.UINT16)
omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_level_index = ProtoField.new("Price Level Index", "bmv.bmvmarketdata.product18.intra.v1.1.pricelevelindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.undecoded = ProtoExpert.new("bmv.bmvmarketdata.product18.intra.v1.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.trailing_bytes = ProtoExpert.new("bmv.bmvmarketdata.product18.intra.v1.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.message_length_too_small = ProtoExpert.new("bmv.bmvmarketdata.product18.intra.v1.1.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.uncounted = ProtoExpert.new("bmv.bmvmarketdata.product18.intra.v1.1.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Bmv BmvMarketData Product18 Intra 1.1 Formatting
-----------------------------------------------------------------------

-- Text field character encoding (Wireshark ENC_ constant)
bmv_bmvmarketdata_product18_intra_v1_1.text_encoding = ENC_ASCII

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Bmv BmvMarketData Product18 Intra 1.1 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.repeating_groups = true
show.indexes = true

-- Register Bmv BmvMarketData Product18 Intra 1.1 Show Options
omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_application_messages then
    show.application_messages = omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_headers then
    show.headers = omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_headers
  end
  if show.repeating_groups ~= omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_repeating_groups then
    show.repeating_groups = omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_repeating_groups
  end
  if show.structs ~= omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_structs then
    show.structs = omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_structs
  end
  if show.indexes ~= omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_indexes then
    show.indexes = omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.show_indexes
  end
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format ~= omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.timestamp_format then
    bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format = omi_bmv_bmvmarketdata_product18_intra_v1_1.prefs.timestamp_format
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
-- Bmv BmvMarketData Product18 Intra 1.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Amount

bmv_bmvmarketdata_product18_intra_v1_1.amount = {}

-- Size: Amount
bmv_bmvmarketdata_product18_intra_v1_1.amount.size = 8

-- Parse: Amount
bmv_bmvmarketdata_product18_intra_v1_1.amount.parse = TvbRange.int64

-- Display: Amount
bmv_bmvmarketdata_product18_intra_v1_1.amount.display = function(value)
  return "Amount: "..value
end

-- Translate: Amount
bmv_bmvmarketdata_product18_intra_v1_1.amount.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Amount
bmv_bmvmarketdata_product18_intra_v1_1.amount.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.amount.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.amount.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.amount.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Indicator: "P" – Opening Auction "S" – Other Auctions " " – Continuous Market "N" – Not
-- Applicable

bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator = {}

-- Size: Auction Indicator
bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.size = 1

-- Parse: Auction Indicator
bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.parse = TvbRange.string

-- Display: Auction Indicator
bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.display = function(value)
  if value == "P" then
    return "Auction Indicator: Opening Auction (P)"
  end
  if value == "S" then
    return "Auction Indicator: Other Auctions (S)"
  end
  if value == " " then
    return "Auction Indicator: Continuous Market (<whitespace>)"
  end
  if value == "N" then
    return "Auction Indicator: Not Applicable (N)"
  end

  return "Auction Indicator: Unknown("..value..")"
end

-- Dissect: Auction Indicator
bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.auction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Average: Average price of the day

bmv_bmvmarketdata_product18_intra_v1_1.average = {}

-- Size: Average
bmv_bmvmarketdata_product18_intra_v1_1.average.size = 8

-- Parse: Average
bmv_bmvmarketdata_product18_intra_v1_1.average.parse = TvbRange.int64

-- Display: Average
bmv_bmvmarketdata_product18_intra_v1_1.average.display = function(value)
  return "Average: "..value
end

-- Translate: Average
bmv_bmvmarketdata_product18_intra_v1_1.average.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Average
bmv_bmvmarketdata_product18_intra_v1_1.average.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.average.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.average.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.average.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.average.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.average, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Beginning Time Of Auction: Time at which auction begins

bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction = {}

-- Size: Beginning Time Of Auction
bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction.size = 8

-- Parse: Beginning Time Of Auction
bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction.parse = TvbRange.int64

-- Dissect: Beginning Time Of Auction
bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.beginning_time_of_auction
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.beginning_time_of_auction_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Book Value: Book value by stock

bmv_bmvmarketdata_product18_intra_v1_1.book_value = {}

-- Size: Book Value
bmv_bmvmarketdata_product18_intra_v1_1.book_value.size = 8

-- Parse: Book Value
bmv_bmvmarketdata_product18_intra_v1_1.book_value.parse = TvbRange.int64

-- Display: Book Value
bmv_bmvmarketdata_product18_intra_v1_1.book_value.display = function(value)
  return "Book Value: "..value
end

-- Translate: Book Value
bmv_bmvmarketdata_product18_intra_v1_1.book_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Book Value
bmv_bmvmarketdata_product18_intra_v1_1.book_value.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.book_value.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.book_value.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.book_value.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.book_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.book_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy: Buyers’ brokerage house short key

bmv_bmvmarketdata_product18_intra_v1_1.buy = {}

-- Size: Buy
bmv_bmvmarketdata_product18_intra_v1_1.buy.size = 5

-- Display: Buy
bmv_bmvmarketdata_product18_intra_v1_1.buy.display = function(value)
  return "Buy: "..value
end

-- Dissect: Buy
bmv_bmvmarketdata_product18_intra_v1_1.buy.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.buy.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product18_intra_v1_1.buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.buy, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Volume

bmv_bmvmarketdata_product18_intra_v1_1.buy_volume = {}

-- Size: Buy Volume
bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.size = 8

-- Parse: Buy Volume
bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.parse = TvbRange.int64

-- Display: Buy Volume
bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.display = function(value)
  return "Buy Volume: "..value
end

-- Dissect: Buy Volume
bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.buy_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Component: See Indices Components Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.component = {}

-- Size: Component
bmv_bmvmarketdata_product18_intra_v1_1.component.size = 2

-- Display: Component
bmv_bmvmarketdata_product18_intra_v1_1.component.display = function(value)
  return "Component: "..value
end

-- Dissect: Component
bmv_bmvmarketdata_product18_intra_v1_1.component.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.component.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product18_intra_v1_1.component.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.component, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Concertation: See the table of Concertation Type Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.concertation = {}

-- Size: Concertation
bmv_bmvmarketdata_product18_intra_v1_1.concertation.size = 1

-- Parse: Concertation
bmv_bmvmarketdata_product18_intra_v1_1.concertation.parse = TvbRange.string

-- Display: Concertation
bmv_bmvmarketdata_product18_intra_v1_1.concertation.labels = {
  ["C"] = "Concertation: Crossing Operation (C)",
  ["O"] = "Concertation: Order Closing (O)",
  ["H"] = "Concertation: Operation At Closing Price (H)",
  ["D"] = "Concertation: Operation After Closing (D)",
  ["M"] = "Concertation: Operation At Medium Price (M)",
  ["P"] = "Concertation: Operation At Average Price For The Day (P)",
  ["X"] = "Concertation: Block Operations By Exception (X)",
  ["v"] = "Concertation: Vwap Operations By Exception (v)",
  ["w"] = "Concertation: Twap Operations By Exception (w)",
  ["%"] = "Concertation: Basket Trading (%)",
  ["x"] = "Concertation: Otc Recent Operations (x)",
  ["y"] = "Concertation: Otc Agreed Operations (y)",
  ["A"] = "Concertation: Buy Auto Entry (A)",
  ["B"] = "Concertation: Sell Auto Entry (B)",
  ["E"] = "Concertation: Block Trade (E)",
  ["F"] = "Concertation: Leg Of Blocktrade For Chain Of Forwards (F)",
  ["G"] = "Concertation: Leg Of Chain Of Forwards (G)",
  ["J"] = "Concertation: Leg Of Crossing Of Foreign Currency Strategy (J)",
  ["K"] = "Concertation: Sell Leg Auto Entry Of Foreign Currency Strategy (K)",
  ["L"] = "Concertation: Buy Leg Auto Entry Of Foreign Currency Strategy (L)",
  ["N"] = "Concertation: Leg Of Foreign Currency Strategy (N)",
  ["Q"] = "Concertation: Leg Of Round Of Foreign Currency Strategy (Q)",
  ["R"] = "Concertation: Leg Of Crossing Of Chain Of Forwards (R)",
  ["S"] = "Concertation: Sell Leg Auto Entry Of Chain Of Forwards (S)",
  ["T"] = "Concertation: Buy Leg Auto Entry Of Chain Of Forwards (T)",
  ["U"] = "Concertation: Leg Of Auction Of Chain Of Forwards (U)",
  ["V"] = "Concertation: Leg Of Round Of Chain Of Forwards (V)",
  ["W"] = "Concertation: Chains Of Forwards (W)",
  ["Y"] = "Concertation: Leg Of Rollover Crossing (Y)",
  ["Z"] = "Concertation: Sell Leg Auto Entry Of Rollover (Z)",
  ["a"] = "Concertation: Buy Leg Auto Entry Of Rollover (a)",
  ["b"] = "Concertation: Leg Of Round Of Rollover (b)",
  ["c"] = "Concertation: Depth Of Round Of Chain Of Forwards (c)",
  ["d"] = "Concertation: Auction Of Chain Of Forwards (d)",
  ["e"] = "Concertation: Depth Of Round (e)",
  ["f"] = "Concertation: Round Of Chain Of Forwards (f)",
  ["g"] = "Concertation: Rollover Sentra (g)",
  ["h"] = "Concertation: Type Round (h)",
  ["i"] = "Concertation: Auctions (i)",
  ["j"] = "Concertation: Leg Of Block Trade Of Rollover (j)",
  ["k"] = "Concertation: Leg Of Block Trade Of Foreign Currency Strategy (k)",
  ["l"] = "Concertation: Block Trade Of Foreign Currency Strategy (l)",
  ["m"] = "Concertation: Block Trade Of Chain Of Forwards (m)",
  ["n"] = "Concertation: Blocktrade Of Rollover (n)",
  ["o"] = "Concertation: Crossing Of Chain Of Forwards (o)",
  ["p"] = "Concertation: Sell Auto Entry Of Chain Of Forwards (p)",
  ["q"] = "Concertation: Buy Auto Entry Of Chain Of Forwards (q)",
  ["r"] = "Concertation: Swap Block Trade (r)",
  ["s"] = "Concertation: Swap Block Trade With Continuous Coupon (s)",
  ["t"] = "Concertation: Block Trade Of Unwind (t)",
  ["u"] = "Concertation: Block Trade Of Substitution (u)",
  ["z"] = "Concertation: Voice Over (z)",
  ["#"] = "Concertation: Firm Order (#)",
  ["I"] = "Concertation: Ipo Cross (I)",
  ["+"] = "Concertation: Unintentional Self Cross (+)",
  ["&"] = "Concertation: Without Concertation (&)",
  ["("] = "Concertation: Inav To Closing Price Trading (()",
  [")"] = "Concertation: Inav After Closing ())",
}

bmv_bmvmarketdata_product18_intra_v1_1.concertation.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.concertation.labels[value] or "Concertation: Unknown("..value..")"
end

-- Dissect: Concertation
bmv_bmvmarketdata_product18_intra_v1_1.concertation.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.concertation.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.concertation.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.concertation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.concertation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Concertation Type: See the table of Concertation Type Catalog on the Connections and Appendix
-- document

bmv_bmvmarketdata_product18_intra_v1_1.concertation_type = {}

-- Size: Concertation Type
bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.size = 1

-- Parse: Concertation Type
bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.parse = TvbRange.string

-- Display: Concertation Type
bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.labels = {
  ["C"] = "Concertation Type: Crossing Operation (C)",
  ["O"] = "Concertation Type: Order Closing (O)",
  ["H"] = "Concertation Type: Operation At Closing Price (H)",
  ["D"] = "Concertation Type: Operation After Closing (D)",
  ["M"] = "Concertation Type: Operation At Medium Price (M)",
  ["P"] = "Concertation Type: Operation At Average Price For The Day (P)",
  ["X"] = "Concertation Type: Block Operations By Exception (X)",
  ["v"] = "Concertation Type: Vwap Operations By Exception (v)",
  ["w"] = "Concertation Type: Twap Operations By Exception (w)",
  ["%"] = "Concertation Type: Basket Trading (%)",
  ["x"] = "Concertation Type: Otc Recent Operations (x)",
  ["y"] = "Concertation Type: Otc Agreed Operations (y)",
  ["A"] = "Concertation Type: Buy Auto Entry (A)",
  ["B"] = "Concertation Type: Sell Auto Entry (B)",
  ["E"] = "Concertation Type: Block Trade (E)",
  ["F"] = "Concertation Type: Leg Of Blocktrade For Chain Of Forwards (F)",
  ["G"] = "Concertation Type: Leg Of Chain Of Forwards (G)",
  ["J"] = "Concertation Type: Leg Of Crossing Of Foreign Currency Strategy (J)",
  ["K"] = "Concertation Type: Sell Leg Auto Entry Of Foreign Currency Strategy (K)",
  ["L"] = "Concertation Type: Buy Leg Auto Entry Of Foreign Currency Strategy (L)",
  ["N"] = "Concertation Type: Leg Of Foreign Currency Strategy (N)",
  ["Q"] = "Concertation Type: Leg Of Round Of Foreign Currency Strategy (Q)",
  ["R"] = "Concertation Type: Leg Of Crossing Of Chain Of Forwards (R)",
  ["S"] = "Concertation Type: Sell Leg Auto Entry Of Chain Of Forwards (S)",
  ["T"] = "Concertation Type: Buy Leg Auto Entry Of Chain Of Forwards (T)",
  ["U"] = "Concertation Type: Leg Of Auction Of Chain Of Forwards (U)",
  ["V"] = "Concertation Type: Leg Of Round Of Chain Of Forwards (V)",
  ["W"] = "Concertation Type: Chains Of Forwards (W)",
  ["Y"] = "Concertation Type: Leg Of Rollover Crossing (Y)",
  ["Z"] = "Concertation Type: Sell Leg Auto Entry Of Rollover (Z)",
  ["a"] = "Concertation Type: Buy Leg Auto Entry Of Rollover (a)",
  ["b"] = "Concertation Type: Leg Of Round Of Rollover (b)",
  ["c"] = "Concertation Type: Depth Of Round Of Chain Of Forwards (c)",
  ["d"] = "Concertation Type: Auction Of Chain Of Forwards (d)",
  ["e"] = "Concertation Type: Depth Of Round (e)",
  ["f"] = "Concertation Type: Round Of Chain Of Forwards (f)",
  ["g"] = "Concertation Type: Rollover Sentra (g)",
  ["h"] = "Concertation Type: Type Round (h)",
  ["i"] = "Concertation Type: Auctions (i)",
  ["j"] = "Concertation Type: Leg Of Block Trade Of Rollover (j)",
  ["k"] = "Concertation Type: Leg Of Block Trade Of Foreign Currency Strategy (k)",
  ["l"] = "Concertation Type: Block Trade Of Foreign Currency Strategy (l)",
  ["m"] = "Concertation Type: Block Trade Of Chain Of Forwards (m)",
  ["n"] = "Concertation Type: Blocktrade Of Rollover (n)",
  ["o"] = "Concertation Type: Crossing Of Chain Of Forwards (o)",
  ["p"] = "Concertation Type: Sell Auto Entry Of Chain Of Forwards (p)",
  ["q"] = "Concertation Type: Buy Auto Entry Of Chain Of Forwards (q)",
  ["r"] = "Concertation Type: Swap Block Trade (r)",
  ["s"] = "Concertation Type: Swap Block Trade With Continuous Coupon (s)",
  ["t"] = "Concertation Type: Block Trade Of Unwind (t)",
  ["u"] = "Concertation Type: Block Trade Of Substitution (u)",
  ["z"] = "Concertation Type: Voice Over (z)",
  ["#"] = "Concertation Type: Firm Order (#)",
  ["I"] = "Concertation Type: Ipo Cross (I)",
  ["+"] = "Concertation Type: Unintentional Self Cross (+)",
  ["&"] = "Concertation Type: Without Concertation (&)",
  ["("] = "Concertation Type: Inav To Closing Price Trading (()",
  [")"] = "Concertation Type: Inav After Closing ())",
}

bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.labels[value] or "Concertation Type: Unknown("..value..")"
end

-- Dissect: Concertation Type
bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.concertation_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Datetime: Date and time the packet is created

bmv_bmvmarketdata_product18_intra_v1_1.datetime = {}

-- Size: Datetime
bmv_bmvmarketdata_product18_intra_v1_1.datetime.size = 8

-- Parse: Datetime
bmv_bmvmarketdata_product18_intra_v1_1.datetime.parse = TvbRange.int64

-- Dissect: Datetime
bmv_bmvmarketdata_product18_intra_v1_1.datetime.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.datetime.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.datetime.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.datetime
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.datetime_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- End Auction Time: Time at which auction ends

bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time = {}

-- Size: End Auction Time
bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time.size = 8

-- Parse: End Auction Time
bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time.parse = TvbRange.int64

-- Dissect: End Auction Time
bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.end_auction_time
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.end_auction_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Ending Time: Recess official ending time. Only used when an official recess or automatic recess
-- occurred.

bmv_bmvmarketdata_product18_intra_v1_1.ending_time = {}

-- Size: Ending Time
bmv_bmvmarketdata_product18_intra_v1_1.ending_time.size = 8

-- Parse: Ending Time
bmv_bmvmarketdata_product18_intra_v1_1.ending_time.parse = TvbRange.int64

-- Dissect: Ending Time
bmv_bmvmarketdata_product18_intra_v1_1.ending_time.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.ending_time.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.ending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.ending_time
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.ending_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See the table of System Event Codes Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.event_code = {}

-- Size: Event Code
bmv_bmvmarketdata_product18_intra_v1_1.event_code.size = 1

-- Parse: Event Code
bmv_bmvmarketdata_product18_intra_v1_1.event_code.parse = TvbRange.string

-- Display: Event Code
bmv_bmvmarketdata_product18_intra_v1_1.event_code.labels = {
  ["A"] = "Event Code: Start Of System Hours (A)",
  ["B"] = "Event Code: Cancelation Of Offers (B)",
  ["C"] = "Event Code: Start Of Opening Auction (C)",
  ["D"] = "Event Code: Start Of Continuous Market (D)",
  ["E"] = "Event Code: Start Of Wap Period (E)",
  ["F"] = "Event Code: Continuous Market Ends (F)",
  ["G"] = "Event Code: Start Of After Closing Phase (G)",
  ["H"] = "Event Code: It Ends After Closing (H)",
  ["J"] = "Event Code: Transmission Of Final Prices Ends (J)",
  ["K"] = "Event Code: End Of System Hours (K)",
  ["M"] = "Event Code: Start Of Administrative Recess (M)",
  ["N"] = "Event Code: End Of Administrative Recess (N)",
  ["O"] = "Event Code: Start Dvmamx Markets (O)",
  ["P"] = "Event Code: End Of Dvma Markets (P)",
  ["Q"] = "Event Code: End Of Mx Markets (Q)",
  ["R"] = "Event Code: Start Of Opc Modality (R)",
  ["S"] = "Event Code: End Of Opc Modality (S)",
  ["T"] = "Event Code: Start Of Settlement Auction (T)",
  ["U"] = "Event Code: End Of Settlement Auction (U)",
  ["V"] = "Event Code: Final Register Of Settlement Prices (V)",
  ["W"] = "Event Code: Open Interest (W)",
}

bmv_bmvmarketdata_product18_intra_v1_1.event_code.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
bmv_bmvmarketdata_product18_intra_v1_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.event_code.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.event_code.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Existing Postures: For value equal to "1", True (there are postures), otherwise False (there are
-- no postures).

bmv_bmvmarketdata_product18_intra_v1_1.existing_postures = {}

-- Size: Existing Postures
bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.size = 1

-- Parse: Existing Postures
bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.parse = TvbRange.string

-- Display: Existing Postures
bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.display = function(value)
  return "Existing Postures: "..value
end

-- Dissect: Existing Postures
bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.existing_postures, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm: Managing Brokerage Firm

bmv_bmvmarketdata_product18_intra_v1_1.firm = {}

-- Size: Firm
bmv_bmvmarketdata_product18_intra_v1_1.firm.size = 5

-- Display: Firm
bmv_bmvmarketdata_product18_intra_v1_1.firm.display = function(value)
  return "Firm: "..value
end

-- Dissect: Firm
bmv_bmvmarketdata_product18_intra_v1_1.firm.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product18_intra_v1_1.firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Income: V-Variable income F-Fixed Income W-Warrants

bmv_bmvmarketdata_product18_intra_v1_1.income = {}

-- Size: Income
bmv_bmvmarketdata_product18_intra_v1_1.income.size = 1

-- Parse: Income
bmv_bmvmarketdata_product18_intra_v1_1.income.parse = TvbRange.string

-- Display: Income
bmv_bmvmarketdata_product18_intra_v1_1.income.labels = {
  ["V"] = "Income: Variable Income (V)",
  ["F"] = "Income: Fixed Income (F)",
  ["W"] = "Income: Warrants (W)",
}

bmv_bmvmarketdata_product18_intra_v1_1.income.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.income.labels[value] or "Income: Unknown("..value..")"
end

-- Dissect: Income
bmv_bmvmarketdata_product18_intra_v1_1.income.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.income.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.income.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.income.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.income, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indices: Indices value

bmv_bmvmarketdata_product18_intra_v1_1.indices = {}

-- Size: Indices
bmv_bmvmarketdata_product18_intra_v1_1.indices.size = 4

-- Parse: Indices
bmv_bmvmarketdata_product18_intra_v1_1.indices.parse = TvbRange.int

-- Display: Indices
bmv_bmvmarketdata_product18_intra_v1_1.indices.display = function(value)
  return "Indices: "..value
end

-- Translate: Indices
bmv_bmvmarketdata_product18_intra_v1_1.indices.translate = function(raw)
  return raw/10000
end

-- Dissect: Indices
bmv_bmvmarketdata_product18_intra_v1_1.indices.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.indices.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.indices.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.indices.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.indices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indices Hour: Time Indices was calculated

bmv_bmvmarketdata_product18_intra_v1_1.indices_hour = {}

-- Size: Indices Hour
bmv_bmvmarketdata_product18_intra_v1_1.indices_hour.size = 8

-- Parse: Indices Hour
bmv_bmvmarketdata_product18_intra_v1_1.indices_hour.parse = TvbRange.int64

-- Dissect: Indices Hour
bmv_bmvmarketdata_product18_intra_v1_1.indices_hour.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.indices_hour.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.indices_hour.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices_hour
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices_hour_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Indices Status: See Indices Status Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.indices_status = {}

-- Size: Indices Status
bmv_bmvmarketdata_product18_intra_v1_1.indices_status.size = 1

-- Parse: Indices Status
bmv_bmvmarketdata_product18_intra_v1_1.indices_status.parse = TvbRange.string

-- Display: Indices Status
bmv_bmvmarketdata_product18_intra_v1_1.indices_status.labels = {
  ["A"] = "Indices Status: Previous (A)",
  ["P"] = "Indices Status: Preliminary (P)",
  ["C"] = "Indices Status: Preliminary Figures (C)",
  ["D"] = "Indices Status: Final (D)",
}

bmv_bmvmarketdata_product18_intra_v1_1.indices_status.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.indices_status.labels[value] or "Indices Status: Unknown("..value..")"
end

-- Dissect: Indices Status
bmv_bmvmarketdata_product18_intra_v1_1.indices_status.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.indices_status.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.indices_status.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.indices_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.indices_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Number: Always zero

bmv_bmvmarketdata_product18_intra_v1_1.instrument_number = {}

-- Size: Instrument Number
bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size = 4

-- Parse: Instrument Number
bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.parse = TvbRange.int

-- Display: Instrument Number
bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.display = function(value)
  return "Instrument Number: "..value
end

-- Dissect: Instrument Number
bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.instrument_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Status: See the table of Instrument Status Catalog on the Connections and Appendix
-- document

bmv_bmvmarketdata_product18_intra_v1_1.instrument_status = {}

-- Size: Instrument Status
bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.size = 1

-- Parse: Instrument Status
bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.parse = TvbRange.string

-- Display: Instrument Status
bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.labels = {
  ["C"] = "Instrument Status: Cancellation Of Offers (C)",
  ["A"] = "Instrument Status: Opening Auction (A)",
  ["P"] = "Instrument Status: Pre Opening (P)",
  ["E"] = "Instrument Status: Being Allocated (E)",
  ["G"] = "Instrument Status: Auction Allocated (G)",
  ["T"] = "Instrument Status: Auction Ended (T)",
  ["N"] = "Instrument Status: Continuous Trading (N)",
  ["K"] = "Instrument Status: Breaking Auction Parameters (K)",
  ["M"] = "Instrument Status: Continuous Auction Due To Stop Operating More Than 20 Working Days (M)",
  ["U"] = "Instrument Status: Cleaving Auction (U)",
  ["O"] = "Instrument Status: Suspended Series (O)",
  ["V"] = "Instrument Status: Suspended Quotation (V)",
  ["L"] = "Instrument Status: Auction For Breach (L)",
  ["I"] = "Instrument Status: Withdrawal Of Orders On Continuous Auction (I)",
  ["B"] = "Instrument Status: Withdrawal Of Order On Intraday Auction (B)",
  ["W"] = "Instrument Status: News Pending (W)",
  ["X"] = "Instrument Status: Settlement Auction (X)",
  ["Y"] = "Instrument Status: Extraordinary Settlement Auction (Y)",
  ["R"] = "Instrument Status: Auction Total Of Ck Des (R)",
}

bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.labels[value] or "Instrument Status: Unknown("..value..")"
end

-- Dissect: Instrument Status
bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.instrument_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer: Issuers code

bmv_bmvmarketdata_product18_intra_v1_1.issuer = {}

-- Size: Issuer
bmv_bmvmarketdata_product18_intra_v1_1.issuer.size = 7

-- Display: Issuer
bmv_bmvmarketdata_product18_intra_v1_1.issuer.display = function(value)
  return "Issuer: "..value
end

-- Dissect: Issuer
bmv_bmvmarketdata_product18_intra_v1_1.issuer.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.issuer.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product18_intra_v1_1.issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last: Last time price

bmv_bmvmarketdata_product18_intra_v1_1.last = {}

-- Size: Last
bmv_bmvmarketdata_product18_intra_v1_1.last.size = 8

-- Parse: Last
bmv_bmvmarketdata_product18_intra_v1_1.last.parse = TvbRange.int64

-- Display: Last
bmv_bmvmarketdata_product18_intra_v1_1.last.display = function(value)
  return "Last: "..value
end

-- Translate: Last
bmv_bmvmarketdata_product18_intra_v1_1.last.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last
bmv_bmvmarketdata_product18_intra_v1_1.last.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.last.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.last.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.last.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.last.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.last, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Packet length, including header and all attached messages

bmv_bmvmarketdata_product18_intra_v1_1.length = {}

-- Size: Length
bmv_bmvmarketdata_product18_intra_v1_1.length.size = 2

-- Parse: Length
bmv_bmvmarketdata_product18_intra_v1_1.length.parse = TvbRange.int

-- Display: Length
bmv_bmvmarketdata_product18_intra_v1_1.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
bmv_bmvmarketdata_product18_intra_v1_1.length.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.length.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.length.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market: See the table of Markets Catalog (only used when there is an official recess) on the
-- Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.market = {}

-- Size: Market
bmv_bmvmarketdata_product18_intra_v1_1.market.size = 1

-- Parse: Market
bmv_bmvmarketdata_product18_intra_v1_1.market.parse = TvbRange.string

-- Display: Market
bmv_bmvmarketdata_product18_intra_v1_1.market.display = function(value)
  if value == "L" then
    return "Market: Local (L)"
  end
  if value == "G" then
    return "Market: Global (G)"
  end
  if value == "D" then
    return "Market: Local Debt (D)"
  end
  if value == "F" then
    return "Market: Global Debt (F)"
  end
  if value == "E" then
    return "Market: Money (E)"
  end
  if value == "M" then
    return "Market: Dollar Option Market (M)"
  end
  if value == "X" then
    return "Market: Stock Market (X)"
  end
  if value == "V" then
    return "Market: Forex And Rates Market (V)"
  end
  if value == "J" then
    return "Market: Fixed Income (J)"
  end
  if value == "B" then
    return "Market: Variable Income (B)"
  end
  if value == "T" then
    return "Market: Metals (T)"
  end
  if value == "I" then
    return "Market: Mutual Funds (I)"
  end
  if value == "W" then
    return "Market: Warrants (W)"
  end
  if value == " " then
    return "Market: All Markets (<whitespace>)"
  end

  return "Market: Unknown("..value..")"
end

-- Dissect: Market
bmv_bmvmarketdata_product18_intra_v1_1.market.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.market.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.market.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: See Market Data Groups Catalog

bmv_bmvmarketdata_product18_intra_v1_1.market_data_group = {}

-- Size: Market Data Group
bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.size = 1

-- Parse: Market Data Group
bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.parse = TvbRange.int

-- Display: Market Data Group
bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.labels = {
  [1] = "Market Data Group: Indepth Local Market (1)",
  [2] = "Market Data Group: Indepth Global Market (2)",
  [3] = "Market Data Group: Twenty Price Levels Of Local Market (3)",
  [4] = "Market Data Group: Twenty Price Levels Of Global Market (4)",
  [5] = "Market Data Group: Best Offers Of Local Market (5)",
  [6] = "Market Data Group: Best Offers Of Global Market (6)",
  [7] = "Market Data Group: Ten Price Levels Of Derivative Futures (7)",
  [8] = "Market Data Group: Ten Price Levels Of Derivative Options (8)",
  [9] = "Market Data Group: Best Offers For Derivative Futures (9)",
  [10] = "Market Data Group: Best Offers For Derivative Options (10)",
  [11] = "Market Data Group: Money Market (11)",
  [12] = "Market Data Group: Indices Components (12)",
  [13] = "Market Data Group: Level Of Indices (13)",
  [14] = "Market Data Group: Levels Of Inavs (14)",
  [15] = "Market Data Group: Indepth Local And Global Market (15)",
  [16] = "Market Data Group: Twenty Price Levels Of Local And Global Market (16)",
  [17] = "Market Data Group: Best Offers Of Local And Global Market With Money Market (17)",
  [18] = "Market Data Group: Twenty Price Levels Of Local And Global Market Indices Components Level Of Indices And Levels Of Inavs (18)",
  [19] = "Market Data Group: Ten Price Levels Of Derivative Futures And Derivative Options (19)",
  [20] = "Market Data Group: Best Offers For Derivative Futures And Derivative Options (20)",
  [21] = "Market Data Group: Added Value With Benchmark (21)",
  [22] = "Market Data Group: Added Value With Capitalization Rules (22)",
  [23] = "Market Data Group: Indices Levels With Delay (23)",
  [24] = "Market Data Group: Local And Global Market With Money Market Best Positions With Delay (24)",
  [25] = "Market Data Group: Equities Market Trades Consolidated Feed (25)",
  [26] = "Market Data Group: Best Bid Of The Equities Market Consolidated Feed (26)",
  [27] = "Market Data Group: Full Depth Consolidated Feed (27)",
  [28] = "Market Data Group: Closing Price Origin (28)",
  [29] = "Market Data Group: Analytics Price And Market Depth (29)",
  [32] = "Market Data Group: Analytics Market Quality (32)",
  [33] = "Market Data Group: Analytics Spread Performance (33)",
  [34] = "Market Data Group: Analytics Negotiation (34)",
  [35] = "Market Data Group: Indices Components Strategy (35)",
  [36] = "Market Data Group: Indices Components ESG (36)",
  [37] = "Market Data Group: MOC Local And Global Market (37)",
  [40] = "Market Data Group: Channel Zero Catalogs (40)",
}

bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.labels[value] or "Market Data Group: Unknown("..value..")"
end

-- Dissect: Market Data Group
bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum: Maximum price

bmv_bmvmarketdata_product18_intra_v1_1.maximum = {}

-- Size: Maximum
bmv_bmvmarketdata_product18_intra_v1_1.maximum.size = 8

-- Parse: Maximum
bmv_bmvmarketdata_product18_intra_v1_1.maximum.parse = TvbRange.int64

-- Display: Maximum
bmv_bmvmarketdata_product18_intra_v1_1.maximum.display = function(value)
  return "Maximum: "..value
end

-- Translate: Maximum
bmv_bmvmarketdata_product18_intra_v1_1.maximum.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Maximum
bmv_bmvmarketdata_product18_intra_v1_1.maximum.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.maximum.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.maximum.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.maximum.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.maximum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.maximum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Volume

bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume = {}

-- Size: Maximum Volume
bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.size = 8

-- Parse: Maximum Volume
bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.parse = TvbRange.int64

-- Display: Maximum Volume
bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.display = function(value)
  return "Maximum Volume: "..value
end

-- Dissect: Maximum Volume
bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.maximum_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Indicates message length contained in this message block

bmv_bmvmarketdata_product18_intra_v1_1.message_length = {}

-- Size: Message Length
bmv_bmvmarketdata_product18_intra_v1_1.message_length.size = 2

-- Parse: Message Length
bmv_bmvmarketdata_product18_intra_v1_1.message_length.parse = TvbRange.int

-- Display: Message Length
bmv_bmvmarketdata_product18_intra_v1_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
bmv_bmvmarketdata_product18_intra_v1_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.message_length.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.message_length.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying the message

bmv_bmvmarketdata_product18_intra_v1_1.message_type = {}

-- Size: Message Type
bmv_bmvmarketdata_product18_intra_v1_1.message_type.size = 1

-- Parse: Message Type
bmv_bmvmarketdata_product18_intra_v1_1.message_type.parse = TvbRange.uint

-- Display: Message Type
bmv_bmvmarketdata_product18_intra_v1_1.message_type.display = function(value)
  if value == 0x53 then
    return "Message Type: Events System Message (0x53)"
  end
  if value == 0x48 then
    return "Message Type: Trade Cancellation Message (0x48)"
  end
  if value == 0x34 then
    return "Message Type: Status Changes Message (0x34)"
  end
  if value == 0x4D then
    return "Message Type: Weighted Average Price Settlement Prices Message (0x4D)"
  end
  if value == 0x50 then
    return "Message Type: Capital Trades Message (0x50)"
  end
  if value == 0x32 then
    return "Message Type: Probable Allocation Price Message (0x32)"
  end
  if value == 0x33 then
    return "Message Type: Continuous Auctions Beginning Message (0x33)"
  end
  if value == 0x35 then
    return "Message Type: Middle Price Existing Quotes Message (0x35)"
  end
  if value == 0x5A then
    return "Message Type: Registry Operations Message (0x5A)"
  end
  if value == 0x59 then
    return "Message Type: Mutual Fund Trades Message (0x59)"
  end
  if value == 0x45 then
    return "Message Type: Tradability Message (0x45)"
  end
  if value == 0x56 then
    return "Message Type: Virtual Trades Message (0x56)"
  end
  if value == 0x31 then
    return "Message Type: Depth Message (0x31)"
  end
  if value == 0x4F then
    return "Message Type: Best Offer Message (0x4F)"
  end
  if value == 0x55 then
    return "Message Type: General Indices Message (0x55)"
  end
  if value == 0x47 then
    return "Message Type: Inav Message (0x47)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
bmv_bmvmarketdata_product18_intra_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.message_type.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum: Minimum price

bmv_bmvmarketdata_product18_intra_v1_1.minimum = {}

-- Size: Minimum
bmv_bmvmarketdata_product18_intra_v1_1.minimum.size = 8

-- Parse: Minimum
bmv_bmvmarketdata_product18_intra_v1_1.minimum.parse = TvbRange.int64

-- Display: Minimum
bmv_bmvmarketdata_product18_intra_v1_1.minimum.display = function(value)
  return "Minimum: "..value
end

-- Translate: Minimum
bmv_bmvmarketdata_product18_intra_v1_1.minimum.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Minimum
bmv_bmvmarketdata_product18_intra_v1_1.minimum.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.minimum.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.minimum.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.minimum.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.minimum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.minimum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Movement: A-Registry operation U-Operation authorization C-Placement operation B-Delete operation

bmv_bmvmarketdata_product18_intra_v1_1.movement = {}

-- Size: Movement
bmv_bmvmarketdata_product18_intra_v1_1.movement.size = 1

-- Parse: Movement
bmv_bmvmarketdata_product18_intra_v1_1.movement.parse = TvbRange.string

-- Display: Movement
bmv_bmvmarketdata_product18_intra_v1_1.movement.labels = {
  ["A"] = "Movement: Registry Operation (A)",
  ["U"] = "Movement: Operation Authorization (U)",
  ["C"] = "Movement: Placement Operation (C)",
  ["B"] = "Movement: Delete Operation (B)",
}

bmv_bmvmarketdata_product18_intra_v1_1.movement.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.movement.labels[value] or "Movement: Unknown("..value..")"
end

-- Dissect: Movement
bmv_bmvmarketdata_product18_intra_v1_1.movement.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.movement.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.movement.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.movement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.movement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number: Virtual trade number

bmv_bmvmarketdata_product18_intra_v1_1.number = {}

-- Size: Number
bmv_bmvmarketdata_product18_intra_v1_1.number.size = 4

-- Parse: Number
bmv_bmvmarketdata_product18_intra_v1_1.number.parse = TvbRange.int

-- Display: Number
bmv_bmvmarketdata_product18_intra_v1_1.number.display = function(value)
  return "Number: "..value
end

-- Dissect: Number
bmv_bmvmarketdata_product18_intra_v1_1.number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.number.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Buy Transactions

bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions = {}

-- Size: Number Of Buy Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.size = 4

-- Parse: Number Of Buy Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.parse = TvbRange.int

-- Display: Number Of Buy Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.display = function(value)
  return "Number Of Buy Transactions: "..value
end

-- Dissect: Number Of Buy Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_buy_transactions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Operations

bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations = {}

-- Size: Number Of Operations
bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.size = 4

-- Parse: Number Of Operations
bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.parse = TvbRange.int

-- Display: Number Of Operations
bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.display = function(value)
  return "Number Of Operations: "..value
end

-- Dissect: Number Of Operations
bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_operations, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Orders: Level number of orders (Document label: Number of orders-1)

bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders = {}

-- Size: Number Of Orders
bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.size = 2

-- Parse: Number Of Orders
bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.parse = TvbRange.int

-- Display: Number Of Orders
bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Sales Transactions

bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions = {}

-- Size: Number Of Sales Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.size = 4

-- Parse: Number Of Sales Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.parse = TvbRange.int

-- Display: Number Of Sales Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.display = function(value)
  return "Number Of Sales Transactions: "..value
end

-- Dissect: Number Of Sales Transactions
bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.number_of_sales_transactions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Direction: C-Buy V-Sell

bmv_bmvmarketdata_product18_intra_v1_1.offer_direction = {}

-- Size: Offer Direction
bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.size = 1

-- Parse: Offer Direction
bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.parse = TvbRange.string

-- Display: Offer Direction
bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.labels = {
  ["C"] = "Offer Direction: Buy (C)",
  ["V"] = "Offer Direction: Sell (V)",
}

bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.labels[value] or "Offer Direction: Unknown("..value..")"
end

-- Dissect: Offer Direction
bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.offer_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Type: See the Public Offerings Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.offer_type = {}

-- Size: Offer Type
bmv_bmvmarketdata_product18_intra_v1_1.offer_type.size = 1

-- Parse: Offer Type
bmv_bmvmarketdata_product18_intra_v1_1.offer_type.parse = TvbRange.string

-- Display: Offer Type
bmv_bmvmarketdata_product18_intra_v1_1.offer_type.labels = {
  ["P"] = "Offer Type: Public Offering (P)",
  ["R"] = "Offer Type: Registration Operation (R)",
  ["C"] = "Offer Type: Buy Public Offering (C)",
  ["A"] = "Offer Type: Overallocation (A)",
  ["S"] = "Offer Type: Reciprocal Subscription (S)",
}

bmv_bmvmarketdata_product18_intra_v1_1.offer_type.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.offer_type.labels[value] or "Offer Type: Unknown("..value..")"
end

-- Dissect: Offer Type
bmv_bmvmarketdata_product18_intra_v1_1.offer_type.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.offer_type.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.offer_type.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.offer_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.offer_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Price

bmv_bmvmarketdata_product18_intra_v1_1.opening_price = {}

-- Size: Opening Price
bmv_bmvmarketdata_product18_intra_v1_1.opening_price.size = 8

-- Parse: Opening Price
bmv_bmvmarketdata_product18_intra_v1_1.opening_price.parse = TvbRange.int64

-- Display: Opening Price
bmv_bmvmarketdata_product18_intra_v1_1.opening_price.display = function(value)
  return "Opening Price: "..value
end

-- Translate: Opening Price
bmv_bmvmarketdata_product18_intra_v1_1.opening_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Opening Price
bmv_bmvmarketdata_product18_intra_v1_1.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.opening_price.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.opening_price.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.opening_price.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.opening_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operation Type: See the table of Type of Operation Catalog on the Connections and Appendix
-- document

bmv_bmvmarketdata_product18_intra_v1_1.operation_type = {}

-- Size: Operation Type
bmv_bmvmarketdata_product18_intra_v1_1.operation_type.size = 1

-- Parse: Operation Type
bmv_bmvmarketdata_product18_intra_v1_1.operation_type.parse = TvbRange.string

-- Display: Operation Type
bmv_bmvmarketdata_product18_intra_v1_1.operation_type.labels = {
  ["C"] = "Operation Type: Cash (C)",
  ["O"] = "Operation Type: Public Offering (O)",
  ["R"] = "Operation Type: Registration Operation (R)",
  ["A"] = "Operation Type: Overallocation (A)",
  ["S"] = "Operation Type: Reciprocal Subscription (S)",
  ["F"] = "Operation Type: Public Buy Offering (F)",
  ["H"] = "Operation Type: Trades At Closing (H)",
  ["M"] = "Operation Type: Medium Price (M)",
  ["X"] = "Operation Type: Operation By Exception (X)",
  ["P"] = "Operation Type: Average For The Day (P)",
  ["D"] = "Operation Type: After Closing (D)",
  ["N"] = "Operation Type: Inav Trading (N)",
}

bmv_bmvmarketdata_product18_intra_v1_1.operation_type.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.operation_type.labels[value] or "Operation Type: Unknown("..value..")"
end

-- Dissect: Operation Type
bmv_bmvmarketdata_product18_intra_v1_1.operation_type.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.operation_type.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.operation_type.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.operation_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.operation_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentage: Percentage points

bmv_bmvmarketdata_product18_intra_v1_1.percentage = {}

-- Size: Percentage
bmv_bmvmarketdata_product18_intra_v1_1.percentage.size = 4

-- Parse: Percentage
bmv_bmvmarketdata_product18_intra_v1_1.percentage.parse = TvbRange.int

-- Display: Percentage
bmv_bmvmarketdata_product18_intra_v1_1.percentage.display = function(value)
  return "Percentage: "..value
end

-- Translate: Percentage
bmv_bmvmarketdata_product18_intra_v1_1.percentage.translate = function(raw)
  return raw/10000
end

-- Dissect: Percentage
bmv_bmvmarketdata_product18_intra_v1_1.percentage.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.percentage.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.percentage.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.percentage.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Operation price

bmv_bmvmarketdata_product18_intra_v1_1.price = {}

-- Size: Price
bmv_bmvmarketdata_product18_intra_v1_1.price.size = 8

-- Parse: Price
bmv_bmvmarketdata_product18_intra_v1_1.price.parse = TvbRange.int64

-- Display: Price
bmv_bmvmarketdata_product18_intra_v1_1.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
bmv_bmvmarketdata_product18_intra_v1_1.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
bmv_bmvmarketdata_product18_intra_v1_1.price.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.price.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.price.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.price.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Rate: Operation registry price

bmv_bmvmarketdata_product18_intra_v1_1.price_rate = {}

-- Size: Price Rate
bmv_bmvmarketdata_product18_intra_v1_1.price_rate.size = 8

-- Parse: Price Rate
bmv_bmvmarketdata_product18_intra_v1_1.price_rate.parse = TvbRange.int64

-- Display: Price Rate
bmv_bmvmarketdata_product18_intra_v1_1.price_rate.display = function(value)
  return "Price Rate: "..value
end

-- Translate: Price Rate
bmv_bmvmarketdata_product18_intra_v1_1.price_rate.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price Rate
bmv_bmvmarketdata_product18_intra_v1_1.price_rate.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.price_rate.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.price_rate.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.price_rate.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.price_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Setter: For value equal to 1, be taken as true; otherwise, false.

bmv_bmvmarketdata_product18_intra_v1_1.price_setter = {}

-- Size: Price Setter
bmv_bmvmarketdata_product18_intra_v1_1.price_setter.size = 1

-- Parse: Price Setter
bmv_bmvmarketdata_product18_intra_v1_1.price_setter.parse = TvbRange.string

-- Display: Price Setter
bmv_bmvmarketdata_product18_intra_v1_1.price_setter.display = function(value)
  return "Price Setter: "..value
end

-- Dissect: Price Setter
bmv_bmvmarketdata_product18_intra_v1_1.price_setter.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.price_setter.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.price_setter.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.price_setter.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_setter, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Probable Allocation Price

bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price = {}

-- Size: Probable Allocation Price
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.size = 8

-- Parse: Probable Allocation Price
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.parse = TvbRange.int64

-- Display: Probable Allocation Price
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.display = function(value)
  return "Probable Allocation Price: "..value
end

-- Translate: Probable Allocation Price
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Probable Allocation Price
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.probable_allocation_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Purchase Or Sale Levels: Number of buy or sale levels to be sent

bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels = {}

-- Size: Purchase Or Sale Levels
bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.size = 1

-- Parse: Purchase Or Sale Levels
bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.parse = TvbRange.int

-- Display: Purchase Or Sale Levels
bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.display = function(value)
  return "Purchase Or Sale Levels: "..value
end

-- Dissect: Purchase Or Sale Levels
bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.purchase_or_sale_levels, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Registered Volume

bmv_bmvmarketdata_product18_intra_v1_1.registered_volume = {}

-- Size: Registered Volume
bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.size = 8

-- Parse: Registered Volume
bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.parse = TvbRange.int64

-- Display: Registered Volume
bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.display = function(value)
  return "Registered Volume: "..value
end

-- Dissect: Registered Volume
bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.registered_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sales Volume

bmv_bmvmarketdata_product18_intra_v1_1.sales_volume = {}

-- Size: Sales Volume
bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.size = 8

-- Parse: Sales Volume
bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.parse = TvbRange.int64

-- Display: Sales Volume
bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.display = function(value)
  return "Sales Volume: "..value
end

-- Dissect: Sales Volume
bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sales_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sector: See Industry Classification on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.sector = {}

-- Size: Sector
bmv_bmvmarketdata_product18_intra_v1_1.sector.size = 1

-- Parse: Sector
bmv_bmvmarketdata_product18_intra_v1_1.sector.parse = TvbRange.int

-- Display: Sector
bmv_bmvmarketdata_product18_intra_v1_1.sector.display = function(value)
  return "Sector: "..value
end

-- Dissect: Sector
bmv_bmvmarketdata_product18_intra_v1_1.sector.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.sector.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.sector.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.sector.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sector, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell: Seller’s brokerage house short key

bmv_bmvmarketdata_product18_intra_v1_1.sell = {}

-- Size: Sell
bmv_bmvmarketdata_product18_intra_v1_1.sell.size = 5

-- Display: Sell
bmv_bmvmarketdata_product18_intra_v1_1.sell.display = function(value)
  return "Sell: "..value
end

-- Dissect: Sell
bmv_bmvmarketdata_product18_intra_v1_1.sell.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.sell.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product18_intra_v1_1.sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Recess’s official sending time. Only used when official recess has occurred.

bmv_bmvmarketdata_product18_intra_v1_1.sending_time = {}

-- Size: Sending Time
bmv_bmvmarketdata_product18_intra_v1_1.sending_time.size = 8

-- Parse: Sending Time
bmv_bmvmarketdata_product18_intra_v1_1.sending_time.parse = TvbRange.int64

-- Dissect: Sending Time
bmv_bmvmarketdata_product18_intra_v1_1.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.sending_time.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sending_time
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sending_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message attached to header

bmv_bmvmarketdata_product18_intra_v1_1.sequence_number = {}

-- Size: Sequence Number
bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.size = 4

-- Parse: Sequence Number
bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.parse = TvbRange.int

-- Display: Sequence Number
bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Series: Series code

bmv_bmvmarketdata_product18_intra_v1_1.series = {}

-- Size: Series
bmv_bmvmarketdata_product18_intra_v1_1.series.size = 6

-- Display: Series
bmv_bmvmarketdata_product18_intra_v1_1.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
bmv_bmvmarketdata_product18_intra_v1_1.series.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product18_intra_v1_1.series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.series, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Current session identifier

bmv_bmvmarketdata_product18_intra_v1_1.session = {}

-- Size: Session
bmv_bmvmarketdata_product18_intra_v1_1.session.size = 1

-- Parse: Session
bmv_bmvmarketdata_product18_intra_v1_1.session.parse = TvbRange.int

-- Display: Session
bmv_bmvmarketdata_product18_intra_v1_1.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
bmv_bmvmarketdata_product18_intra_v1_1.session.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.session.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.session.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement: See the table of Settlement Type Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.settlement = {}

-- Size: Settlement
bmv_bmvmarketdata_product18_intra_v1_1.settlement.size = 1

-- Parse: Settlement
bmv_bmvmarketdata_product18_intra_v1_1.settlement.parse = TvbRange.string

-- Display: Settlement
bmv_bmvmarketdata_product18_intra_v1_1.settlement.labels = {
  ["M"] = "Settlement: Same Day (M)",
  ["2"] = "Settlement: Twenty Four Hours (2)",
  ["4"] = "Settlement: Forty Eight Hours (4)",
  ["7"] = "Settlement: Seventy Two Hours (7)",
  ["9"] = "Settlement: Ninety Six Hours (9)",
  ["1"] = "Settlement: One Hundred Twenty Hours (1)",
}

bmv_bmvmarketdata_product18_intra_v1_1.settlement.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.settlement.labels[value] or "Settlement: Unknown("..value..")"
end

-- Dissect: Settlement
bmv_bmvmarketdata_product18_intra_v1_1.settlement.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.settlement.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.settlement.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.settlement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.settlement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Date

bmv_bmvmarketdata_product18_intra_v1_1.settlement_date = {}

-- Size: Settlement Date
bmv_bmvmarketdata_product18_intra_v1_1.settlement_date.size = 8

-- Parse: Settlement Date
bmv_bmvmarketdata_product18_intra_v1_1.settlement_date.parse = TvbRange.int64

-- Dissect: Settlement Date
bmv_bmvmarketdata_product18_intra_v1_1.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.settlement_date.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.settlement_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.settlement_date
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.settlement_date_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Side: O - Buy, 1 - Sell

bmv_bmvmarketdata_product18_intra_v1_1.side = {}

-- Size: Side
bmv_bmvmarketdata_product18_intra_v1_1.side.size = 1

-- Parse: Side
bmv_bmvmarketdata_product18_intra_v1_1.side.parse = TvbRange.int

-- Display: Side
bmv_bmvmarketdata_product18_intra_v1_1.side.labels = {
  [0] = "Side: Buy (0)",
  [1] = "Side: Sell (1)",
}

bmv_bmvmarketdata_product18_intra_v1_1.side.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
bmv_bmvmarketdata_product18_intra_v1_1.side.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.side.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.side.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Theoretical Current Price: Tracs' last theoretical price

bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price = {}

-- Size: Theoretical Current Price
bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.size = 8

-- Parse: Theoretical Current Price
bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.parse = TvbRange.int64

-- Display: Theoretical Current Price
bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.display = function(value)
  return "Theoretical Current Price: "..value
end

-- Translate: Theoretical Current Price
bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Theoretical Current Price
bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.theoretical_current_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Messages: Number of messages after the header

bmv_bmvmarketdata_product18_intra_v1_1.total_messages = {}

-- Size: Total Messages
bmv_bmvmarketdata_product18_intra_v1_1.total_messages.size = 1

-- Parse: Total Messages
bmv_bmvmarketdata_product18_intra_v1_1.total_messages.parse = TvbRange.int

-- Display: Total Messages
bmv_bmvmarketdata_product18_intra_v1_1.total_messages.display = function(value)
  return "Total Messages: "..value
end

-- Dissect: Total Messages
bmv_bmvmarketdata_product18_intra_v1_1.total_messages.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.total_messages.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.total_messages.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.total_messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.total_messages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trac Number: Unique code during TRACs life

bmv_bmvmarketdata_product18_intra_v1_1.trac_number = {}

-- Size: Trac Number
bmv_bmvmarketdata_product18_intra_v1_1.trac_number.size = 4

-- Parse: Trac Number
bmv_bmvmarketdata_product18_intra_v1_1.trac_number.parse = TvbRange.int

-- Display: Trac Number
bmv_bmvmarketdata_product18_intra_v1_1.trac_number.display = function(value)
  return "Trac Number: "..value
end

-- Dissect: Trac Number
bmv_bmvmarketdata_product18_intra_v1_1.trac_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.trac_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.trac_number.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.trac_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trac_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Date operation was carried out

bmv_bmvmarketdata_product18_intra_v1_1.trade_date = {}

-- Size: Trade Date
bmv_bmvmarketdata_product18_intra_v1_1.trade_date.size = 8

-- Parse: Trade Date
bmv_bmvmarketdata_product18_intra_v1_1.trade_date.parse = TvbRange.int64

-- Dissect: Trade Date
bmv_bmvmarketdata_product18_intra_v1_1.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.trade_date.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.trade_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_date
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_date_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Number: Stamp number by instrument

bmv_bmvmarketdata_product18_intra_v1_1.trade_number = {}

-- Size: Trade Number
bmv_bmvmarketdata_product18_intra_v1_1.trade_number.size = 4

-- Parse: Trade Number
bmv_bmvmarketdata_product18_intra_v1_1.trade_number.parse = TvbRange.int

-- Display: Trade Number
bmv_bmvmarketdata_product18_intra_v1_1.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
bmv_bmvmarketdata_product18_intra_v1_1.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.trade_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.trade_number.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Time: Time the operation was carried out

bmv_bmvmarketdata_product18_intra_v1_1.trade_time = {}

-- Size: Trade Time
bmv_bmvmarketdata_product18_intra_v1_1.trade_time.size = 8

-- Parse: Trade Time
bmv_bmvmarketdata_product18_intra_v1_1.trade_time.parse = TvbRange.int64

-- Dissect: Trade Time
bmv_bmvmarketdata_product18_intra_v1_1.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.trade_time.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_time
  if bmv_bmvmarketdata_product18_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trend: See Trend Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product18_intra_v1_1.trend = {}

-- Size: Trend
bmv_bmvmarketdata_product18_intra_v1_1.trend.size = 1

-- Parse: Trend
bmv_bmvmarketdata_product18_intra_v1_1.trend.parse = TvbRange.string

-- Display: Trend
bmv_bmvmarketdata_product18_intra_v1_1.trend.display = function(value)
  if value == "A" then
    return "Trend: Increase (A)"
  end
  if value == "B" then
    return "Trend: Decrease (B)"
  end
  if value == "S" then
    return "Trend: Without Change (S)"
  end
  if value == " " then
    return "Trend: Without Operation (<whitespace>)"
  end

  return "Trend: Unknown("..value..")"
end

-- Dissect: Trend
bmv_bmvmarketdata_product18_intra_v1_1.trend.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.trend.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.trend.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.trend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Type

bmv_bmvmarketdata_product18_intra_v1_1.value_type = {}

-- Size: Value Type
bmv_bmvmarketdata_product18_intra_v1_1.value_type.size = 4

-- Display: Value Type
bmv_bmvmarketdata_product18_intra_v1_1.value_type.display = function(value)
  return "Value Type: "..value
end

-- Dissect: Value Type
bmv_bmvmarketdata_product18_intra_v1_1.value_type.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.value_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product18_intra_v1_1.value_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.value_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Variation: Variation points

bmv_bmvmarketdata_product18_intra_v1_1.variation = {}

-- Size: Variation
bmv_bmvmarketdata_product18_intra_v1_1.variation.size = 4

-- Parse: Variation
bmv_bmvmarketdata_product18_intra_v1_1.variation.parse = TvbRange.int

-- Display: Variation
bmv_bmvmarketdata_product18_intra_v1_1.variation.display = function(value)
  return "Variation: "..value
end

-- Translate: Variation
bmv_bmvmarketdata_product18_intra_v1_1.variation.translate = function(raw)
  return raw/10000
end

-- Dissect: Variation
bmv_bmvmarketdata_product18_intra_v1_1.variation.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.variation.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.variation.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.variation.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.variation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.variation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Virtual Trades Status: A-Addition B-Deletion (Document label: Status)

bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status = {}

-- Size: Virtual Trades Status
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.size = 1

-- Parse: Virtual Trades Status
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.parse = TvbRange.string

-- Display: Virtual Trades Status
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.labels = {
  ["A"] = "Virtual Trades Status: Addition (A)",
  ["B"] = "Virtual Trades Status: Deletion (B)",
}

bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.display = function(value)
  return bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.labels[value] or "Virtual Trades Status: Unknown("..value..")"
end

-- Dissect: Virtual Trades Status
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.virtual_trades_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volatility: Volatility instrument.

bmv_bmvmarketdata_product18_intra_v1_1.volatility = {}

-- Size: Volatility
bmv_bmvmarketdata_product18_intra_v1_1.volatility.size = 8

-- Parse: Volatility
bmv_bmvmarketdata_product18_intra_v1_1.volatility.parse = TvbRange.int64

-- Display: Volatility
bmv_bmvmarketdata_product18_intra_v1_1.volatility.display = function(value)
  return "Volatility: "..value
end

-- Translate: Volatility
bmv_bmvmarketdata_product18_intra_v1_1.volatility.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Volatility
bmv_bmvmarketdata_product18_intra_v1_1.volatility.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.volatility.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.volatility.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.volatility.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.volatility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Traded stocks

bmv_bmvmarketdata_product18_intra_v1_1.volume = {}

-- Size: Volume
bmv_bmvmarketdata_product18_intra_v1_1.volume.size = 4

-- Parse: Volume
bmv_bmvmarketdata_product18_intra_v1_1.volume.parse = TvbRange.int

-- Display: Volume
bmv_bmvmarketdata_product18_intra_v1_1.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
bmv_bmvmarketdata_product18_intra_v1_1.volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.volume.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Long: Traded volume

bmv_bmvmarketdata_product18_intra_v1_1.volume_long = {}

-- Size: Volume Long
bmv_bmvmarketdata_product18_intra_v1_1.volume_long.size = 8

-- Parse: Volume Long
bmv_bmvmarketdata_product18_intra_v1_1.volume_long.parse = TvbRange.int64

-- Display: Volume Long
bmv_bmvmarketdata_product18_intra_v1_1.volume_long.display = function(value)
  return "Volume Long: "..value
end

-- Dissect: Volume Long
bmv_bmvmarketdata_product18_intra_v1_1.volume_long.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.volume_long.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.volume_long.parse(range)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.volume_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Weighted Average Price: Average price instrument.

bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price = {}

-- Size: Weighted Average Price
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.size = 8

-- Parse: Weighted Average Price
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.parse = TvbRange.int64

-- Display: Weighted Average Price
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.display = function(value)
  return "Weighted Average Price: "..value
end

-- Translate: Weighted Average Price
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Weighted Average Price
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.parse(range)
  local value = bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.translate(raw)
  local display = bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.weighted_average_price, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Bmv BmvMarketData Product18 Intra 1.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Inav Message: TRACS dissemination during continuous market trading hours.

bmv_bmvmarketdata_product18_intra_v1_1.inav_message = {}

-- Size: Inav Message
bmv_bmvmarketdata_product18_intra_v1_1.inav_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.trac_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.size

-- Display: Inav Message
bmv_bmvmarketdata_product18_intra_v1_1.inav_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inav Message
bmv_bmvmarketdata_product18_intra_v1_1.inav_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trac Number: Int32
  index, trac_number = bmv_bmvmarketdata_product18_intra_v1_1.trac_number.dissect(buffer, index, packet, parent)

  -- Theoretical Current Price: Price (8)
  index, theoretical_current_price = bmv_bmvmarketdata_product18_intra_v1_1.theoretical_current_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inav Message
bmv_bmvmarketdata_product18_intra_v1_1.inav_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.inav_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.inav_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.inav_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.inav_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- General Indices Message: Information about the MSE Indices.

bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message = {}

-- Size: General Indices Message
bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.component.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.sector.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.indices_hour.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volume_long.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.indices.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.variation.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.percentage.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.trend.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.indices_status.size

-- Display: General Indices Message
bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: General Indices Message
bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Component: ALPHA
  index, component = bmv_bmvmarketdata_product18_intra_v1_1.component.dissect(buffer, index, packet, parent)

  -- Sector: Int8
  index, sector = bmv_bmvmarketdata_product18_intra_v1_1.sector.dissect(buffer, index, packet, parent)

  -- Indices Hour: Timestamp(2)
  index, indices_hour = bmv_bmvmarketdata_product18_intra_v1_1.indices_hour.dissect(buffer, index, packet, parent)

  -- Volume Long: Int64
  index, volume_long = bmv_bmvmarketdata_product18_intra_v1_1.volume_long.dissect(buffer, index, packet, parent)

  -- Indices: Price (4)
  index, indices = bmv_bmvmarketdata_product18_intra_v1_1.indices.dissect(buffer, index, packet, parent)

  -- Variation: Price (4)
  index, variation = bmv_bmvmarketdata_product18_intra_v1_1.variation.dissect(buffer, index, packet, parent)

  -- Percentage: Price (4)
  index, percentage = bmv_bmvmarketdata_product18_intra_v1_1.percentage.dissect(buffer, index, packet, parent)

  -- Trend: ALPHA
  index, trend = bmv_bmvmarketdata_product18_intra_v1_1.trend.dissect(buffer, index, packet, parent)

  -- Indices Status: ALPHA
  index, indices_status = bmv_bmvmarketdata_product18_intra_v1_1.indices_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: General Indices Message
bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.general_indices_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Offer Message: Message sent by instrument when best offer changes in the electronic book.

bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message = {}

-- Size: Best Offer Message
bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volume.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.price_rate.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.operation_type.size

-- Display: Best Offer Message
bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Offer Message
bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Volume: Int32
  index, volume = bmv_bmvmarketdata_product18_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Price Rate: Price (8)
  index, price_rate = bmv_bmvmarketdata_product18_intra_v1_1.price_rate.dissect(buffer, index, packet, parent)

  -- Offer Direction: ALPHA
  index, offer_direction = bmv_bmvmarketdata_product18_intra_v1_1.offer_direction.dissect(buffer, index, packet, parent)

  -- Operation Type: ALPHA
  index, operation_type = bmv_bmvmarketdata_product18_intra_v1_1.operation_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Offer Message
bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.best_offer_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Level: One price level of the Depth message

bmv_bmvmarketdata_product18_intra_v1_1.price_level = {}

-- Size: Price Level
bmv_bmvmarketdata_product18_intra_v1_1.price_level.size =
  bmv_bmvmarketdata_product18_intra_v1_1.price.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volume.size

-- Display: Price Level
bmv_bmvmarketdata_product18_intra_v1_1.price_level.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Level
bmv_bmvmarketdata_product18_intra_v1_1.price_level.fields = function(buffer, offset, packet, parent, price_level_index)
  local index = offset

  -- Implicit Price Level Index
  if price_level_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_level_index, price_level_index)
    tree.set_generated(iteration)
  end

  -- Price: Price (8)
  index, price = bmv_bmvmarketdata_product18_intra_v1_1.price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Int16
  index, number_of_orders = bmv_bmvmarketdata_product18_intra_v1_1.number_of_orders.dissect(buffer, index, packet, parent)

  -- Volume: Int32
  index, volume = bmv_bmvmarketdata_product18_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Level
bmv_bmvmarketdata_product18_intra_v1_1.price_level.dissect = function(buffer, offset, packet, parent, price_level_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.price_level, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.price_level.fields(buffer, offset, packet, parent, price_level_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.price_level.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.price_level.fields(buffer, offset, packet, parent, price_level_index)
  end
end

-- ***********************************************************************
-- Depth Message: Market depth: up to 20 best buy or sale price levels (10 on the derivatives groups
-- 7, 8 and 19), as many as Purchase or sale levels.

bmv_bmvmarketdata_product18_intra_v1_1.depth_message = {}

-- Calculate size of: Depth Message
bmv_bmvmarketdata_product18_intra_v1_1.depth_message.size = function(buffer, offset)
  local index = 0

  index = index + bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size

  index = index + bmv_bmvmarketdata_product18_intra_v1_1.side.size

  index = index + bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.size

  -- Calculate field size from count
  local price_level_count = buffer(offset + index - 1, 1):int()
  index = index + price_level_count * 14

  return index
end

-- Display: Depth Message
bmv_bmvmarketdata_product18_intra_v1_1.depth_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Depth Message
bmv_bmvmarketdata_product18_intra_v1_1.depth_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Side: Int8
  index, side = bmv_bmvmarketdata_product18_intra_v1_1.side.dissect(buffer, index, packet, parent)

  -- Purchase Or Sale Levels: Int8
  index, purchase_or_sale_levels = bmv_bmvmarketdata_product18_intra_v1_1.purchase_or_sale_levels.dissect(buffer, index, packet, parent)

  -- Repeating: Price Level
  for price_level_index = 1, purchase_or_sale_levels do
    index, price_level = bmv_bmvmarketdata_product18_intra_v1_1.price_level.dissect(buffer, index, packet, parent, price_level_index)
  end

  return index
end

-- Dissect: Depth Message
bmv_bmvmarketdata_product18_intra_v1_1.depth_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.depth_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.depth_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.depth_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.depth_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Virtual Trades Message: When an operation has been pre-assigned to the at closing and average day
-- Price electronic books, a virtual trade message is sent, where also notifying of this operation.

bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message = {}

-- Size: Virtual Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.operation_type.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volume.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.concertation.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.buy.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.sell.size

-- Display: Virtual Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Virtual Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Virtual Trades Status: ALPHA
  index, virtual_trades_status = bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_status.dissect(buffer, index, packet, parent)

  -- Operation Type: ALPHA
  index, operation_type = bmv_bmvmarketdata_product18_intra_v1_1.operation_type.dissect(buffer, index, packet, parent)

  -- Number: Int32
  index, number = bmv_bmvmarketdata_product18_intra_v1_1.number.dissect(buffer, index, packet, parent)

  -- Volume: Int32
  index, volume = bmv_bmvmarketdata_product18_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Concertation: ALPHA
  index, concertation = bmv_bmvmarketdata_product18_intra_v1_1.concertation.dissect(buffer, index, packet, parent)

  -- Buy: ALPHA
  index, buy = bmv_bmvmarketdata_product18_intra_v1_1.buy.dissect(buffer, index, packet, parent)

  -- Sell: ALPHA
  index, sell = bmv_bmvmarketdata_product18_intra_v1_1.sell.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Virtual Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.virtual_trades_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tradability Message: Message sent every half hour during trading session, informing general
-- tradability by instrument.

bmv_bmvmarketdata_product18_intra_v1_1.tradability_message = {}

-- Size: Tradability Message
bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volume_long.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.amount.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.opening_price.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.maximum.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.minimum.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.average.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.last.size

-- Display: Tradability Message
bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tradability Message
bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Number Of Operations: Int32
  index, number_of_operations = bmv_bmvmarketdata_product18_intra_v1_1.number_of_operations.dissect(buffer, index, packet, parent)

  -- Volume Long: Int64
  index, volume_long = bmv_bmvmarketdata_product18_intra_v1_1.volume_long.dissect(buffer, index, packet, parent)

  -- Amount: Precio(8)
  index, amount = bmv_bmvmarketdata_product18_intra_v1_1.amount.dissect(buffer, index, packet, parent)

  -- Opening Price: Price (8)
  index, opening_price = bmv_bmvmarketdata_product18_intra_v1_1.opening_price.dissect(buffer, index, packet, parent)

  -- Maximum: Price (8)
  index, maximum = bmv_bmvmarketdata_product18_intra_v1_1.maximum.dissect(buffer, index, packet, parent)

  -- Minimum: Price (8)
  index, minimum = bmv_bmvmarketdata_product18_intra_v1_1.minimum.dissect(buffer, index, packet, parent)

  -- Average: Price (8)
  index, average = bmv_bmvmarketdata_product18_intra_v1_1.average.dissect(buffer, index, packet, parent)

  -- Last: Price (8)
  index, last = bmv_bmvmarketdata_product18_intra_v1_1.last.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tradability Message
bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.tradability_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mutual Fund Trades Message: Contains any mutual funds operation realized.

bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message = {}

-- Size: Mutual Fund Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.trade_date.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.price.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.book_value.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.size

-- Display: Mutual Fund Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mutual Fund Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Trade Date: Timestamp(1)
  index, trade_date = bmv_bmvmarketdata_product18_intra_v1_1.trade_date.dissect(buffer, index, packet, parent)

  -- Price: Price (8)
  index, price = bmv_bmvmarketdata_product18_intra_v1_1.price.dissect(buffer, index, packet, parent)

  -- Book Value: Price (8)
  index, book_value = bmv_bmvmarketdata_product18_intra_v1_1.book_value.dissect(buffer, index, packet, parent)

  -- Number Of Sales Transactions: Int32
  index, number_of_sales_transactions = bmv_bmvmarketdata_product18_intra_v1_1.number_of_sales_transactions.dissect(buffer, index, packet, parent)

  -- Sales Volume: Int64
  index, sales_volume = bmv_bmvmarketdata_product18_intra_v1_1.sales_volume.dissect(buffer, index, packet, parent)

  -- Number Of Buy Transactions: Int32
  index, number_of_buy_transactions = bmv_bmvmarketdata_product18_intra_v1_1.number_of_buy_transactions.dissect(buffer, index, packet, parent)

  -- Buy Volume: Int64
  index, buy_volume = bmv_bmvmarketdata_product18_intra_v1_1.buy_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mutual Fund Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.mutual_fund_trades_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Registry Operations Message: Sent whenever there is a debt or capital instrument placement.

bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message = {}

-- Size: Registry Operations Message
bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.offer_type.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.income.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.value_type.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.issuer.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.series.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.price_rate.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.settlement_date.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.firm.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.movement.size

-- Display: Registry Operations Message
bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Registry Operations Message
bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Offer Type: ALPHA
  index, offer_type = bmv_bmvmarketdata_product18_intra_v1_1.offer_type.dissect(buffer, index, packet, parent)

  -- Income: ALPHA
  index, income = bmv_bmvmarketdata_product18_intra_v1_1.income.dissect(buffer, index, packet, parent)

  -- Value Type: ALPHA
  index, value_type = bmv_bmvmarketdata_product18_intra_v1_1.value_type.dissect(buffer, index, packet, parent)

  -- Issuer: ALPHA
  index, issuer = bmv_bmvmarketdata_product18_intra_v1_1.issuer.dissect(buffer, index, packet, parent)

  -- Series: ALPHA
  index, series = bmv_bmvmarketdata_product18_intra_v1_1.series.dissect(buffer, index, packet, parent)

  -- Maximum Volume: Int64
  index, maximum_volume = bmv_bmvmarketdata_product18_intra_v1_1.maximum_volume.dissect(buffer, index, packet, parent)

  -- Registered Volume: Int64
  index, registered_volume = bmv_bmvmarketdata_product18_intra_v1_1.registered_volume.dissect(buffer, index, packet, parent)

  -- Price Rate: Price (8)
  index, price_rate = bmv_bmvmarketdata_product18_intra_v1_1.price_rate.dissect(buffer, index, packet, parent)

  -- Settlement Date: Timestamp(1)
  index, settlement_date = bmv_bmvmarketdata_product18_intra_v1_1.settlement_date.dissect(buffer, index, packet, parent)

  -- Firm: ALPHA
  index, firm = bmv_bmvmarketdata_product18_intra_v1_1.firm.dissect(buffer, index, packet, parent)

  -- Movement: ALPHA
  index, movement = bmv_bmvmarketdata_product18_intra_v1_1.movement.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Registry Operations Message
bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.registry_operations_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Middle Price Existing Quotes Message: Generated when an instrument enters a posture in the hidden
-- electronic Middle Price book.

bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message = {}

-- Size: Middle Price Existing Quotes Message
bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.size

-- Display: Middle Price Existing Quotes Message
bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Middle Price Existing Quotes Message
bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Existing Postures: ALPHA
  index, existing_postures = bmv_bmvmarketdata_product18_intra_v1_1.existing_postures.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Middle Price Existing Quotes Message
bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.middle_price_existing_quotes_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Continuous Auctions Beginning Message: Sent at the moment one of the Continuous, Volatility or
-- SIC auctions is generated.

bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message = {}

-- Size: Continuous Auctions Beginning Message
bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time.size

-- Display: Continuous Auctions Beginning Message
bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Continuous Auctions Beginning Message
bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Beginning Time Of Auction: Timestamp(2)
  index, beginning_time_of_auction = bmv_bmvmarketdata_product18_intra_v1_1.beginning_time_of_auction.dissect(buffer, index, packet, parent)

  -- End Auction Time: Timestamp(2)
  index, end_auction_time = bmv_bmvmarketdata_product18_intra_v1_1.end_auction_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Continuous Auctions Beginning Message
bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.continuous_auctions_beginning_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Probable Allocation Price Message: Sent during any auction type (Opening, Continuous, Volatility
-- and Intraday) and only on instruments where there is already a virtual match or pre-allocation.

bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message = {}

-- Size: Probable Allocation Price Message
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volume.size

-- Display: Probable Allocation Price Message
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Probable Allocation Price Message
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Probable Allocation Price: Precio (8)
  index, probable_allocation_price = bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price.dissect(buffer, index, packet, parent)

  -- Volume: Int32
  index, volume = bmv_bmvmarketdata_product18_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Probable Allocation Price Message
bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.probable_allocation_price_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Capital Trades Message: Contains information on any BMV accepted transaction.

bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message = {}

-- Size: Capital Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.trade_time.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volume.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.price.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.trade_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.price_setter.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.operation_type.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.amount.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.buy.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.sell.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.settlement.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.size

-- Display: Capital Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Capital Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Trade Time: Timestamp(2)
  index, trade_time = bmv_bmvmarketdata_product18_intra_v1_1.trade_time.dissect(buffer, index, packet, parent)

  -- Volume: Int32
  index, volume = bmv_bmvmarketdata_product18_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Price: Price (8)
  index, price = bmv_bmvmarketdata_product18_intra_v1_1.price.dissect(buffer, index, packet, parent)

  -- Concertation Type: ALPHA
  index, concertation_type = bmv_bmvmarketdata_product18_intra_v1_1.concertation_type.dissect(buffer, index, packet, parent)

  -- Trade Number: Int32
  index, trade_number = bmv_bmvmarketdata_product18_intra_v1_1.trade_number.dissect(buffer, index, packet, parent)

  -- Price Setter: ALPHA
  index, price_setter = bmv_bmvmarketdata_product18_intra_v1_1.price_setter.dissect(buffer, index, packet, parent)

  -- Operation Type: ALPHA
  index, operation_type = bmv_bmvmarketdata_product18_intra_v1_1.operation_type.dissect(buffer, index, packet, parent)

  -- Amount: Precio(8)
  index, amount = bmv_bmvmarketdata_product18_intra_v1_1.amount.dissect(buffer, index, packet, parent)

  -- Buy: ALPHA
  index, buy = bmv_bmvmarketdata_product18_intra_v1_1.buy.dissect(buffer, index, packet, parent)

  -- Sell: ALPHA
  index, sell = bmv_bmvmarketdata_product18_intra_v1_1.sell.dissect(buffer, index, packet, parent)

  -- Settlement: ALPHA
  index, settlement = bmv_bmvmarketdata_product18_intra_v1_1.settlement.dissect(buffer, index, packet, parent)

  -- Auction Indicator: ALPHA
  index, auction_indicator = bmv_bmvmarketdata_product18_intra_v1_1.auction_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Capital Trades Message
bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.capital_trades_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Weighted Average Price Settlement Prices Message: For equities market, this message will be sent
-- for each operation containing weighted average price per instrument generated within WAP
-- calculation period (last 20 minutes of trading).

bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message = {}

-- Size: Weighted Average Price Settlement Prices Message
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.volatility.size

-- Display: Weighted Average Price Settlement Prices Message
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Weighted Average Price Settlement Prices Message
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Weighted Average Price: Price (8)
  index, weighted_average_price = bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price.dissect(buffer, index, packet, parent)

  -- Volatility: Price (8)
  index, volatility = bmv_bmvmarketdata_product18_intra_v1_1.volatility.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Weighted Average Price Settlement Prices Message
bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.weighted_average_price_settlement_prices_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Status Changes Message: All instruments are in a certain status before and during trading
-- session.

bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message = {}

-- Size: Status Changes Message
bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.size

-- Display: Status Changes Message
bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Status Changes Message
bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Instrument Status: ALPHA
  index, instrument_status = bmv_bmvmarketdata_product18_intra_v1_1.instrument_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Status Changes Message
bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.status_changes_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancellation Message: This message is sent when a transaction is cancelled from the BMV
-- system.

bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message = {}

-- Size: Trade Cancellation Message
bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.trade_number.size

-- Display: Trade Cancellation Message
bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancellation Message
bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Trade Number: Int32
  index, trade_number = bmv_bmvmarketdata_product18_intra_v1_1.trade_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancellation Message
bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.trade_cancellation_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Events System Message: The system of events message is used to inform that an event has occurred,
-- which needs to be of public domain.

bmv_bmvmarketdata_product18_intra_v1_1.events_system_message = {}

-- Size: Events System Message
bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.size =
  bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.event_code.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.market.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.sending_time.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.ending_time.size

-- Display: Events System Message
bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Events System Message
bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product18_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Event Code: ALPHA
  index, event_code = bmv_bmvmarketdata_product18_intra_v1_1.event_code.dissect(buffer, index, packet, parent)

  -- Market: ALPHA
  index, market = bmv_bmvmarketdata_product18_intra_v1_1.market.dissect(buffer, index, packet, parent)

  -- Sending Time: Timestamp(2)
  index, sending_time = bmv_bmvmarketdata_product18_intra_v1_1.sending_time.dissect(buffer, index, packet, parent)

  -- Ending Time: Timestamp(2)
  index, ending_time = bmv_bmvmarketdata_product18_intra_v1_1.ending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Events System Message
bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.events_system_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

bmv_bmvmarketdata_product18_intra_v1_1.payload = {}

-- Dissect: Payload
bmv_bmvmarketdata_product18_intra_v1_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Events System Message
  if message_type == 0x53 then
    return bmv_bmvmarketdata_product18_intra_v1_1.events_system_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Cancellation Message
  if message_type == 0x48 then
    return bmv_bmvmarketdata_product18_intra_v1_1.trade_cancellation_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Status Changes Message
  if message_type == 0x34 then
    return bmv_bmvmarketdata_product18_intra_v1_1.status_changes_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Weighted Average Price Settlement Prices Message
  if message_type == 0x4D then
    return bmv_bmvmarketdata_product18_intra_v1_1.weighted_average_price_settlement_prices_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Capital Trades Message
  if message_type == 0x50 then
    return bmv_bmvmarketdata_product18_intra_v1_1.capital_trades_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Probable Allocation Price Message
  if message_type == 0x32 then
    return bmv_bmvmarketdata_product18_intra_v1_1.probable_allocation_price_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Continuous Auctions Beginning Message
  if message_type == 0x33 then
    return bmv_bmvmarketdata_product18_intra_v1_1.continuous_auctions_beginning_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Middle Price Existing Quotes Message
  if message_type == 0x35 then
    return bmv_bmvmarketdata_product18_intra_v1_1.middle_price_existing_quotes_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Registry Operations Message
  if message_type == 0x5A then
    return bmv_bmvmarketdata_product18_intra_v1_1.registry_operations_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mutual Fund Trades Message
  if message_type == 0x59 then
    return bmv_bmvmarketdata_product18_intra_v1_1.mutual_fund_trades_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Tradability Message
  if message_type == 0x45 then
    return bmv_bmvmarketdata_product18_intra_v1_1.tradability_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Virtual Trades Message
  if message_type == 0x56 then
    return bmv_bmvmarketdata_product18_intra_v1_1.virtual_trades_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Depth Message
  if message_type == 0x31 then
    return bmv_bmvmarketdata_product18_intra_v1_1.depth_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Best Offer Message
  if message_type == 0x4F then
    return bmv_bmvmarketdata_product18_intra_v1_1.best_offer_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect General Indices Message
  if message_type == 0x55 then
    return bmv_bmvmarketdata_product18_intra_v1_1.general_indices_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Inav Message
  if message_type == 0x47 then
    return bmv_bmvmarketdata_product18_intra_v1_1.inav_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Message length and message type

bmv_bmvmarketdata_product18_intra_v1_1.message_header = {}

-- Size: Message Header
bmv_bmvmarketdata_product18_intra_v1_1.message_header.size =
  bmv_bmvmarketdata_product18_intra_v1_1.message_length.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.message_type.size

-- Display: Message Header
bmv_bmvmarketdata_product18_intra_v1_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
bmv_bmvmarketdata_product18_intra_v1_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: Int16
  index, message_length = bmv_bmvmarketdata_product18_intra_v1_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: ALPHA
  index, message_type = bmv_bmvmarketdata_product18_intra_v1_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
bmv_bmvmarketdata_product18_intra_v1_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_header, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Block: BMV INTRA Multicast message block

bmv_bmvmarketdata_product18_intra_v1_1.message_block = {}

-- Display: Message Block
bmv_bmvmarketdata_product18_intra_v1_1.message_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Block
bmv_bmvmarketdata_product18_intra_v1_1.message_block.fields = function(buffer, offset, packet, parent, size_of_message_block, message_block_index)
  local index = offset

  -- Implicit Message Block Index
  if message_block_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_block_index, message_block_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = bmv_bmvmarketdata_product18_intra_v1_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 16 branches
  index = bmv_bmvmarketdata_product18_intra_v1_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message Block
bmv_bmvmarketdata_product18_intra_v1_1.message_block.dissect = function(buffer, offset, packet, parent, size_of_message_block, message_block_index)
  local index = offset + size_of_message_block

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.message_block, buffer(offset, 0))
    local decoded, failure = pcall(bmv_bmvmarketdata_product18_intra_v1_1.message_block.fields, bounded, offset, packet, parent, size_of_message_block, message_block_index)
    if not decoded then
      undecoded(failure, parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.undecoded, "Message Block does not decode within its "..size_of_message_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Block reads "..(failure - offset).." of its "..size_of_message_block.." bytes")
    end
    tree.set_len(parent, size_of_message_block)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.message_block.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bmv_bmvmarketdata_product18_intra_v1_1.message_block.fields, bounded, offset, packet, parent, size_of_message_block, message_block_index)
    if not decoded then
      undecoded(failure, parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.undecoded, "Message Block does not decode within its "..size_of_message_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Block reads "..(failure - offset).." of its "..size_of_message_block.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- INTRA Multicast Header: BMV INTRA Multicast Header

bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header = {}

-- Size: INTRA Multicast Header
bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.size =
  bmv_bmvmarketdata_product18_intra_v1_1.length.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.total_messages.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.session.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.size + 
  bmv_bmvmarketdata_product18_intra_v1_1.datetime.size

-- Display: INTRA Multicast Header
bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: INTRA Multicast Header
bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: Int16
  index, length = bmv_bmvmarketdata_product18_intra_v1_1.length.dissect(buffer, index, packet, parent)

  -- Total Messages: Int8
  index, total_messages = bmv_bmvmarketdata_product18_intra_v1_1.total_messages.dissect(buffer, index, packet, parent)

  -- Market Data Group: Int8
  index, market_data_group = bmv_bmvmarketdata_product18_intra_v1_1.market_data_group.dissect(buffer, index, packet, parent)

  -- Session: Int8
  index, session = bmv_bmvmarketdata_product18_intra_v1_1.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = bmv_bmvmarketdata_product18_intra_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Datetime: Timestamp(3)
  index, datetime = bmv_bmvmarketdata_product18_intra_v1_1.datetime.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: INTRA Multicast Header
bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1.fields.intra_multicast_header, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Bmv INTRA Multicast Udp Packet

bmv_bmvmarketdata_product18_intra_v1_1.packet = {}

-- Verify required size of Udp packet
bmv_bmvmarketdata_product18_intra_v1_1.packet.requiredsize = function(buffer)
  return buffer:len() >= bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.size
end

-- Dissect Packet
bmv_bmvmarketdata_product18_intra_v1_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- INTRA Multicast Header: Struct of 6 fields
  index, intra_multicast_header = bmv_bmvmarketdata_product18_intra_v1_1.intra_multicast_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message Block
  local end_of_payload = buffer:len()

  -- Message Block: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < total_messages do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):int()

    -- Runtime Size Of: Message Block
    local size_of_message_block = message_length + 2

    -- Stop where the size cannot hold what it is read from
    if size_of_message_block < 3 then
      parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.message_length_too_small, "Message Block of "..size_of_message_block.." bytes ends inside its Message Header")
      break
    end

    -- Message Block: Struct of 2 fields
    index, message_block = bmv_bmvmarketdata_product18_intra_v1_1.message_block.dissect(buffer, index, packet, parent, size_of_message_block, message_block_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= total_messages and index < end_of_payload then
    parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product18_intra_v1_1.experts.uncounted, "Bytes remain past the "..total_messages.." Message Block the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_bmv_bmvmarketdata_product18_intra_v1_1.init()
end

-- Dissector for Bmv BmvMarketData Product18 Intra 1.1
function omi_bmv_bmvmarketdata_product18_intra_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bmv_bmvmarketdata_product18_intra_v1_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bmv_bmvmarketdata_product18_intra_v1_1, buffer(), omi_bmv_bmvmarketdata_product18_intra_v1_1.description, "("..buffer:len().." Bytes)")
  return bmv_bmvmarketdata_product18_intra_v1_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
bmv_bmvmarketdata_product18_intra_v1_1.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(19, 1):uint()

  -- Events System Message
  if message_type == 0x53 then
    return true
  end

  -- Trade Cancellation Message
  if message_type == 0x48 then
    return true
  end

  -- Status Changes Message
  if message_type == 0x34 then
    return true
  end

  -- Weighted Average Price Settlement Prices Message
  if message_type == 0x4D then
    return true
  end

  -- Capital Trades Message
  if message_type == 0x50 then
    return true
  end

  -- Probable Allocation Price Message
  if message_type == 0x32 then
    return true
  end

  -- Continuous Auctions Beginning Message
  if message_type == 0x33 then
    return true
  end

  -- Middle Price Existing Quotes Message
  if message_type == 0x35 then
    return true
  end

  -- Registry Operations Message
  if message_type == 0x5A then
    return true
  end

  -- Mutual Fund Trades Message
  if message_type == 0x59 then
    return true
  end

  -- Tradability Message
  if message_type == 0x45 then
    return true
  end

  -- Virtual Trades Message
  if message_type == 0x56 then
    return true
  end

  -- Depth Message
  if message_type == 0x31 then
    return true
  end

  -- Best Offer Message
  if message_type == 0x4F then
    return true
  end

  -- General Indices Message
  if message_type == 0x55 then
    return true
  end

  -- Inav Message
  if message_type == 0x47 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Bmv BmvMarketData Product18 Intra 1.1 (Udp)
local function omi_bmv_bmvmarketdata_product18_intra_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bmv_bmvmarketdata_product18_intra_v1_1.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not bmv_bmvmarketdata_product18_intra_v1_1.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bmv_bmvmarketdata_product18_intra_v1_1
  omi_bmv_bmvmarketdata_product18_intra_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Bmv BmvMarketData Product18 Intra 1.1
omi_bmv_bmvmarketdata_product18_intra_v1_1:register_heuristic("udp", omi_bmv_bmvmarketdata_product18_intra_v1_1_udp_heuristic)

-- Register Bmv BmvMarketData Product18 Intra 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_bmv_bmvmarketdata_product18_intra_v1_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Bolsa Mexicana de Valores
--   Version: 1.1
--   Specification: Market Data Multicast_P18_1_ENG.pdf
--   Specification: Connection_Appendix_6.pdf
--   Specification: Conexion_anexos_es_6.pdf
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
