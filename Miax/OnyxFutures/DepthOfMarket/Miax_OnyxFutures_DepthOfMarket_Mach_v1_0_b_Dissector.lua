-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax OnyxFutures DepthOfMarket Mach 1.0.b Protocol
local omi_miax_onyxfutures_depthofmarket_mach_v1_0_b = Proto("Omi.Miax.OnyxFutures.DepthOfMarket.Mach.v1.0.b", "Miax OnyxFutures DepthOfMarket Mach 1.0.b")

-- Protocol table
local miax_onyxfutures_depthofmarket_mach_v1_0_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax OnyxFutures DepthOfMarket Mach 1.0.b Fields
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.aggressor_side = ProtoField.new("Aggressor Side", "miax.onyxfutures.depthofmarket.mach.v1.0.b.aggressorside", ftypes.STRING, nil, nil, nil, "Side of the trade that was the Aggressor")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.anticipated_opening_price = ProtoField.new("Anticipated Opening Price", "miax.onyxfutures.depthofmarket.mach.v1.0.b.anticipatedopeningprice", ftypes.DOUBLE)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.application_message = ProtoField.new("Application Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.applicationmessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.buy_order_id = ProtoField.new("Buy Order Id", "miax.onyxfutures.depthofmarket.mach.v1.0.b.buyorderid", ftypes.UINT64, nil, nil, nil, "Provided in the Add Order message")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.correction_number = ProtoField.new("Correction Number", "miax.onyxfutures.depthofmarket.mach.v1.0.b.correctionnumber", ftypes.UINT8, nil, nil, nil, "Trade correction number")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.currency = ProtoField.new("Currency", "miax.onyxfutures.depthofmarket.mach.v1.0.b.currency", ftypes.STRING, nil, nil, nil, "The currency in which all Futures Instruments of the Futures Product will trade")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.dom_version = ProtoField.new("Dom Version", "miax.onyxfutures.depthofmarket.mach.v1.0.b.domversion", ftypes.STRING, nil, nil, nil, "Protocol Version")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.exchange = ProtoField.new("Exchange", "miax.onyxfutures.depthofmarket.mach.v1.0.b.exchange", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.high_limit_price = ProtoField.new("High Limit Price", "miax.onyxfutures.depthofmarket.mach.v1.0.b.highlimitprice", ftypes.DOUBLE, nil, nil, nil, "The Upper Band of the Daily Trading Limit of a Futures Product")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_id = ProtoField.new("Instrument Id", "miax.onyxfutures.depthofmarket.mach.v1.0.b.instrumentid", ftypes.UINT32, nil, nil, nil, "Unique ID assigned by MIAX Futures Onyx for")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_id_source = ProtoField.new("Instrument Id Source", "miax.onyxfutures.depthofmarket.mach.v1.0.b.instrumentidsource", ftypes.STRING, nil, nil, nil, "Indicates whether the Instrument ID has been assigned by the exchange or from an external industry source")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_leg = ProtoField.new("Instrument Leg", "miax.onyxfutures.depthofmarket.mach.v1.0.b.instrumentleg", ftypes.STRING, nil, nil, nil, "Complex Strategy Number of Legs")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_type = ProtoField.new("Instrument Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.instrumenttype", ftypes.STRING, nil, nil, nil, "‘F’ = Futures")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.leg_ratio = ProtoField.new("Leg Ratio", "miax.onyxfutures.depthofmarket.mach.v1.0.b.legratio", ftypes.INT32, nil, nil, nil, "Leg ratio for the specified instrument")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.low_limit_price = ProtoField.new("Low Limit Price", "miax.onyxfutures.depthofmarket.mach.v1.0.b.lowlimitprice", ftypes.DOUBLE, nil, nil, nil, "The Lower Band of the Daily Trading Limit of a Futures Product")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.market_state = ProtoField.new("Market State", "miax.onyxfutures.depthofmarket.mach.v1.0.b.marketstate", ftypes.UINT8)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.match_algorithm = ProtoField.new("Match Algorithm", "miax.onyxfutures.depthofmarket.mach.v1.0.b.matchalgorithm", ftypes.STRING, nil, nil, nil, "The allocation model used by the MIAX Futures Onyx Trading Platform for the Product")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.maturity_month_year = ProtoField.new("Maturity Month Year", "miax.onyxfutures.depthofmarket.mach.v1.0.b.maturitymonthyear", ftypes.UINT32, nil, nil, nil, "Maturity Month-Year is the expiration date of a Simple Instrument")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.maximum_size = ProtoField.new("Maximum Size", "miax.onyxfutures.depthofmarket.mach.v1.0.b.maximumsize", ftypes.UINT32, nil, nil, nil, "Maximum Order Size")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.message_type = ProtoField.new("Message Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.minimum_size = ProtoField.new("Minimum Size", "miax.onyxfutures.depthofmarket.mach.v1.0.b.minimumsize", ftypes.UINT32, nil, nil, nil, "Minimum Order Size")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.modify_flags = ProtoField.new("Modify Flags", "miax.onyxfutures.depthofmarket.mach.v1.0.b.modifyflags", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.number_of_legs = ProtoField.new("Number Of Legs", "miax.onyxfutures.depthofmarket.mach.v1.0.b.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of strategy legs")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.open_interest_quantity = ProtoField.new("Open Interest Quantity", "miax.onyxfutures.depthofmarket.mach.v1.0.b.openinterestquantity", ftypes.UINT32, nil, nil, nil, "The amount of aggregate open contracts in a Simple Instrument")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.opening_match_quantity = ProtoField.new("Opening Match Quantity", "miax.onyxfutures.depthofmarket.mach.v1.0.b.openingmatchquantity", ftypes.UINT32, nil, nil, nil, "Opening Matched Quantity")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_id = ProtoField.new("Order Id", "miax.onyxfutures.depthofmarket.mach.v1.0.b.orderid", ftypes.UINT64, nil, nil, nil, "Matching engine assigned Order ID.")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_position = ProtoField.new("Order Position", "miax.onyxfutures.depthofmarket.mach.v1.0.b.orderposition", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_side = ProtoField.new("Order Side", "miax.onyxfutures.depthofmarket.mach.v1.0.b.orderside", ftypes.STRING, nil, nil, nil, "Side of order.")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_type = ProtoField.new("Order Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.ordertype", ftypes.STRING, nil, nil, nil, "Order type.")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.packet_length = ProtoField.new("Packet Length", "miax.onyxfutures.depthofmarket.mach.v1.0.b.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet, including the header and application data")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.packet_type = ProtoField.new("Packet Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.price = ProtoField.new("Price", "miax.onyxfutures.depthofmarket.mach.v1.0.b.price", ftypes.DOUBLE, nil, nil, nil, "Order price")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.product_group_code = ProtoField.new("Product Group Code", "miax.onyxfutures.depthofmarket.mach.v1.0.b.productgroupcode", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.onyxfutures.depthofmarket.mach.v1.0.b.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.onyxfutures.depthofmarket.mach.v1.0.b.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.sell_order_id = ProtoField.new("Sell Order Id", "miax.onyxfutures.depthofmarket.mach.v1.0.b.sellorderid", ftypes.UINT64, nil, nil, nil, "Provided in the Add Order message")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.sequence_number = ProtoField.new("Sequence Number", "miax.onyxfutures.depthofmarket.mach.v1.0.b.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this data packet")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.session_id = ProtoField.new("Session Id", "miax.onyxfutures.depthofmarket.mach.v1.0.b.sessionid", ftypes.UINT8, nil, nil, nil, "Current trading session identifier")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.session_number = ProtoField.new("Session Number", "miax.onyxfutures.depthofmarket.mach.v1.0.b.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_currency = ProtoField.new("Settlement Currency", "miax.onyxfutures.depthofmarket.mach.v1.0.b.settlementcurrency", ftypes.STRING, nil, nil, nil, "The Currency in which the Product settles")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price = ProtoField.new("Settlement Price", "miax.onyxfutures.depthofmarket.mach.v1.0.b.settlementprice", ftypes.DOUBLE, nil, nil, nil, "The previous day’s Settlement Price")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price_type = ProtoField.new("Settlement Price Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.settlementpricetype", ftypes.STRING, nil, nil, nil, "Daily or Final Settlement Price Indicator")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price_type_calc_method = ProtoField.new("Settlement Price Type Calc Method", "miax.onyxfutures.depthofmarket.mach.v1.0.b.settlementpricetypecalcmethod", ftypes.STRING, nil, nil, nil, "Actual or Theoretical Settlement Price Indicator")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.size = ProtoField.new("Size", "miax.onyxfutures.depthofmarket.mach.v1.0.b.size", ftypes.UINT32, nil, nil, nil, "Open order size")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.spread_type = ProtoField.new("Spread Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.spreadtype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.system_status = ProtoField.new("System Status", "miax.onyxfutures.depthofmarket.mach.v1.0.b.systemstatus", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.tick = ProtoField.new("Tick", "miax.onyxfutures.depthofmarket.mach.v1.0.b.tick", ftypes.DOUBLE, nil, nil, nil, "Order Entry Price Tick of the Product")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.timestamp_utc = ProtoField.new("Timestamp", "miax.onyxfutures.depthofmarket.mach.v1.0.b.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Matching Engine time")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.timestamp = ProtoField.new("Timestamp", "miax.onyxfutures.depthofmarket.mach.v1.0.b.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Matching Engine time")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.total_volume = ProtoField.new("Total Volume", "miax.onyxfutures.depthofmarket.mach.v1.0.b.totalvolume", ftypes.UINT32, nil, nil, nil, "The aggregate amount of volume that has traded from the prior Trading Day")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trade_date = ProtoField.new("Trade Date", "miax.onyxfutures.depthofmarket.mach.v1.0.b.tradedate", ftypes.UINT16)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trade_id = ProtoField.new("Trade Id", "miax.onyxfutures.depthofmarket.mach.v1.0.b.tradeid", ftypes.UINT64, nil, nil, nil, "Unique ID assigned by the Matching Engine.")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trading_collar_variation = ProtoField.new("Trading Collar Variation", "miax.onyxfutures.depthofmarket.mach.v1.0.b.tradingcollarvariation", ftypes.DOUBLE, nil, nil, nil, "The Dollar Value or Percentage Value used in the calculation of theTrading Collar")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trading_collar_variation_type = ProtoField.new("Trading Collar Variation Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.tradingcollarvariationtype", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trading_status = ProtoField.new("Trading Status", "miax.onyxfutures.depthofmarket.mach.v1.0.b.tradingstatus", ftypes.UINT8)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.underlying_asset = ProtoField.new("Underlying Asset", "miax.onyxfutures.depthofmarket.mach.v1.0.b.underlyingasset", ftypes.STRING, nil, nil, nil, "Underlying Asset Code")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.underlying_asset_type = ProtoField.new("Underlying Asset Type", "miax.onyxfutures.depthofmarket.mach.v1.0.b.underlyingassettype", ftypes.STRING, nil, nil, nil, "Underlying Asset Type of this instrument")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.unit_of_measure = ProtoField.new("Unit Of Measure", "miax.onyxfutures.depthofmarket.mach.v1.0.b.unitofmeasure", ftypes.STRING, nil, nil, nil, "Individual unit of the Deliverable of the Underlying Asset associated with the Futures Contract")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.unit_of_measure_quantity = ProtoField.new("Unit Of Measure Quantity", "miax.onyxfutures.depthofmarket.mach.v1.0.b.unitofmeasurequantity", ftypes.UINT32, nil, nil, nil, "The quantity of the Underlying Asset that is required for the Deliverable associated with the Futures Contract")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.unused = ProtoField.new("Unused", "miax.onyxfutures.depthofmarket.mach.v1.0.b.unused", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved for future use")

-- Miax OnyxFutures DepthOfMarket Mach 1.0.b Framing
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.mach_message = ProtoField.new("Mach Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.machmessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.onyxfutures.depthofmarket.mach.v1.0.b.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.packet = ProtoField.new("Packet", "miax.onyxfutures.depthofmarket.mach.v1.0.b.packet", ftypes.STRING)

-- Miax OnyxFutures DepthOfMarket 1.0.b Application Messages
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.add_order_message = ProtoField.new("Add Order Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.addordermessage", ftypes.STRING, nil, nil, nil, "Used when an order is added to the MIAX Futures Onyx book")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.anticipated_opening_price_message = ProtoField.new("Anticipated Opening Price Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.anticipatedopeningpricemessage", ftypes.STRING, nil, nil, nil, "used to publish Anticipated Opening Price Messages for each Simple Instrument and Complex Instrument before the start of trading")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.complex_instrument_definition_message = ProtoField.new("Complex Instrument Definition Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.complexinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "Used to disseminate all Complex Instruments traded on MIAX Futures Onyx for the current trading session")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.delete_order_message = ProtoField.new("Delete Order Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.deleteordermessage", ftypes.STRING, nil, nil, nil, "used to indicate that an order has been removed from the MIAX Futures Onyx book")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_clear_message = ProtoField.new("Instrument Clear Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.instrumentclearmessage", ftypes.STRING, nil, nil, nil, "Used to indicate that the MIAX Futures Onyx book for a Simple or Complex instrument has been cleared of all orders")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_trading_status_notification_message = ProtoField.new("Instrument Trading Status Notification Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.instrumenttradingstatusnotificationmessage", ftypes.STRING, nil, nil, nil, "Used to notify firms of changes to the trading status of a particular Simple or Complex instrument")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.modify_order_message = ProtoField.new("Modify Order Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.modifyordermessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.open_interest_update_message = ProtoField.new("Open Interest Update Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.openinterestupdatemessage", ftypes.STRING, nil, nil, nil, "Used to publish an Open Interest Update for each Simple Instrument once after the end of the last Trading Session")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_execution_message = ProtoField.new("Order Execution Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "Used when a Simple or Complex order on the book executes in whole or in part")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price_update_message = ProtoField.new("Settlement Price Update Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.settlementpriceupdatemessage", ftypes.STRING, nil, nil, nil, "Used to publish a Settlement Price Update and will be disseminated for each Simple Instrument as the Settlement Price is calculated for the Futures Instrument")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.simple_instrument_definition_message = ProtoField.new("Simple Instrument Definition Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.simpleinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "used to disseminate all Simple Instruments traded on MIAX FuturesOnyx for the current trading session")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.system_state_message = ProtoField.new("System State Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.systemstatemessage", ftypes.STRING)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.total_volume_update_message = ProtoField.new("Total Volume Update Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.totalvolumeupdatemessage", ftypes.STRING, nil, nil, nil, "used to publish a Total Volume Update for each Simple Instrument at the end of the last Trading Session")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "miax.onyxfutures.depthofmarket.mach.v1.0.b.tradecancelmessage", ftypes.STRING, nil, nil, nil, "used to publish cancellation of a Simple Instrument trade which was previously published via an Order Execution Message")

-- Miax OnyxFutures DepthOfMarket 1.0.b Session Messages
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.end_of_session = ProtoField.new("End Of Session", "miax.onyxfutures.depthofmarket.mach.v1.0.b.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session packet, closing the session it names")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.heartbeat = ProtoField.new("Heartbeat", "miax.onyxfutures.depthofmarket.mach.v1.0.b.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet, sent when no message has been for a second")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.start_of_session = ProtoField.new("Start Of Session", "miax.onyxfutures.depthofmarket.mach.v1.0.b.startofsession", ftypes.BYTES, nil, nil, nil, "Mach start of session packet, opening the session it names")

-- Miax OnyxFutures DepthOfMarket Mach 1.0.b Generated Fields
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_leg_index = ProtoField.new("Instrument Leg Index", "miax.onyxfutures.depthofmarket.mach.v1.0.b.instrumentlegindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.undecoded = ProtoExpert.new("miax.onyxfutures.depthofmarket.mach.v1.0.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.trailing_bytes = ProtoExpert.new("miax.onyxfutures.depthofmarket.mach.v1.0.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.packet_length_too_small = ProtoExpert.new("miax.onyxfutures.depthofmarket.mach.v1.0.b.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax OnyxFutures DepthOfMarket Mach 1.0.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax OnyxFutures DepthOfMarket Mach 1.0.b Element Dissection Options
show.application_messages = true
show.structs = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Miax OnyxFutures DepthOfMarket Mach 1.0.b Show Options
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_application_messages then
    show.application_messages = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_headers then
    show.headers = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_headers
  end
  if show.padding ~= omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_padding then
    show.padding = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_repeating_groups
  end
  if show.structs ~= omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_structs then
    show.structs = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_structs
  end
  if show.indexes ~= omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_indexes then
    show.indexes = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.show_indexes
  end
  if miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp_format ~= omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.timestamp_format then
    miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp_format = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.prefs.timestamp_format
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
-- Miax OnyxFutures DepthOfMarket Mach 1.0.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggressor Side: Side of the trade that was the Aggressor

miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side = {}

-- Size: Aggressor Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.size = 1

-- Parse: Aggressor Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.parse = TvbRange.string

-- Display: Aggressor Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.labels = {
  ["B"] = "Aggressor Side: Buy (B)",
  ["S"] = "Aggressor Side: Sell (S)",
  ["N"] = "Aggressor Side: Not Applicable (N)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.labels[value] or "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Anticipated Opening Price

miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price = {}

-- Size: Anticipated Opening Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.size = 8

-- Parse: Anticipated Opening Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.parse = TvbRange.le_int64

-- Display: Anticipated Opening Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return "Anticipated Opening Price: No Opening Price"
  end

  return "Anticipated Opening Price: "..value
end

-- Translate: Anticipated Opening Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xA763FFFF, 0x0DE0B6B3) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Anticipated Opening Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.parse(range)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.translate(raw)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.anticipated_opening_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Order Id: Provided in the Add Order message

miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id = {}

-- Size: Buy Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.size = 8

-- Parse: Buy Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.parse = TvbRange.le_uint64

-- Display: Buy Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.display = function(value)
  return "Buy Order Id: "..value
end

-- Dissect: Buy Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.buy_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number

miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number = {}

-- Size: Correction Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.size = 1

-- Parse: Correction Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.parse = TvbRange.uint

-- Display: Correction Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: The currency in which all Futures Instruments of the Futures Product will trade

miax_onyxfutures_depthofmarket_mach_v1_0_b.currency = {}

-- Size: Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.size = 1

-- Parse: Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.parse = TvbRange.string

-- Display: Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.labels = {
  ["U"] = "Currency: Usd (U)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.labels[value] or "Currency: Unknown("..value..")"
end

-- Dissect: Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dom Version: Protocol Version

miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version = {}

-- Size: Dom Version
miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version.size = 8

-- Display: Dom Version
miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version.display = function(value)
  return "Dom Version: "..value
end

-- Dissect: Dom Version
miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.dom_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange

miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange = {}

-- Size: Exchange
miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.size = 4

-- Display: Exchange
miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.labels = {
  ["XMGE"] = "Exchange: Miax Futures Exchange (XMGE)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.labels[value] or "Exchange: Unknown("..value..")"
end

-- Dissect: Exchange
miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Limit Price: The Upper Band of the Daily Trading Limit of a Futures Product

miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price = {}

-- Size: High Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.size = 8

-- Parse: High Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.parse = TvbRange.le_int64

-- Display: High Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.display = function(value)
  return "High Limit Price: "..value
end

-- Translate: High Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: High Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.parse(range)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.translate(raw)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.high_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Unique ID assigned by MIAX Futures Onyx for

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id = {}

-- Size: Instrument Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size = 4

-- Parse: Instrument Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id Source: Indicates whether the Instrument ID has been assigned by the exchange or
-- from an external industry source

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source = {}

-- Size: Instrument Id Source
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.size = 1

-- Parse: Instrument Id Source
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.parse = TvbRange.string

-- Display: Instrument Id Source
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.labels = {
  ["E"] = "Instrument Id Source: Exchange (E)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.labels[value] or "Instrument Id Source: Unknown("..value..")"
end

-- Dissect: Instrument Id Source
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: ‘F’ = Futures

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type = {}

-- Size: Instrument Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.size = 1

-- Parse: Instrument Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.labels = {
  ["F"] = "Instrument Type: Futures (F)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Leg ratio for the specified instrument

miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio = {}

-- Size: Leg Ratio
miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.size = 4

-- Parse: Leg Ratio
miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Limit Price: The Lower Band of the Daily Trading Limit of a Futures Product

miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price = {}

-- Size: Low Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.size = 8

-- Parse: Low Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.parse = TvbRange.le_int64

-- Display: Low Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.display = function(value)
  return "Low Limit Price: "..value
end

-- Translate: Low Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Low Limit Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.parse(range)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.translate(raw)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.low_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market State

miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state = {}

-- Size: Market State
miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.size = 1

-- Parse: Market State
miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.parse = TvbRange.uint

-- Display: Market State
miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.labels = {
  [1] = "Market State: Pre Opening (1)",
  [2] = "Market State: Extended 1 Trading Session (2)",
  [3] = "Market State: Regular Trading Session (3)",
  [4] = "Market State: Extended 2 Trading Session (4)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.labels[value] or "Market State: Unknown("..value..")"
end

-- Dissect: Market State
miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.market_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Algorithm: The allocation model used by the MIAX Futures Onyx Trading Platform for the
-- Product

miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm = {}

-- Size: Match Algorithm
miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.size = 1

-- Parse: Match Algorithm
miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.parse = TvbRange.string

-- Display: Match Algorithm
miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.labels = {
  ["P"] = "Match Algorithm: Price Then Time (P)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.labels[value] or "Match Algorithm: Unknown("..value..")"
end

-- Dissect: Match Algorithm
miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.match_algorithm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Month Year: Maturity Month-Year is the expiration date of a Simple Instrument

miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year = {}

-- Size: Maturity Month Year
miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.size = 4

-- Parse: Maturity Month Year
miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.parse = TvbRange.le_uint

-- Display: Maturity Month Year
miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.display = function(value)
  return "Maturity Month Year: "..value
end

-- Dissect: Maturity Month Year
miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.maturity_month_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Size: Maximum Order Size

miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size = {}

-- Size: Maximum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.size = 4

-- Parse: Maximum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.parse = TvbRange.le_uint

-- Display: Maximum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.display = function(value)
  return "Maximum Size: "..value
end

-- Dissect: Maximum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.maximum_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type = {}

-- Size: Message Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.size = 1

-- Parse: Message Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.parse = TvbRange.uint

-- Display: Message Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.labels = {
  [1] = "Message Type: Simple Instrument Definition Message (1)",
  [2] = "Message Type: Complex Instrument Definition Message (2)",
  [3] = "Message Type: System State Message (3)",
  [4] = "Message Type: Instrument Trading Status Notification Message (4)",
  [5] = "Message Type: Anticipated Opening Price Message (5)",
  [6] = "Message Type: Settlement Price Update Message (6)",
  [7] = "Message Type: Open Interest Update Message (7)",
  [8] = "Message Type: Total Volume Update Message (8)",
  [9] = "Message Type: Instrument Clear Message (9)",
  [10] = "Message Type: Add Order Message (10)",
  [11] = "Message Type: Modify Order Message (11)",
  [12] = "Message Type: Delete Order Message (12)",
  [13] = "Message Type: Order Execution Message (13)",
  [14] = "Message Type: Trade Cancel Message (14)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Size: Minimum Order Size

miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size = {}

-- Size: Minimum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.size = 4

-- Parse: Minimum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.parse = TvbRange.le_uint

-- Display: Minimum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.display = function(value)
  return "Minimum Size: "..value
end

-- Dissect: Minimum Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.minimum_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of strategy legs

miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs = {}

-- Size: Number Of Legs
miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.size = 1

-- Parse: Number Of Legs
miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest Quantity: The amount of aggregate open contracts in a Simple Instrument

miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity = {}

-- Size: Open Interest Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.size = 4

-- Parse: Open Interest Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.parse = TvbRange.le_uint

-- Display: Open Interest Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.display = function(value)
  return "Open Interest Quantity: "..value
end

-- Dissect: Open Interest Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.open_interest_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Match Quantity: Opening Matched Quantity

miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity = {}

-- Size: Opening Match Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.size = 4

-- Parse: Opening Match Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.parse = TvbRange.le_uint

-- Display: Opening Match Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.display = function(value)
  return "Opening Match Quantity: "..value
end

-- Dissect: Opening Match Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.opening_match_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Matching engine assigned Order ID.

miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id = {}

-- Size: Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.size = 8

-- Parse: Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Side: Side of order.

miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side = {}

-- Size: Order Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.size = 1

-- Parse: Order Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.parse = TvbRange.string

-- Display: Order Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.labels = {
  ["B"] = "Order Side: Buy (B)",
  ["S"] = "Order Side: Sell (S)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.labels[value] or "Order Side: Unknown("..value..")"
end

-- Dissect: Order Side
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Order type.

miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type = {}

-- Size: Order Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.size = 1

-- Parse: Order Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.parse = TvbRange.string

-- Display: Order Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.labels = {
  ["S"] = "Order Type: Simple Order (S)",
  ["C"] = "Order Type: Complex Order (C)",
  ["D"] = "Order Type: Derived Order (D)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the packet, including the header and application data

miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length = {}

-- Size: Packet Length
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.size = 2

-- Parse: Packet Length
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Mach protocol packet type

miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type = {}

-- Size: Packet Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.size = 1

-- Parse: Packet Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Order price

miax_onyxfutures_depthofmarket_mach_v1_0_b.price = {}

-- Size: Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.price.size = 8

-- Parse: Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.price.parse = TvbRange.le_int64

-- Display: Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.parse(range)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.translate(raw)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Group Code

miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code = {}

-- Size: Product Group Code
miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.size = 6

-- Display: Product Group Code
miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.display = function(value)
  return "Product Group Code: "..value
end

-- Dissect: Product Group Code
miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.product_group_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use

miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16 = {}

-- Size: Reserved 16
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.size = 16

-- Parse: Reserved 16
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8 = {}

-- Size: Reserved 8
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.size = 8

-- Parse: Reserved 8
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.parse(range):tohex(false, " ")
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Order Id: Provided in the Add Order message

miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id = {}

-- Size: Sell Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.size = 8

-- Parse: Sell Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.parse = TvbRange.le_uint64

-- Display: Sell Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.display = function(value)
  return "Sell Order Id: "..value
end

-- Dissect: Sell Order Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.sell_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this data packet

miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number = {}

-- Size: Sequence Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.size = 8

-- Parse: Sequence Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Current trading session identifier

miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id = {}

-- Size: Session Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.size = 1

-- Parse: Session Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.parse = TvbRange.uint

-- Display: Session Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Number: The Session this packet was generated from

miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number = {}

-- Size: Session Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.size = 1

-- Parse: Session Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.session_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Currency: The Currency in which the Product settles

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency = {}

-- Size: Settlement Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.size = 1

-- Parse: Settlement Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.parse = TvbRange.string

-- Display: Settlement Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.labels = {
  ["U"] = "Settlement Currency: Usd (U)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.labels[value] or "Settlement Currency: Unknown("..value..")"
end

-- Dissect: Settlement Currency
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price: The previous day’s Settlement Price

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price = {}

-- Size: Settlement Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.size = 8

-- Parse: Settlement Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Translate: Settlement Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Settlement Price
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.parse(range)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.translate(raw)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price Type: Daily or Final Settlement Price Indicator

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type = {}

-- Size: Settlement Price Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.size = 1

-- Parse: Settlement Price Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.parse = TvbRange.string

-- Display: Settlement Price Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.labels = {
  ["D"] = "Settlement Price Type: Daily (D)",
  ["F"] = "Settlement Price Type: Final (F)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.labels[value] or "Settlement Price Type: Unknown("..value..")"
end

-- Dissect: Settlement Price Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price Type Calc Method: Actual or Theoretical Settlement Price Indicator

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method = {}

-- Size: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.size = 1

-- Parse: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.parse = TvbRange.string

-- Display: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.labels = {
  ["A"] = "Settlement Price Type Calc Method: Actual (A)",
  ["T"] = "Settlement Price Type Calc Method: Theoretical (T)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.labels[value] or "Settlement Price Type Calc Method: Unknown("..value..")"
end

-- Dissect: Settlement Price Type Calc Method
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price_type_calc_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Open order size

miax_onyxfutures_depthofmarket_mach_v1_0_b.size = {}

-- Size: Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.size.size = 4

-- Parse: Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.size.parse = TvbRange.le_uint

-- Display: Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
miax_onyxfutures_depthofmarket_mach_v1_0_b.size.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.size.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.size.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread Type

miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type = {}

-- Size: Spread Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.size = 1

-- Parse: Spread Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.parse = TvbRange.string

-- Display: Spread Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.labels = {
  ["S"] = "Spread Type: Standard Calendar Spread (S)",
  ["E"] = "Spread Type: Equity Calendar Spread (E)",
  ["B"] = "Spread Type: Butterfly Spread (B)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.labels[value] or "Spread Type: Unknown("..value..")"
end

-- Dissect: Spread Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.spread_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Status

miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status = {}

-- Size: System Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.size = 1

-- Parse: System Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.parse = TvbRange.string

-- Display: System Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.labels = {
  ["S"] = "System Status: Start Of System Hours (S)",
  ["C"] = "System Status: End Of System Hours (C)",
  ["1"] = "System Status: Start Of Test Session (1)",
  ["2"] = "System Status: End Of Test Session (2)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.labels[value] or "System Status: Unknown("..value..")"
end

-- Dissect: System Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.system_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick: Order Entry Price Tick of the Product

miax_onyxfutures_depthofmarket_mach_v1_0_b.tick = {}

-- Size: Tick
miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.size = 8

-- Parse: Tick
miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.parse = TvbRange.le_int64

-- Display: Tick
miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.display = function(value)
  return "Tick: "..value
end

-- Translate: Tick
miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Tick
miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.parse(range)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.translate(raw)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Matching Engine time

miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp = {}

-- Size: Timestamp
miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size = 8

-- Parse: Timestamp
miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.timestamp
  if miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp_format == 3 then field = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: The aggregate amount of volume that has traded from the prior Trading Day

miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume = {}

-- Size: Total Volume
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.size = 4

-- Parse: Total Volume
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date

miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date = {}

-- Size: Trade Date
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.size = 2

-- Parse: Trade Date
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.display = function(value)
  return string.format("Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trade Date
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Unique ID assigned by the Matching Engine.

miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id = {}

-- Size: Trade Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.size = 8

-- Parse: Trade Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Collar Variation: The Dollar Value or Percentage Value used in the calculation of
-- theTrading Collar

miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation = {}

-- Size: Trading Collar Variation
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.size = 8

-- Parse: Trading Collar Variation
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.parse = TvbRange.le_int64

-- Display: Trading Collar Variation
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.display = function(value)
  return "Trading Collar Variation: "..value
end

-- Translate: Trading Collar Variation
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Trading Collar Variation
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.size
  local range = buffer(offset, length)
  local raw = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.parse(range)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.translate(raw)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trading_collar_variation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Collar Variation Type

miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type = {}

-- Size: Trading Collar Variation Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.size = 1

-- Parse: Trading Collar Variation Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.parse = TvbRange.string

-- Display: Trading Collar Variation Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.labels = {
  ["D"] = "Trading Collar Variation Type: Product Dollar Collar Value (D)",
  ["P"] = "Trading Collar Variation Type: Product Collar Percentage Value (P)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.labels[value] or "Trading Collar Variation Type: Unknown("..value..")"
end

-- Dissect: Trading Collar Variation Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trading_collar_variation_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status = {}

-- Size: Trading Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.size = 1

-- Parse: Trading Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.parse = TvbRange.uint

-- Display: Trading Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.labels = {
  [1] = "Trading Status: Pre Open (1)",
  [2] = "Trading Status: Opening Freeze (2)",
  [3] = "Trading Status: Trading (3)",
  [4] = "Trading Status: Halt (4)",
  [5] = "Trading Status: Operational Halt (5)",
  [6] = "Trading Status: Closed (6)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Asset: Underlying Asset Code

miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset = {}

-- Size: Underlying Asset
miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.size = 4

-- Display: Underlying Asset
miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.display = function(value)
  return "Underlying Asset: "..value
end

-- Dissect: Underlying Asset
miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.underlying_asset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Asset Type: Underlying Asset Type of this instrument

miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type = {}

-- Size: Underlying Asset Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.size = 1

-- Parse: Underlying Asset Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.parse = TvbRange.string

-- Display: Underlying Asset Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.labels = {
  ["E"] = "Underlying Asset Type: Equity Index (E)",
  ["A"] = "Underlying Asset Type: Commodity Agriculture (A)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.labels[value] or "Underlying Asset Type: Unknown("..value..")"
end

-- Dissect: Underlying Asset Type
miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.underlying_asset_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure: Individual unit of the Deliverable of the Underlying Asset associated with the
-- Futures Contract

miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure = {}

-- Size: Unit Of Measure
miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.size = 5

-- Display: Unit Of Measure
miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.labels = {
  ["BU"] = "Unit Of Measure: Bushels (BU)",
  ["USD"] = "Unit Of Measure: Price Then Time (USD)",
}

miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.display = function(value)
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.labels[value] or "Unit Of Measure: Unknown("..value..")"
end

-- Dissect: Unit Of Measure
miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.unit_of_measure, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Measure Quantity: The quantity of the Underlying Asset that is required for the
-- Deliverable associated with the Futures Contract

miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity = {}

-- Size: Unit Of Measure Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.size = 4

-- Parse: Unit Of Measure Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.parse = TvbRange.le_uint

-- Display: Unit Of Measure Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.display = function(value)
  return "Unit Of Measure Quantity: "..value
end

-- Dissect: Unit Of Measure Quantity
miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.dissect = function(buffer, offset, packet, parent)
  local length = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.size
  local range = buffer(offset, length)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.unit_of_measure_quantity, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Miax OnyxFutures DepthOfMarket Mach 1.0.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: Mach end of session packet, closing the session it names

miax_onyxfutures_depthofmarket_mach_v1_0_b.end_of_session = {}

-- Display: End Of Session
miax_onyxfutures_depthofmarket_mach_v1_0_b.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_onyxfutures_depthofmarket_mach_v1_0_b.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Session: Mach start of session packet, opening the session it names

miax_onyxfutures_depthofmarket_mach_v1_0_b.start_of_session = {}

-- Display: Start Of Session
miax_onyxfutures_depthofmarket_mach_v1_0_b.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_onyxfutures_depthofmarket_mach_v1_0_b.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mach heartbeat packet, sent when no message has been for a second

miax_onyxfutures_depthofmarket_mach_v1_0_b.heartbeat = {}

-- Display: Heartbeat
miax_onyxfutures_depthofmarket_mach_v1_0_b.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_onyxfutures_depthofmarket_mach_v1_0_b.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trade Cancel Message: used to publish cancellation of a Simple Instrument trade which was
-- previously published via an Order Execution Message

miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message = {}

-- Size: Trade Cancel Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.size.size

-- Display: Trade Cancel Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_onyxfutures_depthofmarket_mach_v1_0_b.size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.trade_cancel_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution Message: Used when a Simple or Complex order on the book executes in whole or in
-- part

miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message = {}

-- Size: Order Execution Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.size.size

-- Display: Order Execution Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Buy Order Id: BinaryU
  index, buy_order_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.buy_order_id.dissect(buffer, index, packet, parent)

  -- Sell Order Id: BinaryU
  index, sell_order_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.sell_order_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: Alphanumeric
  index, aggressor_side = miax_onyxfutures_depthofmarket_mach_v1_0_b.aggressor_side.dissect(buffer, index, packet, parent)

  -- Trade Id: BinaryU
  index, trade_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: BinaryU
  index, correction_number = miax_onyxfutures_depthofmarket_mach_v1_0_b.correction_number.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_onyxfutures_depthofmarket_mach_v1_0_b.size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_execution_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: used to indicate that an order has been removed from the MIAX Futures Onyx
-- book

miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message = {}

-- Size: Delete Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.size

-- Display: Delete Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.delete_order_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Flags

miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags = {}

-- Size: Modify Flags
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.size = 1

-- Parse: Modify Flags
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.parse = TvbRange.le_uint

-- Display: Modify Flags
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Order Position flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Order Position"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Flags
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.bits = function(range, value, packet, parent)

  -- Order Position: 1 Bit
  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.order_position, range, value)

  -- Unused: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.unused, range, value)
end

-- Dissect: Modify Flags
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.dissect = function(buffer, offset, packet, parent)
  local size = miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.size
  local range = buffer(offset, size)
  local value = miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.parse(range)
  local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.modify_flags, range, display)

  if show.structs then
    miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Modify Order Message

miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message = {}

-- Size: Modify Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.size.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.size

-- Display: Modify Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_onyxfutures_depthofmarket_mach_v1_0_b.size.dissect(buffer, index, packet, parent)

  -- Modify Flags: Struct of 2 fields
  index, modify_flags = miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.modify_order_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: Used when an order is added to the MIAX Futures Onyx book

miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message = {}

-- Size: Add Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.size.size

-- Display: Add Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Type: Alphanumeric
  index, order_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_type.dissect(buffer, index, packet, parent)

  -- Order Id: BinaryU
  index, order_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_id.dissect(buffer, index, packet, parent)

  -- Order Side: Alphanumeric
  index, order_side = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_side.dissect(buffer, index, packet, parent)

  -- Price: Price9S
  index, price = miax_onyxfutures_depthofmarket_mach_v1_0_b.price.dissect(buffer, index, packet, parent)

  -- Size: BinaryU
  index, size = miax_onyxfutures_depthofmarket_mach_v1_0_b.size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.add_order_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Clear Message: Used to indicate that the MIAX Futures Onyx book for a Simple or
-- Complex instrument has been cleared of all orders

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message = {}

-- Size: Instrument Clear Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size

-- Display: Instrument Clear Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Clear Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Clear Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_clear_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Total Volume Update Message: used to publish a Total Volume Update for each Simple Instrument at
-- the end of the last Trading Session

miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message = {}

-- Size: Total Volume Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.size

-- Display: Total Volume Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Total Volume Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Total Volume: BinaryU
  index, total_volume = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Total Volume Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.total_volume_update_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Open Interest Update Message: Used to publish an Open Interest Update for each Simple Instrument
-- once after the end of the last Trading Session

miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message = {}

-- Size: Open Interest Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.size

-- Display: Open Interest Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Open Interest Quantity: BinaryU
  index, open_interest_quantity = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.open_interest_update_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settlement Price Update Message: Used to publish a Settlement Price Update and will be
-- disseminated for each Simple Instrument as the Settlement Price is calculated for the Futures
-- Instrument

miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message = {}

-- Size: Settlement Price Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.size

-- Display: Settlement Price Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settlement Price Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_date.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price9S
  index, settlement_price = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price Type: Alphanumeric
  index, settlement_price_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type.dissect(buffer, index, packet, parent)

  -- Settlement Price Type Calc Method: Alphanumeric
  index, settlement_price_type_calc_method = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settlement Price Update Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.settlement_price_update_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Anticipated Opening Price Message: used to publish Anticipated Opening Price Messages for each
-- Simple Instrument and Complex Instrument before the start of trading

miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message = {}

-- Size: Anticipated Opening Price Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.size

-- Display: Anticipated Opening Price Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Anticipated Opening Price Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Anticipated Opening Price: Price9S
  index, anticipated_opening_price = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price.dissect(buffer, index, packet, parent)

  -- Opening Match Quantity: BinaryU
  index, opening_match_quantity = miax_onyxfutures_depthofmarket_mach_v1_0_b.opening_match_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Anticipated Opening Price Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.anticipated_opening_price_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Trading Status Notification Message: Used to notify firms of changes to the trading
-- status of a particular Simple or Complex instrument

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message = {}

-- Size: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.size

-- Display: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading Status: BinaryU
  index, trading_status = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_status.dissect(buffer, index, packet, parent)

  -- Market State: BinaryU
  index, market_state = miax_onyxfutures_depthofmarket_mach_v1_0_b.market_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Trading Status Notification Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_trading_status_notification_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System State Message

miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message = {}

-- Size: System State Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.size

-- Display: System State Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System State Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Dom Version: Alphanumeric
  index, dom_version = miax_onyxfutures_depthofmarket_mach_v1_0_b.dom_version.dissect(buffer, index, packet, parent)

  -- Session Id: BinaryU
  index, session_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_id.dissect(buffer, index, packet, parent)

  -- System Status: Alphanumeric
  index, system_status = miax_onyxfutures_depthofmarket_mach_v1_0_b.system_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System State Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.system_state_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Leg: Complex Strategy Number of Legs

miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg = {}

-- Size: Instrument Leg
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.size

-- Display: Instrument Leg
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Leg
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.fields = function(buffer, offset, packet, parent, instrument_leg_index)
  local index = offset

  -- Implicit Instrument Leg Index
  if instrument_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_leg_index, instrument_leg_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio: BinaryS
  index, leg_ratio = miax_onyxfutures_depthofmarket_mach_v1_0_b.leg_ratio.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: BinaryU
  index, maturity_month_year = miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_8.size
  end

  return index
end

-- Dissect: Instrument Leg
miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.dissect = function(buffer, offset, packet, parent, instrument_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.instrument_leg, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.fields(buffer, offset, packet, parent, instrument_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.fields(buffer, offset, packet, parent, instrument_leg_index)
  end
end

-- ***********************************************************************
-- Complex Instrument Definition Message: Used to disseminate all Complex Instruments traded on MIAX
-- Futures Onyx for the current trading session

miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message = {}

-- Calculate size of: Complex Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.size

  index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.size

  -- Calculate field size from count
  local instrument_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + instrument_leg_count * 20

  return index
end

-- Display: Complex Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying Asset Type: Alphanumeric
  index, underlying_asset_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.dissect(buffer, index, packet, parent)

  -- Underlying Asset: Alphanumeric
  index, underlying_asset = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.dissect(buffer, index, packet, parent)

  -- Product Group Code: Alphanumeric
  index, product_group_code = miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.dissect(buffer, index, packet, parent)

  -- Spread Type: Alphanumeric
  index, spread_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.spread_type.dissect(buffer, index, packet, parent)

  -- Exchange: Alphanumeric
  index, exchange = miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.dissect(buffer, index, packet, parent)

  -- Instrument Id Source: Alphanumeric
  index, instrument_id_source = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.dissect(buffer, index, packet, parent)

  -- Settlement Currency: Alphanumeric
  index, settlement_currency = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: Alphanumeric
  index, match_algorithm = miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.dissect(buffer, index, packet, parent)

  -- Minimum Size: BinaryU
  index, minimum_size = miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.dissect(buffer, index, packet, parent)

  -- Maximum Size: BinaryU
  index, maximum_size = miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.dissect(buffer, index, packet, parent)

  -- Tick: Price9S
  index, tick = miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: Alphanumeric
  index, unit_of_measure = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Quantity: BinaryU
  index, unit_of_measure_quantity = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation Type: Alphanumeric
  index, trading_collar_variation_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation: Price9S
  index, trading_collar_variation = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.size
  end

  -- Number Of Legs: BinaryU
  index, number_of_legs = miax_onyxfutures_depthofmarket_mach_v1_0_b.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Instrument Leg
  for instrument_leg_index = 1, number_of_legs do
    index, instrument_leg = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_leg.dissect(buffer, index, packet, parent, instrument_leg_index)
  end

  return index
end

-- Dissect: Complex Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.complex_instrument_definition_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Instrument Definition Message: used to disseminate all Simple Instruments traded on MIAX
-- FuturesOnyx for the current trading session

miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message = {}

-- Size: Simple Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.size

-- Display: Simple Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: NanoTime
  index, timestamp = miax_onyxfutures_depthofmarket_mach_v1_0_b.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: BinaryU
  index, instrument_id = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying Asset Type: Alphanumeric
  index, underlying_asset_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset_type.dissect(buffer, index, packet, parent)

  -- Underlying Asset: Alphanumeric
  index, underlying_asset = miax_onyxfutures_depthofmarket_mach_v1_0_b.underlying_asset.dissect(buffer, index, packet, parent)

  -- Product Group Code: Alphanumeric
  index, product_group_code = miax_onyxfutures_depthofmarket_mach_v1_0_b.product_group_code.dissect(buffer, index, packet, parent)

  -- Exchange: Alphanumeric
  index, exchange = miax_onyxfutures_depthofmarket_mach_v1_0_b.exchange.dissect(buffer, index, packet, parent)

  -- Instrument Id Source: Alphanumeric
  index, instrument_id_source = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_id_source.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alphanumeric
  index, instrument_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: BinaryU
  index, maturity_month_year = miax_onyxfutures_depthofmarket_mach_v1_0_b.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = miax_onyxfutures_depthofmarket_mach_v1_0_b.currency.dissect(buffer, index, packet, parent)

  -- Settlement Currency: Alphanumeric
  index, settlement_currency = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_currency.dissect(buffer, index, packet, parent)

  -- Match Algorithm: Alphanumeric
  index, match_algorithm = miax_onyxfutures_depthofmarket_mach_v1_0_b.match_algorithm.dissect(buffer, index, packet, parent)

  -- Minimum Size: BinaryU
  index, minimum_size = miax_onyxfutures_depthofmarket_mach_v1_0_b.minimum_size.dissect(buffer, index, packet, parent)

  -- Maximum Size: BinaryU
  index, maximum_size = miax_onyxfutures_depthofmarket_mach_v1_0_b.maximum_size.dissect(buffer, index, packet, parent)

  -- Tick: Price9S
  index, tick = miax_onyxfutures_depthofmarket_mach_v1_0_b.tick.dissect(buffer, index, packet, parent)

  -- Unit Of Measure: Alphanumeric
  index, unit_of_measure = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure.dissect(buffer, index, packet, parent)

  -- Unit Of Measure Quantity: BinaryU
  index, unit_of_measure_quantity = miax_onyxfutures_depthofmarket_mach_v1_0_b.unit_of_measure_quantity.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price9S
  index, settlement_price = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Price Type Calc Method: Alphanumeric
  index, settlement_price_type_calc_method = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_type_calc_method.dissect(buffer, index, packet, parent)

  -- Total Volume: BinaryU
  index, total_volume = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume.dissect(buffer, index, packet, parent)

  -- Open Interest Quantity: BinaryU
  index, open_interest_quantity = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_quantity.dissect(buffer, index, packet, parent)

  -- High Limit Price: Price9S
  index, high_limit_price = miax_onyxfutures_depthofmarket_mach_v1_0_b.high_limit_price.dissect(buffer, index, packet, parent)

  -- Low Limit Price: Price9S
  index, low_limit_price = miax_onyxfutures_depthofmarket_mach_v1_0_b.low_limit_price.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation Type: Alphanumeric
  index, trading_collar_variation_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation_type.dissect(buffer, index, packet, parent)

  -- Trading Collar Variation: Price9S
  index, trading_collar_variation = miax_onyxfutures_depthofmarket_mach_v1_0_b.trading_collar_variation.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_onyxfutures_depthofmarket_mach_v1_0_b.reserved_16.size
  end

  return index
end

-- Dissect: Simple Instrument Definition Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.simple_instrument_definition_message, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: Branch

miax_onyxfutures_depthofmarket_mach_v1_0_b.data = {}

-- Dispatch: Data
miax_onyxfutures_depthofmarket_mach_v1_0_b.data.dispatch = {
  [1] = miax_onyxfutures_depthofmarket_mach_v1_0_b.simple_instrument_definition_message.dissect,
  [2] = miax_onyxfutures_depthofmarket_mach_v1_0_b.complex_instrument_definition_message.dissect,
  [3] = miax_onyxfutures_depthofmarket_mach_v1_0_b.system_state_message.dissect,
  [4] = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_trading_status_notification_message.dissect,
  [5] = miax_onyxfutures_depthofmarket_mach_v1_0_b.anticipated_opening_price_message.dissect,
  [6] = miax_onyxfutures_depthofmarket_mach_v1_0_b.settlement_price_update_message.dissect,
  [7] = miax_onyxfutures_depthofmarket_mach_v1_0_b.open_interest_update_message.dissect,
  [8] = miax_onyxfutures_depthofmarket_mach_v1_0_b.total_volume_update_message.dissect,
  [9] = miax_onyxfutures_depthofmarket_mach_v1_0_b.instrument_clear_message.dissect,
  [10] = miax_onyxfutures_depthofmarket_mach_v1_0_b.add_order_message.dissect,
  [11] = miax_onyxfutures_depthofmarket_mach_v1_0_b.modify_order_message.dissect,
  [12] = miax_onyxfutures_depthofmarket_mach_v1_0_b.delete_order_message.dissect,
  [13] = miax_onyxfutures_depthofmarket_mach_v1_0_b.order_execution_message.dissect,
  [14] = miax_onyxfutures_depthofmarket_mach_v1_0_b.trade_cancel_message.dissect,
}

-- Dissect: Data
miax_onyxfutures_depthofmarket_mach_v1_0_b.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_onyxfutures_depthofmarket_mach_v1_0_b.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Application Message

miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message = {}

-- Read runtime size of: Application Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 4, 2):le_uint()

  return packet_length - 12
end

-- Display: Application Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 14 values
  index, message_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 14 branches
  index = miax_onyxfutures_depthofmarket_mach_v1_0_b.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local size_of_application_message = miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.size(buffer, offset)
  local index = offset + size_of_application_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.application_message, buffer(offset, 0))
    local current = miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.fields(buffer, offset, packet, parent, size_of_application_message)
    tree.set_len(parent, size_of_application_message)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.fields(buffer, offset, packet, parent, size_of_application_message)

    return index
  end
end

-- ***********************************************************************
-- Payload: Branch

miax_onyxfutures_depthofmarket_mach_v1_0_b.payload = {}

-- Dispatch: Payload
miax_onyxfutures_depthofmarket_mach_v1_0_b.payload.dispatch = {
  [3] = miax_onyxfutures_depthofmarket_mach_v1_0_b.application_message.dissect,
  [0] = miax_onyxfutures_depthofmarket_mach_v1_0_b.heartbeat.dissect,
  [1] = miax_onyxfutures_depthofmarket_mach_v1_0_b.start_of_session.dissect,
  [2] = miax_onyxfutures_depthofmarket_mach_v1_0_b.end_of_session.dissect,
}

-- Dissect: Payload
miax_onyxfutures_depthofmarket_mach_v1_0_b.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_onyxfutures_depthofmarket_mach_v1_0_b.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Mach Packet Header: Mach packet header (12 bytes)

miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header = {}

-- Size: Mach Packet Header
miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.size =
  miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.size + 
  miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.size

-- Display: Mach Packet Header
miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_onyxfutures_depthofmarket_mach_v1_0_b.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_onyxfutures_depthofmarket_mach_v1_0_b.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_onyxfutures_depthofmarket_mach_v1_0_b.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mach Message

miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message = {}

-- Display: Mach Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_onyxfutures_depthofmarket_mach_v1_0_b.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet

miax_onyxfutures_depthofmarket_mach_v1_0_b.packet = {}

-- Verify required size of Udp packet
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_packet_header.size
end

-- Dissect Packet
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Mach Message
  local end_of_payload = buffer:len()

  -- Mach Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 8 + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_onyxfutures_depthofmarket_mach_v1_0_b.mach_message.dissect(buffer, index, packet, parent, packet_length)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.init()
end

-- Dissector for Miax OnyxFutures DepthOfMarket Mach 1.0.b
function omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_onyxfutures_depthofmarket_mach_v1_0_b, buffer(), omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.description, "("..buffer:len().." Bytes)")
  return miax_onyxfutures_depthofmarket_mach_v1_0_b.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
miax_onyxfutures_depthofmarket_mach_v1_0_b.packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local packet_type = buffer(10, 1):uint()

  -- Application Message
  if packet_type == 3 then
    return true
  end

  -- Heartbeat
  if packet_type == 0 then
    return true
  end

  -- Start Of Session
  if packet_type == 1 then
    return true
  end

  -- End Of Session
  if packet_type == 2 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax OnyxFutures DepthOfMarket Mach 1.0.b (Udp)
local function omi_miax_onyxfutures_depthofmarket_mach_v1_0_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_onyxfutures_depthofmarket_mach_v1_0_b.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not miax_onyxfutures_depthofmarket_mach_v1_0_b.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_onyxfutures_depthofmarket_mach_v1_0_b
  omi_miax_onyxfutures_depthofmarket_mach_v1_0_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax OnyxFutures DepthOfMarket Mach 1.0.b
omi_miax_onyxfutures_depthofmarket_mach_v1_0_b:register_heuristic("udp", omi_miax_onyxfutures_depthofmarket_mach_v1_0_b_udp_heuristic)

-- Register Miax OnyxFutures DepthOfMarket Mach 1.0.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_onyxfutures_depthofmarket_mach_v1_0_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.0.b
--   Date: Tuesday, March 25, 2025
--   Specification: onyx dom feed v1.0b.pdf
--   Specification: onyx_miax_mach_protocol_v1.0.pdf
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
