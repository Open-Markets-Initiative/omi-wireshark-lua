-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Asx AsxDerivatives T24 Itch 1.14 Protocol
local omi_asx_asxderivatives_t24_itch_v1_14 = Proto("Omi.Asx.AsxDerivatives.T24.Itch.v1.14", "Asx AsxDerivatives T24 Itch 1.14")

-- Protocol table
local asx_asxderivatives_t24_itch_v1_14 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Asx AsxDerivatives T24 Itch 1.14 Fields
omi_asx_asxderivatives_t24_itch_v1_14.fields.activated = ProtoField.new("Activated", "asx.asxderivatives.t24.itch.v1.14.activated", ftypes.STRING, nil, nil, nil, "For single session options only, “Y” indicates strike is active or is activated, “N” indicates strike is inactive or is deactivated.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.all_fields = ProtoField.new("All Fields", "asx.asxderivatives.t24.itch.v1.14.allfields", ftypes.UINT8, nil, base.DEC, 0xC0)
omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_lower_price = ProtoField.new("Aot Lower Price", "asx.asxderivatives.t24.itch.v1.14.aotlowerprice", ftypes.INT32, nil, nil, nil, "Lower range of the AOT.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_price = ProtoField.new("Aot Price", "asx.asxderivatives.t24.itch.v1.14.aotprice", ftypes.INT32, nil, nil, nil, "Anomalous Order Threshold price (AOT).")
omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_upper_price = ProtoField.new("Aot Upper Price", "asx.asxderivatives.t24.itch.v1.14.aotupperprice", ftypes.INT32, nil, nil, nil, "Upper range of the AOT.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.best_ask_price = ProtoField.new("Best Ask Price", "asx.asxderivatives.t24.itch.v1.14.bestaskprice", ftypes.INT32, nil, nil, nil, "Best Ask Price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.best_ask_quantity = ProtoField.new("Best Ask Quantity", "asx.asxderivatives.t24.itch.v1.14.bestaskquantity", ftypes.UINT32, nil, nil, nil, "Best Ask Volume.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.best_bid_price = ProtoField.new("Best Bid Price", "asx.asxderivatives.t24.itch.v1.14.bestbidprice", ftypes.INT32, nil, nil, nil, "Best Bid Price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.best_bid_quantity = ProtoField.new("Best Bid Quantity", "asx.asxderivatives.t24.itch.v1.14.bestbidquantity", ftypes.UINT32, nil, nil, nil, "Best Bid Volume.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.buyer_contract_number = ProtoField.new("Buyer Contract Number", "asx.asxderivatives.t24.itch.v1.14.buyercontractnumber", ftypes.UINT32, nil, nil, nil, "Buyer Contract Number Field Element Identifier.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.buyer_order_number = ProtoField.new("Buyer Order Number", "asx.asxderivatives.t24.itch.v1.14.buyerordernumber", ftypes.UINT64, nil, nil, nil, "Buyer’s Reference number of order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.buyer_quantity_remaining = ProtoField.new("Buyer Quantity Remaining", "asx.asxderivatives.t24.itch.v1.14.buyerquantityremaining", ftypes.UINT32, nil, nil, nil, "Volume remaining on Order after matching, if 0 order has traded out and should be deleted.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.buying_order_number = ProtoField.new("Buying Order Number", "asx.asxderivatives.t24.itch.v1.14.buyingordernumber", ftypes.UINT64, nil, nil, nil, "Buyer’s Reference number of order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_legs = ProtoField.new("Contract Legs", "asx.asxderivatives.t24.itch.v1.14.contractlegs", ftypes.STRING)
omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_number = ProtoField.new("Contract Number", "asx.asxderivatives.t24.itch.v1.14.contractnumber", ftypes.UINT32, nil, nil, nil, "Contract Number Field Element Identifier")
omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_type = ProtoField.new("Contract Type", "asx.asxderivatives.t24.itch.v1.14.contracttype", ftypes.STRING, nil, nil, nil, "Indicates the type of contract.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.coupon_rate = ProtoField.new("Coupon Rate", "asx.asxderivatives.t24.itch.v1.14.couponrate", ftypes.DOUBLE, nil, nil, nil, "Implied 2 decimal value indicating the coupon rate for bonds, e.g. 1234=12.34%, Financial Type is “X” only")
omi_asx_asxderivatives_t24_itch_v1_14.fields.cumulative_volume = ProtoField.new("Cumulative Volume", "asx.asxderivatives.t24.itch.v1.14.cumulativevolume", ftypes.UINT32, nil, nil, nil, "Volume traded or cleared for the specified VOI trade date.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.currency = ProtoField.new("Currency", "asx.asxderivatives.t24.itch.v1.14.currency", ftypes.STRING, nil, nil, nil, "Currency of contract")
omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_number = ProtoField.new("Custom Market Order Number", "asx.asxderivatives.t24.itch.v1.14.custommarketordernumber", ftypes.UINT64, nil, nil, nil, "Custom Market Order Reference number of order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_quantity_remaining = ProtoField.new("Custom Market Quantity Remaining", "asx.asxderivatives.t24.itch.v1.14.custommarketquantityremaining", ftypes.UINT32, nil, nil, nil, "Volume remaining on custom market order after matching. If zero, custom market order has traded out and should be deleted.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.equilibrium_price = ProtoField.new("Equilibrium Price", "asx.asxderivatives.t24.itch.v1.14.equilibriumprice", ftypes.INT32, nil, nil, nil, "Price at which matching will occur.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_lower_price = ProtoField.new("Etr Lower Price", "asx.asxderivatives.t24.itch.v1.14.etrlowerprice", ftypes.INT32, nil, nil, nil, "Lower range of the ETR.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_price = ProtoField.new("Etr Price", "asx.asxderivatives.t24.itch.v1.14.etrprice", ftypes.INT32, nil, nil, nil, "Extreme Trade Range price (ETR); if zero, MIR is not enforced.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_upper_price = ProtoField.new("Etr Upper Price", "asx.asxderivatives.t24.itch.v1.14.etrupperprice", ftypes.INT32, nil, nil, nil, "Upper range of the ETR.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.event_code = ProtoField.new("Event Code", "asx.asxderivatives.t24.itch.v1.14.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Code Explanation below")
omi_asx_asxderivatives_t24_itch_v1_14.fields.exchange = ProtoField.new("Exchange", "asx.asxderivatives.t24.itch.v1.14.exchange", ftypes.STRING, nil, nil, nil, "Denotes the exchange identifier of the contract")
omi_asx_asxderivatives_t24_itch_v1_14.fields.executed_quantity = ProtoField.new("Executed Quantity", "asx.asxderivatives.t24.itch.v1.14.executedquantity", ftypes.UINT32, nil, nil, nil, "Volume traded.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.expiry_month = ProtoField.new("Expiry Month", "asx.asxderivatives.t24.itch.v1.14.expirymonth", ftypes.UINT8, nil, nil, nil, "Month of expiry for Contract Types, zero otherwise")
omi_asx_asxderivatives_t24_itch_v1_14.fields.expiry_year = ProtoField.new("Expiry Year", "asx.asxderivatives.t24.itch.v1.14.expiryyear", ftypes.UINT16, nil, nil, nil, "Year of expiry (YYYY) for Contract Type “F”, zero otherwise")
omi_asx_asxderivatives_t24_itch_v1_14.fields.financial_type = ProtoField.new("Financial Type", "asx.asxderivatives.t24.itch.v1.14.financialtype", ftypes.STRING, nil, nil, nil, "Indicates the how to valuate a contract.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.first_leg_contract_number = ProtoField.new("First Leg Contract Number", "asx.asxderivatives.t24.itch.v1.14.firstlegcontractnumber", ftypes.UINT32, nil, nil, nil, "Underlying Contract Number Field Element Identifier of the first contract leg.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.highest_trade = ProtoField.new("Highest Trade", "asx.asxderivatives.t24.itch.v1.14.highesttrade", ftypes.INT32, nil, nil, nil, "Highest Traded Price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.highest_traded_price = ProtoField.new("Highest Traded Price", "asx.asxderivatives.t24.itch.v1.14.highesttradedprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Has Highest Traded Price Changed")
omi_asx_asxderivatives_t24_itch_v1_14.fields.instrument = ProtoField.new("Instrument", "asx.asxderivatives.t24.itch.v1.14.instrument", ftypes.STRING, nil, nil, nil, "Denotes the instrument identifier of the contract")
omi_asx_asxderivatives_t24_itch_v1_14.fields.last_trade = ProtoField.new("Last Trade", "asx.asxderivatives.t24.itch.v1.14.lasttrade", ftypes.INT32, nil, nil, nil, "Last Traded Price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.last_traded_price = ProtoField.new("Last Traded Price", "asx.asxderivatives.t24.itch.v1.14.lasttradedprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Has Last Traded Price Changed")
omi_asx_asxderivatives_t24_itch_v1_14.fields.last_traded_volume = ProtoField.new("Last Traded Volume", "asx.asxderivatives.t24.itch.v1.14.lasttradedvolume", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_asx_asxderivatives_t24_itch_v1_14.fields.last_trading_date = ProtoField.new("Last Trading Date", "asx.asxderivatives.t24.itch.v1.14.lasttradingdate", ftypes.UINT32, nil, nil, nil, "Last Trading Date and Time. Applicable to Contract Types “F” only, zero otherwise. Note where the time is defined, it is local time AEST or ADST depending if the expiry date is during AEST or ADST.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.last_volume = ProtoField.new("Last Volume", "asx.asxderivatives.t24.itch.v1.14.lastvolume", ftypes.UINT32, nil, nil, nil, "Last Traded Volume.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.legs = ProtoField.new("Legs", "asx.asxderivatives.t24.itch.v1.14.legs", ftypes.UINT8, nil, nil, nil, "Number of legs.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.lot_size_or_face_value = ProtoField.new("Lot Size Or Face Value", "asx.asxderivatives.t24.itch.v1.14.lotsizeorfacevalue", ftypes.UINT32, nil, nil, nil, "Size of each lot or face value of each lot")
omi_asx_asxderivatives_t24_itch_v1_14.fields.lowest_trade = ProtoField.new("Lowest Trade", "asx.asxderivatives.t24.itch.v1.14.lowesttrade", ftypes.INT32, nil, nil, nil, "Lowest Traded Price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.lowest_traded_price = ProtoField.new("Lowest Traded Price", "asx.asxderivatives.t24.itch.v1.14.lowesttradedprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Has Lowest Traded Price Changed")
omi_asx_asxderivatives_t24_itch_v1_14.fields.market_updates = ProtoField.new("Market Updates", "asx.asxderivatives.t24.itch.v1.14.marketupdates", ftypes.STRING, nil, nil, nil, "Bitwise flags indicating which fields have been adjusted")
omi_asx_asxderivatives_t24_itch_v1_14.fields.match_number = ProtoField.new("Match Number", "asx.asxderivatives.t24.itch.v1.14.matchnumber", ftypes.UINT32, nil, nil, nil, "Deal Number.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.maturity_value = ProtoField.new("Maturity Value", "asx.asxderivatives.t24.itch.v1.14.maturityvalue", ftypes.UINT8, nil, nil, nil, "Number of days or years to maturity for bills or bonds, Financial Type is “X” or “B”")
omi_asx_asxderivatives_t24_itch_v1_14.fields.message_count = ProtoField.new("Message Count", "asx.asxderivatives.t24.itch.v1.14.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_asx_asxderivatives_t24_itch_v1_14.fields.message_length = ProtoField.new("Message Length", "asx.asxderivatives.t24.itch.v1.14.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_asx_asxderivatives_t24_itch_v1_14.fields.message_type = ProtoField.new("Message Type", "asx.asxderivatives.t24.itch.v1.14.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_asx_asxderivatives_t24_itch_v1_14.fields.nanoseconds = ProtoField.new("Nanoseconds", "asx.asxderivatives.t24.itch.v1.14.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of the timestamp.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.open_interest = ProtoField.new("Open Interest", "asx.asxderivatives.t24.itch.v1.14.openinterest", ftypes.UINT32, nil, nil, nil, "Number of open contracts at end of day for the specified VOI trade date.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.opening_trade = ProtoField.new("Opening Trade", "asx.asxderivatives.t24.itch.v1.14.openingtrade", ftypes.INT32, nil, nil, nil, "Opening Traded Price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.opening_trade_price = ProtoField.new("Opening Trade Price", "asx.asxderivatives.t24.itch.v1.14.openingtradeprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Has Opening Trade Price Changed")
omi_asx_asxderivatives_t24_itch_v1_14.fields.option_type = ProtoField.new("Option Type", "asx.asxderivatives.t24.itch.v1.14.optiontype", ftypes.STRING, nil, nil, nil, "Indicates the type of option “P” – Put Option or “C” – Call Option.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_book_priority = ProtoField.new("Order Book Priority", "asx.asxderivatives.t24.itch.v1.14.orderbookpriority", ftypes.UINT32, nil, nil, nil, "Time priority within the order book.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_number = ProtoField.new("Order Number", "asx.asxderivatives.t24.itch.v1.14.ordernumber", ftypes.UINT64, nil, nil, nil, "Order number assigned by Matching Engine.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.payments_per_year = ProtoField.new("Payments Per Year", "asx.asxderivatives.t24.itch.v1.14.paymentsperyear", ftypes.UINT8, nil, nil, nil, "Number payments per year for bonds, Financial Type is “X” only")
omi_asx_asxderivatives_t24_itch_v1_14.fields.price = ProtoField.new("Price", "asx.asxderivatives.t24.itch.v1.14.price", ftypes.INT32, nil, nil, nil, "Price of the order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.price_decimal_position = ProtoField.new("Price Decimal Position", "asx.asxderivatives.t24.itch.v1.14.pricedecimalposition", ftypes.UINT8, nil, nil, nil, "Position of the decimal point in the price")
omi_asx_asxderivatives_t24_itch_v1_14.fields.price_fractional_denominator = ProtoField.new("Price Fractional Denominator", "asx.asxderivatives.t24.itch.v1.14.pricefractionaldenominator", ftypes.UINT32, nil, nil, nil, "Denominator of the fractional part")
omi_asx_asxderivatives_t24_itch_v1_14.fields.price_minimum_tick = ProtoField.new("Price Minimum Tick", "asx.asxderivatives.t24.itch.v1.14.priceminimumtick", ftypes.UINT16, nil, nil, nil, "Minimum tick size")
omi_asx_asxderivatives_t24_itch_v1_14.fields.primary_ratio = ProtoField.new("Primary Ratio", "asx.asxderivatives.t24.itch.v1.14.primaryratio", ftypes.UINT8, nil, nil, nil, "Ratio of the first contract leg.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.printable = ProtoField.new("Printable", "asx.asxderivatives.t24.itch.v1.14.printable", ftypes.STRING, nil, nil, nil, "Indicates if the execution should be reflected on time and sale displays: “N” = non-printable or “Y” = printable.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.prior_day_settlement = ProtoField.new("Prior Day Settlement", "asx.asxderivatives.t24.itch.v1.14.priordaysettlement", ftypes.INT32, nil, nil, nil, "Prior Day Settlement price")
omi_asx_asxderivatives_t24_itch_v1_14.fields.protocol_version = ProtoField.new("Protocol Version", "asx.asxderivatives.t24.itch.v1.14.protocolversion", ftypes.STRING, nil, nil, nil, "T24 identifies the ASX Trade24 Trading System")
omi_asx_asxderivatives_t24_itch_v1_14.fields.quantity = ProtoField.new("Quantity", "asx.asxderivatives.t24.itch.v1.14.quantity", ftypes.UINT32, nil, nil, nil, "Number of lots added to the book (all volume is visible).")
omi_asx_asxderivatives_t24_itch_v1_14.fields.quantity_remaining = ProtoField.new("Quantity Remaining", "asx.asxderivatives.t24.itch.v1.14.quantityremaining", ftypes.UINT32, nil, nil, nil, "Volume remaining on Order after matching, if 0, order has traded out and should be deleted.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.ratio = ProtoField.new("Ratio", "asx.asxderivatives.t24.itch.v1.14.ratio", ftypes.UINT16, nil, nil, nil, "Volume Ratio of this leg.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.second_utc = ProtoField.new("Second", "asx.asxderivatives.t24.itch.v1.14.second.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Second message will be disseminated for every second change where there is at least one payload message")
omi_asx_asxderivatives_t24_itch_v1_14.fields.second = ProtoField.new("Second", "asx.asxderivatives.t24.itch.v1.14.second", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Second message will be disseminated for every second change where there is at least one payload message")
omi_asx_asxderivatives_t24_itch_v1_14.fields.second_leg_contract_number = ProtoField.new("Second Leg Contract Number", "asx.asxderivatives.t24.itch.v1.14.secondlegcontractnumber", ftypes.UINT32, nil, nil, nil, "Underlying Contract Number Field Element Identifier of the second contract leg.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.secondary_ratio = ProtoField.new("Secondary Ratio", "asx.asxderivatives.t24.itch.v1.14.secondaryratio", ftypes.UINT8, nil, nil, nil, "Ratio of the second contract leg.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.seller_contract_number = ProtoField.new("Seller Contract Number", "asx.asxderivatives.t24.itch.v1.14.sellercontractnumber", ftypes.UINT32, nil, nil, nil, "Seller’s Contract Number Field Element Identifier.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.seller_quantity_remaining = ProtoField.new("Seller Quantity Remaining", "asx.asxderivatives.t24.itch.v1.14.sellerquantityremaining", ftypes.UINT32, nil, nil, nil, "Volume remaining on Order after matching, if 0 order has traded out and should be deleted.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.selling_order_number = ProtoField.new("Selling Order Number", "asx.asxderivatives.t24.itch.v1.14.sellingordernumber", ftypes.UINT64, nil, nil, nil, "Seller's Reference number of order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.sequence_number = ProtoField.new("Sequence Number", "asx.asxderivatives.t24.itch.v1.14.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_asx_asxderivatives_t24_itch_v1_14.fields.session = ProtoField.new("Session", "asx.asxderivatives.t24.itch.v1.14.session", ftypes.STRING)
omi_asx_asxderivatives_t24_itch_v1_14.fields.session_week = ProtoField.new("Session Week", "asx.asxderivatives.t24.itch.v1.14.sessionweek", ftypes.STRING, nil, nil, nil, "WW is the week of the year (week of 1st of January is week 1)")
omi_asx_asxderivatives_t24_itch_v1_14.fields.session_year = ProtoField.new("Session Year", "asx.asxderivatives.t24.itch.v1.14.sessionyear", ftypes.STRING, nil, nil, nil, "Year in format YY")
omi_asx_asxderivatives_t24_itch_v1_14.fields.settlement_price = ProtoField.new("Settlement Price", "asx.asxderivatives.t24.itch.v1.14.settlementprice", ftypes.INT32, nil, nil, nil, "Settlement Price as indicated by Settlement Type.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.settlement_type = ProtoField.new("Settlement Type", "asx.asxderivatives.t24.itch.v1.14.settlementtype", ftypes.STRING, nil, nil, nil, "Settlement Type.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.side = ProtoField.new("Side", "asx.asxderivatives.t24.itch.v1.14.side", ftypes.STRING, nil, nil, nil, "Type of order: “B” – Buy Order, “S” – Sell Order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.side_of_buyer = ProtoField.new("Side Of Buyer", "asx.asxderivatives.t24.itch.v1.14.sideofbuyer", ftypes.STRING, nil, nil, nil, "Side of order: “B” – Buy Order, “S” – Sell Order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.side_of_seller = ProtoField.new("Side Of Seller", "asx.asxderivatives.t24.itch.v1.14.sideofseller", ftypes.STRING, nil, nil, nil, "Side of order: “B” – Buy Order, “S” – Sell Order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.source_id = ProtoField.new("Source Id", "asx.asxderivatives.t24.itch.v1.14.sourceid", ftypes.STRING, nil, nil, nil, "Indicates source of message.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.spread_trade_price = ProtoField.new("Spread Trade Price", "asx.asxderivatives.t24.itch.v1.14.spreadtradeprice", ftypes.INT32, nil, nil, nil, "If a spread-to-spread trade, this will be set to the spread price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.strike = ProtoField.new("Strike", "asx.asxderivatives.t24.itch.v1.14.strike", ftypes.UINT32, nil, nil, nil, "Strike price of contract.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.strike_price_decimal_position = ProtoField.new("Strike Price Decimal Position", "asx.asxderivatives.t24.itch.v1.14.strikepricedecimalposition", ftypes.UINT8, nil, nil, nil, "Position of the decimal point in the price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.strike_price_fractional_denominator = ProtoField.new("Strike Price Fractional Denominator", "asx.asxderivatives.t24.itch.v1.14.strikepricefractionaldenominator", ftypes.UINT32, nil, nil, nil, "Denominator of the fractional part.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.strike_price_minimum_tick = ProtoField.new("Strike Price Minimum Tick", "asx.asxderivatives.t24.itch.v1.14.strikepriceminimumtick", ftypes.UINT16, nil, nil, nil, "Minimum tick size for the Strike Price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.text_message = ProtoField.new("Text Message", "asx.asxderivatives.t24.itch.v1.14.textmessage", ftypes.STRING, nil, nil, nil, "Text message.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.total_traded_volume = ProtoField.new("Total Traded Volume", "asx.asxderivatives.t24.itch.v1.14.totaltradedvolume", ftypes.UINT32, nil, nil, nil, "Total Traded Volume.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.total_traded_volume_and_total_trades = ProtoField.new("Total Traded Volume and Total Trades", "asx.asxderivatives.t24.itch.v1.14.totaltradedvolumeandtotaltrades", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Has Total Traded Volume and Total Trades Changed")
omi_asx_asxderivatives_t24_itch_v1_14.fields.total_trades = ProtoField.new("Total Trades", "asx.asxderivatives.t24.itch.v1.14.totaltrades", ftypes.UINT32, nil, nil, nil, "Total Number of Trades.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_date = ProtoField.new("Trade Date", "asx.asxderivatives.t24.itch.v1.14.tradedate", ftypes.UINT16, nil, nil, nil, "Trade Date of event as applicable, if Event Code is “P” or “R”, applies to all active trade dates.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_price = ProtoField.new("Trade Price", "asx.asxderivatives.t24.itch.v1.14.tradeprice", ftypes.INT32, nil, nil, nil, "Price of Trade.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_side_of_leg = ProtoField.new("Trade Side Of Leg", "asx.asxderivatives.t24.itch.v1.14.tradesideofleg", ftypes.STRING, nil, nil, nil, "‘B’ – Order Leg is Buyer, ‘S’ – Order Leg is Seller.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_side_of_non_custom_order = ProtoField.new("Trade Side Of Non Custom Order", "asx.asxderivatives.t24.itch.v1.14.tradesideofnoncustomorder", ftypes.STRING, nil, nil, nil, "Side of non-custom order: “B” – is the Buyer, “S” – is the Seller.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_type = ProtoField.new("Trade Type", "asx.asxderivatives.t24.itch.v1.14.tradetype", ftypes.STRING, nil, nil, nil, "Trade Type Explanation.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.traded_contract_number = ProtoField.new("Traded Contract Number", "asx.asxderivatives.t24.itch.v1.14.tradedcontractnumber", ftypes.UINT32, nil, nil, nil, "Contract Number Field Element Identifier of the underlying Order Book Traded.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trading_service = ProtoField.new("Trading Service", "asx.asxderivatives.t24.itch.v1.14.tradingservice", ftypes.STRING, nil, nil, nil, "A Trading Service session number from 001-999")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trading_status = ProtoField.new("Trading Status", "asx.asxderivatives.t24.itch.v1.14.tradingstatus", ftypes.STRING, nil, nil, nil, "Indicates the current session state for the contract.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.underlying_contract_number = ProtoField.new("Underlying Contract Number", "asx.asxderivatives.t24.itch.v1.14.underlyingcontractnumber", ftypes.UINT32, nil, nil, nil, "Underlying Future Contract Number (zero if Contract Type “E”).")
omi_asx_asxderivatives_t24_itch_v1_14.fields.voi_trade_date = ProtoField.new("Voi Trade Date", "asx.asxderivatives.t24.itch.v1.14.voitradedate", ftypes.UINT16, nil, nil, nil, "Trade date to which the VOI information applies.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.volatility = ProtoField.new("Volatility", "asx.asxderivatives.t24.itch.v1.14.volatility", ftypes.DOUBLE, nil, nil, nil, "Implied 3 decimal volatility for an option, i.e. 12345 is 12.345%.")

-- Asx AsxDerivatives T24 Itch 1.14 Framing
omi_asx_asxderivatives_t24_itch_v1_14.fields.message = ProtoField.new("Message", "asx.asxderivatives.t24.itch.v1.14.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_asx_asxderivatives_t24_itch_v1_14.fields.message_header = ProtoField.new("Message Header", "asx.asxderivatives.t24.itch.v1.14.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_asx_asxderivatives_t24_itch_v1_14.fields.packet = ProtoField.new("Packet", "asx.asxderivatives.t24.itch.v1.14.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_asx_asxderivatives_t24_itch_v1_14.fields.packet_header = ProtoField.new("Packet Header", "asx.asxderivatives.t24.itch.v1.14.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Asx AsxDerivatives T24 1.14 Application Messages
omi_asx_asxderivatives_t24_itch_v1_14.fields.ad_hoc_text_message = ProtoField.new("Ad Hoc Text Message", "asx.asxderivatives.t24.itch.v1.14.adhoctextmessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 disseminates text messages to inform the market of ad hoc events.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.anomalous_order_threshold_publish_message = ProtoField.new("Anomalous Order Threshold Publish Message", "asx.asxderivatives.t24.itch.v1.14.anomalousorderthresholdpublishmessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 reports this message to inform the market of setting, zeroing or adjusting the Extreme Trade Range price (ETR), the Anomalous Order Threshold price (AOT) and the associated ranges for a contract that requires Market Integrity Rules enforcement.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_executed_message = ProtoField.new("Custom Market Executed Message", "asx.asxderivatives.t24.itch.v1.14.custommarketexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever the open leg of a resting custom market order is traded in whole or in part.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_added_message = ProtoField.new("Custom Market Order Added Message", "asx.asxderivatives.t24.itch.v1.14.custommarketorderaddedmessage", ftypes.STRING, nil, nil, nil, "Any resting Custom Market Order that trades will be reported using the Custom Market Executed or Custom Market Trade message.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_deleted_message = ProtoField.new("Custom Market Order Deleted Message", "asx.asxderivatives.t24.itch.v1.14.custommarketorderdeletedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the custom market book is cancelled by the owner, expired, cancelled by the exchange or purged. All remaining volume is no longer accessible so the order must be removed from the book. A Custom Market Order Deleted message is not sent when an order has traded out.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_replaced_message = ProtoField.new("Custom Market Order Replaced Message", "asx.asxderivatives.t24.itch.v1.14.custommarketorderreplacedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the custom market book has been modified for volume. Custom market order modification messages always include the Order Number of the Custom Market Order Added to which the update applies. To determine the current display volume for an order, subscribers must replace the original volume stated in the Custom Market Order Added message with the quantity stated in the Custom Market Order Replaced message of the same order number.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_trade_message = ProtoField.new("Custom Market Trade Message", "asx.asxderivatives.t24.itch.v1.14.custommarkettrademessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever a resting custom market order is matched with a resting non-custom market order executed in whole or in part at a price that could be different from the initial display price(s) such as spreading orders. Since the execution price could be different than the display price of the original Order Added, a trade price field is included within the execution message.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.equilibrium_price_auction_info_message = ProtoField.new("Equilibrium Price Auction Info Message", "asx.asxderivatives.t24.itch.v1.14.equilibriumpriceauctioninfomessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 disseminates equilibrium prices during a price discovery period. As orders are added, modified, cancelled or deleted a message will be reported informing the market the potential opening price.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.future_symbol_directory_message = ProtoField.new("Future Symbol Directory Message", "asx.asxderivatives.t24.itch.v1.14.futuresymboldirectorymessage", ftypes.STRING, nil, nil, nil, "As each product moves to the new Trade Date, ASX Trade24 will disseminate the future symbol messages defining the available futures, CFDs and Share Future contracts for each instrument. The action of disseminating this message will automatically imply the contract is in a “Pending” session state.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.implied_order_added_message = ProtoField.new("Implied Order Added Message", "asx.asxderivatives.t24.itch.v1.14.impliedorderaddedmessage", ftypes.STRING, nil, nil, nil, "This message is the same format as the Order Added message, except the nature of this order is it has an implied price, implied volume and a priority that is derived from two or more spreadable “real” orders.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.implied_order_deleted_message = ProtoField.new("Implied Order Deleted Message", "asx.asxderivatives.t24.itch.v1.14.impliedorderdeletedmessage", ftypes.STRING, nil, nil, nil, "This message is the same format as the Order Deleted message, except this deletion refers to an implied order. When received, any implied volume is no longer accessible so the “implied” order of the indicated side must be removed from the book.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.implied_order_replaced_message = ProtoField.new("Implied Order Replaced Message", "asx.asxderivatives.t24.itch.v1.14.impliedorderreplacedmessage", ftypes.STRING, nil, nil, nil, "This message is the same format as the Order Replaced message, except this replacement refers to an implied order and is sent whenever the implied pricing or volume has changed due to a price or volume movement of “real” orders for a side of a single contract number.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.market_settlement_message = ProtoField.new("Market Settlement Message", "asx.asxderivatives.t24.itch.v1.14.marketsettlementmessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 disseminates settlement prices for all future and option contracts in two instalments, an interim and then a final. When the contract moves to the next trade date, the Future Symbol Directory or Option Symbol Directory message will reflect the final settlement price reported from the previous trade date in the prior day settlement field.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.open_high_low_last_trade_adjustment_message = ProtoField.new("Open High Low Last Trade Adjustment Message", "asx.asxderivatives.t24.itch.v1.14.openhighlowlasttradeadjustmentmessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 disseminates market trade price adjustments where the exchange operator modifies the open, high, low, last, last volume, total traded volume or total number of trades (usually due to a trade cancellation) or the product resets the open, high, low, last, last volume when it moves to the next session within the trade date. Each price is re-distributed with the Market Updates bitwise flags indicating which fields have been adjusted. This message is also issued during a snapshot download to enable the requestor to generate an up-to-date market image without having to regenerate from previous trades and market trade adjustment messages.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.option_symbol_directory_message = ProtoField.new("Option Symbol Directory Message", "asx.asxderivatives.t24.itch.v1.14.optionsymboldirectorymessage", ftypes.STRING, nil, nil, nil, "As each product moves to the new Trade Date, ASX Trade24 will disseminate the option symbol messages defining all the available options contracts. For Single Session Options only, the exchange can activate or de-activate option symbols during the course of trading by issuing Order Book State messages for affected option contracts. If an option symbol is not active (Activated field is ‘N’) or is de-activated (Trading Status is “I”), reference to that option contract should be removed from the list of actively traded contracts. If an option symbol is active (Activated field is ‘Y’) or is activated (Trading Status is “A”), reference to that option contract should be added to the list of actively traded contracts.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_added_message = ProtoField.new("Order Added Message", "asx.asxderivatives.t24.itch.v1.14.orderaddedmessage", ftypes.STRING, nil, nil, nil, "An Order Added message indicates a new order has been accepted by the ASX Trade24 system and was added to the order book. All orders in ASX Trade24 are anonymous and one “Add” type is supported for “real” orders that are not custom market orders. The message is referenced by an Order Number assigned by ASX Trade24 and is unique for the life of the order.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_book_state_message = ProtoField.new("Order Book State Message", "asx.asxderivatives.t24.itch.v1.14.orderbookstatemessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 uses this message to indicate the current session state of a contract to the market.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "asx.asxderivatives.t24.itch.v1.14.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the book is cancelled by the owner, expired, cancelled by the exchange, purged or volume cancelled. All remaining volume is no longer accessible so the order must be removed from the book.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_executed_message = ProtoField.new("Order Executed Message", "asx.asxderivatives.t24.itch.v1.14.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever a resting order of the book is executed in whole or in part where the price and contract number of the order and trade are the same. It is possible to receive several Order Executed messages for the same order reference number if that order is executed in several parts.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "asx.asxderivatives.t24.itch.v1.14.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever two resting orders of the same contract are executed. This can occur in two circumstances: During levelling in whole or in part at a price that could be different from one or both resting order prices.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "asx.asxderivatives.t24.itch.v1.14.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the book has been modified for price or volume where the priority changes. Even though the side and contract number cannot be changed, these fields are included in the message to provide fast look-up.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.order_volume_cancelled_message = ProtoField.new("Order Volume Cancelled Message", "asx.asxderivatives.t24.itch.v1.14.ordervolumecancelledmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order in the book is modified as a result of a partial cancellation of volume. The difference between this message and the Order Replaced is an Order Replaced will always show a change of order book priority in regards to the order’s position in the queue. An Order Volume Cancelled message is not sent when an order has partially traded.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.request_for_quote_message = ProtoField.new("Request For Quote Message", "asx.asxderivatives.t24.itch.v1.14.requestforquotemessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 disseminates anonymous non-custom RFQs from the market.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.spread_executed_message = ProtoField.new("Spread Executed Message", "asx.asxderivatives.t24.itch.v1.14.spreadexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever the open leg of a resting spread order is traded in whole or in part where the price and the contract number will be different than the traded contract number. It is possible to receive several Spread Executed messages for the same order number if that order is executed in several parts.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.spread_symbol_directory_message = ProtoField.new("Spread Symbol Directory Message", "asx.asxderivatives.t24.itch.v1.14.spreadsymboldirectorymessage", ftypes.STRING, nil, nil, nil, "As each product moves to the new Trade Date, ASX Trade24 will disseminate the spread symbol messages defining the available calendar spread and inter-spread contracts. For contracts that are inter-spreads, the underlying legs are in the same Trade Date.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.system_event_message = ProtoField.new("System Event Message", "asx.asxderivatives.t24.itch.v1.14.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message is used to signal a market or trading period event.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.time_message = ProtoField.new("Time Message", "asx.asxderivatives.t24.itch.v1.14.timemessage", ftypes.STRING, nil, nil, nil, "The server will, on each packet multicast, transmit this message for every second for which at least one application message is generated")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_cancellation_message = ProtoField.new("Trade Cancellation Message", "asx.asxderivatives.t24.itch.v1.14.tradecancellationmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever a trade is cancelled by exchange operations. This message does not affect any resting orders and is more for Information purposes. Adjustments to the Open, High, Low, Last will be performed as separate action using the Open, High, Low, Last Trade Adjustment message.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_spread_execution_chain_message = ProtoField.new("Trade Spread Execution Chain Message", "asx.asxderivatives.t24.itch.v1.14.tradespreadexecutionchainmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever two resting orders of different contracts are executed in whole or in part at a price different from the initial display price(s) such as sweeping or spreading orders. Since the execution price is different than the display price of the original Add Order, a trade price field is included within the execution message.")
omi_asx_asxderivatives_t24_itch_v1_14.fields.volume_and_open_interest_message = ProtoField.new("Volume And Open Interest Message", "asx.asxderivatives.t24.itch.v1.14.volumeandopeninterestmessage", ftypes.STRING, nil, nil, nil, "ASX Trade24 disseminates volume and open interest information for each trade date. The VOI Trade Date indicates the trade date to which the information applies.")

-- Asx AsxDerivatives T24 1.14 Session Messages
omi_asx_asxderivatives_t24_itch_v1_14.fields.end_of_session = ProtoField.new("End Of Session", "asx.asxderivatives.t24.itch.v1.14.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_asx_asxderivatives_t24_itch_v1_14.fields.heartbeat = ProtoField.new("Heartbeat", "asx.asxderivatives.t24.itch.v1.14.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Asx AsxDerivatives T24 Itch 1.14 Generated Fields
omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_legs_index = ProtoField.new("Contract Legs Index", "asx.asxderivatives.t24.itch.v1.14.contractlegsindex", ftypes.UINT16)
omi_asx_asxderivatives_t24_itch_v1_14.fields.message_index = ProtoField.new("Message Index", "asx.asxderivatives.t24.itch.v1.14.messageindex", ftypes.UINT16)
omi_asx_asxderivatives_t24_itch_v1_14.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "asx.asxderivatives.t24.itch.v1.14.messagesequencenumber", ftypes.UINT64)
omi_asx_asxderivatives_t24_itch_v1_14.fields.timestamp = ProtoField.new("Timestamp", "asx.asxderivatives.t24.itch.v1.14.timestamp", ftypes.UINT64)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_aot_lower_price = ProtoField.new("Scaled Aot Lower Price", "asx.asxderivatives.t24.itch.v1.14.scaledaotlowerprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_aot_price = ProtoField.new("Scaled Aot Price", "asx.asxderivatives.t24.itch.v1.14.scaledaotprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_aot_upper_price = ProtoField.new("Scaled Aot Upper Price", "asx.asxderivatives.t24.itch.v1.14.scaledaotupperprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_best_ask_price = ProtoField.new("Scaled Best Ask Price", "asx.asxderivatives.t24.itch.v1.14.scaledbestaskprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_best_bid_price = ProtoField.new("Scaled Best Bid Price", "asx.asxderivatives.t24.itch.v1.14.scaledbestbidprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_equilibrium_price = ProtoField.new("Scaled Equilibrium Price", "asx.asxderivatives.t24.itch.v1.14.scaledequilibriumprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_etr_lower_price = ProtoField.new("Scaled Etr Lower Price", "asx.asxderivatives.t24.itch.v1.14.scaledetrlowerprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_etr_price = ProtoField.new("Scaled Etr Price", "asx.asxderivatives.t24.itch.v1.14.scaledetrprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_etr_upper_price = ProtoField.new("Scaled Etr Upper Price", "asx.asxderivatives.t24.itch.v1.14.scaledetrupperprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_highest_trade = ProtoField.new("Scaled Highest Trade", "asx.asxderivatives.t24.itch.v1.14.scaledhighesttrade", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_last_trade = ProtoField.new("Scaled Last Trade", "asx.asxderivatives.t24.itch.v1.14.scaledlasttrade", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_lowest_trade = ProtoField.new("Scaled Lowest Trade", "asx.asxderivatives.t24.itch.v1.14.scaledlowesttrade", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_opening_trade = ProtoField.new("Scaled Opening Trade", "asx.asxderivatives.t24.itch.v1.14.scaledopeningtrade", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_price = ProtoField.new("Scaled Price", "asx.asxderivatives.t24.itch.v1.14.scaledprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_prior_day_settlement = ProtoField.new("Scaled Prior Day Settlement", "asx.asxderivatives.t24.itch.v1.14.scaledpriordaysettlement", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_settlement_price = ProtoField.new("Scaled Settlement Price", "asx.asxderivatives.t24.itch.v1.14.scaledsettlementprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_spread_trade_price = ProtoField.new("Scaled Spread Trade Price", "asx.asxderivatives.t24.itch.v1.14.scaledspreadtradeprice", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_strike = ProtoField.new("Scaled Strike", "asx.asxderivatives.t24.itch.v1.14.scaledstrike", ftypes.DOUBLE)
omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_trade_price = ProtoField.new("Scaled Trade Price", "asx.asxderivatives.t24.itch.v1.14.scaledtradeprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Asx AsxDerivatives T24 Itch 1.14 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
asx_asxderivatives_t24_itch_v1_14.timestamp_format = 3

-- Scaled Prior Day Settlement format (true = decimal-scaled, false = raw mantissa)
asx_asxderivatives_t24_itch_v1_14.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Asx AsxDerivatives T24 Itch 1.14 Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Asx AsxDerivatives T24 Itch 1.14 Show Options
omi_asx_asxderivatives_t24_itch_v1_14.prefs.resolve_records = Pref.bool("Store Records", show.records, "Cache records and resolve cross-packet lookups")
omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_asx_asxderivatives_t24_itch_v1_14.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_asx_asxderivatives_t24_itch_v1_14.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_asx_asxderivatives_t24_itch_v1_14.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.resolve_records then
    show.records = omi_asx_asxderivatives_t24_itch_v1_14.prefs.resolve_records
  end
  if show.application_messages ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_application_messages then
    show.application_messages = omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_application_messages
  end
  if show.headers ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_headers then
    show.headers = omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_headers
  end
  if show.structs ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_structs then
    show.structs = omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_structs
  end
  if show.indexes ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_indexes then
    show.indexes = omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_indexes
  end
  if show.sequences ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_sequences then
    show.sequences = omi_asx_asxderivatives_t24_itch_v1_14.prefs.show_sequences
  end
  if asx_asxderivatives_t24_itch_v1_14.format_decimals ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.format_decimals then
    asx_asxderivatives_t24_itch_v1_14.format_decimals = omi_asx_asxderivatives_t24_itch_v1_14.prefs.format_decimals
  end
  if asx_asxderivatives_t24_itch_v1_14.timestamp_format ~= omi_asx_asxderivatives_t24_itch_v1_14.prefs.timestamp_format then
    asx_asxderivatives_t24_itch_v1_14.timestamp_format = omi_asx_asxderivatives_t24_itch_v1_14.prefs.timestamp_format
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
asx_asxderivatives_t24_itch_v1_14.conversation = {}
asx_asxderivatives_t24_itch_v1_14.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
asx_asxderivatives_t24_itch_v1_14.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
asx_asxderivatives_t24_itch_v1_14.conversation.data = function(packet)
  local key = asx_asxderivatives_t24_itch_v1_14.conversation.key(packet)
  local data = asx_asxderivatives_t24_itch_v1_14.conversation.flows[key]
  if data == nil then
    data = { second = { last = nil, frames = {} }, future_symbol_directory_message = {} }
    asx_asxderivatives_t24_itch_v1_14.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
asx_asxderivatives_t24_itch_v1_14.conversation.current = nil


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
-- Asx AsxDerivatives T24 Itch 1.14 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Activated: For single session options only, “Y” indicates strike is active or is activated, “N”
-- indicates strike is inactive or is deactivated.

asx_asxderivatives_t24_itch_v1_14.activated = {}

-- Size: Activated
asx_asxderivatives_t24_itch_v1_14.activated.size = 1

-- Parse: Activated
asx_asxderivatives_t24_itch_v1_14.activated.parse = TvbRange.string

-- Display: Activated
asx_asxderivatives_t24_itch_v1_14.activated.labels = {
  ["Y"] = "Activated: Yes (Y)",
  ["N"] = "Activated: No (N)",
}

asx_asxderivatives_t24_itch_v1_14.activated.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.activated.labels[value] or "Activated: Unknown("..value..")"
end

-- Dissect: Activated
asx_asxderivatives_t24_itch_v1_14.activated.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.activated.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.activated.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.activated.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.activated, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aot Lower Price: Lower range of the AOT.

asx_asxderivatives_t24_itch_v1_14.aot_lower_price = {}

-- Size: Aot Lower Price
asx_asxderivatives_t24_itch_v1_14.aot_lower_price.size = 4

-- Parse: Aot Lower Price
asx_asxderivatives_t24_itch_v1_14.aot_lower_price.parse = TvbRange.int

-- Display: Aot Lower Price
asx_asxderivatives_t24_itch_v1_14.aot_lower_price.display = function(value)
  return "Aot Lower Price: "..value
end

-- Dissect: Aot Lower Price
asx_asxderivatives_t24_itch_v1_14.aot_lower_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.aot_lower_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.aot_lower_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.aot_lower_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_lower_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aot Price: Anomalous Order Threshold price (AOT).

asx_asxderivatives_t24_itch_v1_14.aot_price = {}

-- Size: Aot Price
asx_asxderivatives_t24_itch_v1_14.aot_price.size = 4

-- Parse: Aot Price
asx_asxderivatives_t24_itch_v1_14.aot_price.parse = TvbRange.int

-- Display: Aot Price
asx_asxderivatives_t24_itch_v1_14.aot_price.display = function(value)
  return "Aot Price: "..value
end

-- Dissect: Aot Price
asx_asxderivatives_t24_itch_v1_14.aot_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.aot_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.aot_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.aot_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aot Upper Price: Upper range of the AOT.

asx_asxderivatives_t24_itch_v1_14.aot_upper_price = {}

-- Size: Aot Upper Price
asx_asxderivatives_t24_itch_v1_14.aot_upper_price.size = 4

-- Parse: Aot Upper Price
asx_asxderivatives_t24_itch_v1_14.aot_upper_price.parse = TvbRange.int

-- Display: Aot Upper Price
asx_asxderivatives_t24_itch_v1_14.aot_upper_price.display = function(value)
  return "Aot Upper Price: "..value
end

-- Dissect: Aot Upper Price
asx_asxderivatives_t24_itch_v1_14.aot_upper_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.aot_upper_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.aot_upper_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.aot_upper_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_upper_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Price: Best Ask Price.

asx_asxderivatives_t24_itch_v1_14.best_ask_price = {}

-- Size: Best Ask Price
asx_asxderivatives_t24_itch_v1_14.best_ask_price.size = 4

-- Parse: Best Ask Price
asx_asxderivatives_t24_itch_v1_14.best_ask_price.parse = TvbRange.int

-- Display: Best Ask Price
asx_asxderivatives_t24_itch_v1_14.best_ask_price.display = function(value)
  return "Best Ask Price: "..value
end

-- Dissect: Best Ask Price
asx_asxderivatives_t24_itch_v1_14.best_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.best_ask_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.best_ask_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.best_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.best_ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Ask Quantity: Best Ask Volume.

asx_asxderivatives_t24_itch_v1_14.best_ask_quantity = {}

-- Size: Best Ask Quantity
asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.size = 4

-- Parse: Best Ask Quantity
asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.parse = TvbRange.uint

-- Display: Best Ask Quantity
asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.display = function(value)
  return "Best Ask Quantity: "..value
end

-- Dissect: Best Ask Quantity
asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.best_ask_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price: Best Bid Price.

asx_asxderivatives_t24_itch_v1_14.best_bid_price = {}

-- Size: Best Bid Price
asx_asxderivatives_t24_itch_v1_14.best_bid_price.size = 4

-- Parse: Best Bid Price
asx_asxderivatives_t24_itch_v1_14.best_bid_price.parse = TvbRange.int

-- Display: Best Bid Price
asx_asxderivatives_t24_itch_v1_14.best_bid_price.display = function(value)
  return "Best Bid Price: "..value
end

-- Dissect: Best Bid Price
asx_asxderivatives_t24_itch_v1_14.best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.best_bid_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.best_bid_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Quantity: Best Bid Volume.

asx_asxderivatives_t24_itch_v1_14.best_bid_quantity = {}

-- Size: Best Bid Quantity
asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.size = 4

-- Parse: Best Bid Quantity
asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.parse = TvbRange.uint

-- Display: Best Bid Quantity
asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.display = function(value)
  return "Best Bid Quantity: "..value
end

-- Dissect: Best Bid Quantity
asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.best_bid_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buyer Contract Number: Buyer Contract Number Field Element Identifier.

asx_asxderivatives_t24_itch_v1_14.buyer_contract_number = {}

-- Size: Buyer Contract Number
asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.size = 4

-- Parse: Buyer Contract Number
asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.parse = TvbRange.uint

-- Display: Buyer Contract Number
asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.display = function(value)
  return "Buyer Contract Number: "..value
end

-- Dissect: Buyer Contract Number
asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.buyer_contract_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buyer Order Number: Buyer’s Reference number of order.

asx_asxderivatives_t24_itch_v1_14.buyer_order_number = {}

-- Size: Buyer Order Number
asx_asxderivatives_t24_itch_v1_14.buyer_order_number.size = 8

-- Parse: Buyer Order Number
asx_asxderivatives_t24_itch_v1_14.buyer_order_number.parse = TvbRange.uint64

-- Display: Buyer Order Number
asx_asxderivatives_t24_itch_v1_14.buyer_order_number.display = function(value)
  return "Buyer Order Number: "..value
end

-- Dissect: Buyer Order Number
asx_asxderivatives_t24_itch_v1_14.buyer_order_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.buyer_order_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.buyer_order_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.buyer_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.buyer_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buyer Quantity Remaining: Volume remaining on Order after matching, if 0 order has traded out and
-- should be deleted.

asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining = {}

-- Size: Buyer Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.size = 4

-- Parse: Buyer Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.parse = TvbRange.uint

-- Display: Buyer Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.display = function(value)
  return "Buyer Quantity Remaining: "..value
end

-- Dissect: Buyer Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.buyer_quantity_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buying Order Number: Buyer’s Reference number of order.

asx_asxderivatives_t24_itch_v1_14.buying_order_number = {}

-- Size: Buying Order Number
asx_asxderivatives_t24_itch_v1_14.buying_order_number.size = 8

-- Parse: Buying Order Number
asx_asxderivatives_t24_itch_v1_14.buying_order_number.parse = TvbRange.uint64

-- Display: Buying Order Number
asx_asxderivatives_t24_itch_v1_14.buying_order_number.display = function(value)
  return "Buying Order Number: "..value
end

-- Dissect: Buying Order Number
asx_asxderivatives_t24_itch_v1_14.buying_order_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.buying_order_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.buying_order_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.buying_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.buying_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Number: Contract Number Field Element Identifier

asx_asxderivatives_t24_itch_v1_14.contract_number = {}

-- Size: Contract Number
asx_asxderivatives_t24_itch_v1_14.contract_number.size = 4

-- Parse: Contract Number
asx_asxderivatives_t24_itch_v1_14.contract_number.parse = TvbRange.uint

-- Lookup: Contract Number
asx_asxderivatives_t24_itch_v1_14.contract_number.lookup = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.contract_number.display(value, buffer, offset, packet, parent)

  if not show.records then
    asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current = nil
    tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_number, range, value, display)

    return offset + length, value
  end

  -- Lookup Future Symbol Directory Message record
  local record = asx_asxderivatives_t24_itch_v1_14.conversation.current.future_symbol_directory_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current = record

  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_number, range, value, display)

  if record ~= nil then
    if record.price_decimal_position ~= nil then
      local entry_price_decimal_position = tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.price_decimal_position, record.price_decimal_position)
      tree.set_generated(entry_price_decimal_position)
    end
  end

  return offset + length, value, record
end

-- Display: Contract Number
asx_asxderivatives_t24_itch_v1_14.contract_number.display = function(value)
  return "Contract Number: "..value
end

-- Dissect: Contract Number
asx_asxderivatives_t24_itch_v1_14.contract_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.contract_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Type: Indicates the type of contract.

asx_asxderivatives_t24_itch_v1_14.contract_type = {}

-- Size: Contract Type
asx_asxderivatives_t24_itch_v1_14.contract_type.size = 1

-- Parse: Contract Type
asx_asxderivatives_t24_itch_v1_14.contract_type.parse = TvbRange.string

-- Display: Contract Type
asx_asxderivatives_t24_itch_v1_14.contract_type.labels = {
  ["F"] = "Contract Type: Cfut (F)",
  ["O"] = "Contract Type: Copta (O)",
  ["E"] = "Contract Type: Eopta (E)",
  ["N"] = "Contract Type: Oopt (N)",
  ["S"] = "Contract Type: Csprd (S)",
  ["A"] = "Contract Type: Sprd (A)",
  ["D"] = "Contract Type: Sfut (D)",
}

asx_asxderivatives_t24_itch_v1_14.contract_type.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.contract_type.labels[value] or "Contract Type: Unknown("..value..")"
end

-- Dissect: Contract Type
asx_asxderivatives_t24_itch_v1_14.contract_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.contract_type.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.contract_type.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.contract_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon Rate: Implied 2 decimal value indicating the coupon rate for bonds, e.g. 1234=12.34%,
-- Financial Type is “X” only

asx_asxderivatives_t24_itch_v1_14.coupon_rate = {}

-- Size: Coupon Rate
asx_asxderivatives_t24_itch_v1_14.coupon_rate.size = 2

-- Parse: Coupon Rate
asx_asxderivatives_t24_itch_v1_14.coupon_rate.parse = TvbRange.uint

-- Display: Coupon Rate
asx_asxderivatives_t24_itch_v1_14.coupon_rate.display = function(value)
  return "Coupon Rate: "..value
end

-- Translate: Coupon Rate
asx_asxderivatives_t24_itch_v1_14.coupon_rate.translate = function(raw)
  return raw/100
end

-- Dissect: Coupon Rate
asx_asxderivatives_t24_itch_v1_14.coupon_rate.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.coupon_rate.size
  local range = buffer(offset, length)
  local raw = asx_asxderivatives_t24_itch_v1_14.coupon_rate.parse(range)
  local value = asx_asxderivatives_t24_itch_v1_14.coupon_rate.translate(raw)
  local display = asx_asxderivatives_t24_itch_v1_14.coupon_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.coupon_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cumulative Volume: Volume traded or cleared for the specified VOI trade date.

asx_asxderivatives_t24_itch_v1_14.cumulative_volume = {}

-- Size: Cumulative Volume
asx_asxderivatives_t24_itch_v1_14.cumulative_volume.size = 4

-- Parse: Cumulative Volume
asx_asxderivatives_t24_itch_v1_14.cumulative_volume.parse = TvbRange.uint

-- Display: Cumulative Volume
asx_asxderivatives_t24_itch_v1_14.cumulative_volume.display = function(value)
  return "Cumulative Volume: "..value
end

-- Dissect: Cumulative Volume
asx_asxderivatives_t24_itch_v1_14.cumulative_volume.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.cumulative_volume.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.cumulative_volume.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.cumulative_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.cumulative_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Currency of contract

asx_asxderivatives_t24_itch_v1_14.currency = {}

-- Size: Currency
asx_asxderivatives_t24_itch_v1_14.currency.size = 3

-- Display: Currency
asx_asxderivatives_t24_itch_v1_14.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
asx_asxderivatives_t24_itch_v1_14.currency.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxderivatives_t24_itch_v1_14.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Custom Market Order Number: Custom Market Order Reference number of order.

asx_asxderivatives_t24_itch_v1_14.custom_market_order_number = {}

-- Size: Custom Market Order Number
asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.size = 8

-- Parse: Custom Market Order Number
asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.parse = TvbRange.uint64

-- Display: Custom Market Order Number
asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.display = function(value)
  return "Custom Market Order Number: "..value
end

-- Dissect: Custom Market Order Number
asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Custom Market Quantity Remaining: Volume remaining on custom market order after matching. If
-- zero, custom market order has traded out and should be deleted.

asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining = {}

-- Size: Custom Market Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.size = 4

-- Parse: Custom Market Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.parse = TvbRange.uint

-- Display: Custom Market Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.display = function(value)
  return "Custom Market Quantity Remaining: "..value
end

-- Dissect: Custom Market Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_quantity_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equilibrium Price: Price at which matching will occur.

asx_asxderivatives_t24_itch_v1_14.equilibrium_price = {}

-- Size: Equilibrium Price
asx_asxderivatives_t24_itch_v1_14.equilibrium_price.size = 4

-- Parse: Equilibrium Price
asx_asxderivatives_t24_itch_v1_14.equilibrium_price.parse = TvbRange.int

-- Display: Equilibrium Price
asx_asxderivatives_t24_itch_v1_14.equilibrium_price.display = function(value)
  return "Equilibrium Price: "..value
end

-- Dissect: Equilibrium Price
asx_asxderivatives_t24_itch_v1_14.equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.equilibrium_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.equilibrium_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etr Lower Price: Lower range of the ETR.

asx_asxderivatives_t24_itch_v1_14.etr_lower_price = {}

-- Size: Etr Lower Price
asx_asxderivatives_t24_itch_v1_14.etr_lower_price.size = 4

-- Parse: Etr Lower Price
asx_asxderivatives_t24_itch_v1_14.etr_lower_price.parse = TvbRange.int

-- Display: Etr Lower Price
asx_asxderivatives_t24_itch_v1_14.etr_lower_price.display = function(value)
  return "Etr Lower Price: "..value
end

-- Dissect: Etr Lower Price
asx_asxderivatives_t24_itch_v1_14.etr_lower_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.etr_lower_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.etr_lower_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.etr_lower_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_lower_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etr Price: Extreme Trade Range price (ETR); if zero, MIR is not enforced.

asx_asxderivatives_t24_itch_v1_14.etr_price = {}

-- Size: Etr Price
asx_asxderivatives_t24_itch_v1_14.etr_price.size = 4

-- Parse: Etr Price
asx_asxderivatives_t24_itch_v1_14.etr_price.parse = TvbRange.int

-- Display: Etr Price
asx_asxderivatives_t24_itch_v1_14.etr_price.display = function(value)
  return "Etr Price: "..value
end

-- Dissect: Etr Price
asx_asxderivatives_t24_itch_v1_14.etr_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.etr_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.etr_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.etr_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Etr Upper Price: Upper range of the ETR.

asx_asxderivatives_t24_itch_v1_14.etr_upper_price = {}

-- Size: Etr Upper Price
asx_asxderivatives_t24_itch_v1_14.etr_upper_price.size = 4

-- Parse: Etr Upper Price
asx_asxderivatives_t24_itch_v1_14.etr_upper_price.parse = TvbRange.int

-- Display: Etr Upper Price
asx_asxderivatives_t24_itch_v1_14.etr_upper_price.display = function(value)
  return "Etr Upper Price: "..value
end

-- Dissect: Etr Upper Price
asx_asxderivatives_t24_itch_v1_14.etr_upper_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.etr_upper_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.etr_upper_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.etr_upper_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_upper_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Code Explanation below

asx_asxderivatives_t24_itch_v1_14.event_code = {}

-- Size: Event Code
asx_asxderivatives_t24_itch_v1_14.event_code.size = 1

-- Parse: Event Code
asx_asxderivatives_t24_itch_v1_14.event_code.parse = TvbRange.string

-- Display: Event Code
asx_asxderivatives_t24_itch_v1_14.event_code.labels = {
  ["O"] = "Event Code: Open (O)",
  ["S"] = "Event Code: Start (S)",
  ["C"] = "Event Code: End (C)",
  ["P"] = "Event Code: Paused (P)",
  ["R"] = "Event Code: Resumed (R)",
}

asx_asxderivatives_t24_itch_v1_14.event_code.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
asx_asxderivatives_t24_itch_v1_14.event_code.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.event_code.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.event_code.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange: Denotes the exchange identifier of the contract

asx_asxderivatives_t24_itch_v1_14.exchange = {}

-- Size: Exchange
asx_asxderivatives_t24_itch_v1_14.exchange.size = 6

-- Display: Exchange
asx_asxderivatives_t24_itch_v1_14.exchange.display = function(value)
  return "Exchange: "..value
end

-- Dissect: Exchange
asx_asxderivatives_t24_itch_v1_14.exchange.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.exchange.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxderivatives_t24_itch_v1_14.exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Volume traded.

asx_asxderivatives_t24_itch_v1_14.executed_quantity = {}

-- Size: Executed Quantity
asx_asxderivatives_t24_itch_v1_14.executed_quantity.size = 4

-- Parse: Executed Quantity
asx_asxderivatives_t24_itch_v1_14.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
asx_asxderivatives_t24_itch_v1_14.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
asx_asxderivatives_t24_itch_v1_14.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.executed_quantity.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.executed_quantity.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Month: Month of expiry for Contract Types, zero otherwise

asx_asxderivatives_t24_itch_v1_14.expiry_month = {}

-- Size: Expiry Month
asx_asxderivatives_t24_itch_v1_14.expiry_month.size = 1

-- Parse: Expiry Month
asx_asxderivatives_t24_itch_v1_14.expiry_month.parse = TvbRange.uint

-- Display: Expiry Month
asx_asxderivatives_t24_itch_v1_14.expiry_month.display = function(value)
  return "Expiry Month: "..value
end

-- Dissect: Expiry Month
asx_asxderivatives_t24_itch_v1_14.expiry_month.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.expiry_month.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.expiry_month.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.expiry_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.expiry_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Year: Year of expiry (YYYY) for Contract Type “F”, zero otherwise

asx_asxderivatives_t24_itch_v1_14.expiry_year = {}

-- Size: Expiry Year
asx_asxderivatives_t24_itch_v1_14.expiry_year.size = 2

-- Parse: Expiry Year
asx_asxderivatives_t24_itch_v1_14.expiry_year.parse = TvbRange.uint

-- Display: Expiry Year
asx_asxderivatives_t24_itch_v1_14.expiry_year.display = function(value)
  return "Expiry Year: "..value
end

-- Dissect: Expiry Year
asx_asxderivatives_t24_itch_v1_14.expiry_year.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.expiry_year.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.expiry_year.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.expiry_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.expiry_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Type: Indicates the how to valuate a contract.

asx_asxderivatives_t24_itch_v1_14.financial_type = {}

-- Size: Financial Type
asx_asxderivatives_t24_itch_v1_14.financial_type.size = 1

-- Parse: Financial Type
asx_asxderivatives_t24_itch_v1_14.financial_type.parse = TvbRange.string

-- Display: Financial Type
asx_asxderivatives_t24_itch_v1_14.financial_type.labels = {
  ["C"] = "Financial Type: Commodity (C)",
  ["D"] = "Financial Type: Cfd (D)",
  ["E"] = "Financial Type: Equity (E)",
  ["X"] = "Financial Type: Government Bond (X)",
  ["B"] = "Financial Type: Bank Bill (B)",
}

asx_asxderivatives_t24_itch_v1_14.financial_type.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.financial_type.labels[value] or "Financial Type: Unknown("..value..")"
end

-- Dissect: Financial Type
asx_asxderivatives_t24_itch_v1_14.financial_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.financial_type.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.financial_type.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.financial_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.financial_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Leg Contract Number: Underlying Contract Number Field Element Identifier of the first
-- contract leg.

asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number = {}

-- Size: First Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.size = 4

-- Parse: First Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.parse = TvbRange.uint

-- Display: First Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.display = function(value)
  return "First Leg Contract Number: "..value
end

-- Dissect: First Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.first_leg_contract_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Highest Trade: Highest Traded Price.

asx_asxderivatives_t24_itch_v1_14.highest_trade = {}

-- Size: Highest Trade
asx_asxderivatives_t24_itch_v1_14.highest_trade.size = 4

-- Parse: Highest Trade
asx_asxderivatives_t24_itch_v1_14.highest_trade.parse = TvbRange.int

-- Display: Highest Trade
asx_asxderivatives_t24_itch_v1_14.highest_trade.display = function(value)
  return "Highest Trade: "..value
end

-- Dissect: Highest Trade
asx_asxderivatives_t24_itch_v1_14.highest_trade.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.highest_trade.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.highest_trade.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.highest_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.highest_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument: Denotes the instrument identifier of the contract

asx_asxderivatives_t24_itch_v1_14.instrument = {}

-- Size: Instrument
asx_asxderivatives_t24_itch_v1_14.instrument.size = 6

-- Display: Instrument
asx_asxderivatives_t24_itch_v1_14.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
asx_asxderivatives_t24_itch_v1_14.instrument.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.instrument.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxderivatives_t24_itch_v1_14.instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade: Last Traded Price.

asx_asxderivatives_t24_itch_v1_14.last_trade = {}

-- Size: Last Trade
asx_asxderivatives_t24_itch_v1_14.last_trade.size = 4

-- Parse: Last Trade
asx_asxderivatives_t24_itch_v1_14.last_trade.parse = TvbRange.int

-- Display: Last Trade
asx_asxderivatives_t24_itch_v1_14.last_trade.display = function(value)
  return "Last Trade: "..value
end

-- Dissect: Last Trade
asx_asxderivatives_t24_itch_v1_14.last_trade.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.last_trade.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.last_trade.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.last_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.last_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trading Date: Last Trading Date and Time. Applicable to Contract Types “F” only, zero
-- otherwise. Note where the time is defined, it is local time AEST or ADST depending if the expiry
-- date is during AEST or ADST.

asx_asxderivatives_t24_itch_v1_14.last_trading_date = {}

-- Size: Last Trading Date
asx_asxderivatives_t24_itch_v1_14.last_trading_date.size = 4

-- Parse: Last Trading Date
asx_asxderivatives_t24_itch_v1_14.last_trading_date.parse = TvbRange.uint

-- Display: Last Trading Date
asx_asxderivatives_t24_itch_v1_14.last_trading_date.display = function(value)
  -- the count names midnight in Australia/Sydney; half a day clears the zone's offset
  local seconds = value + 43200

  return string.format("Last Trading Date: %s", os.date("!%Y-%m-%d", seconds))
end

-- Dissect: Last Trading Date
asx_asxderivatives_t24_itch_v1_14.last_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.last_trading_date.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.last_trading_date.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.last_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.last_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Volume: Last Traded Volume.

asx_asxderivatives_t24_itch_v1_14.last_volume = {}

-- Size: Last Volume
asx_asxderivatives_t24_itch_v1_14.last_volume.size = 4

-- Parse: Last Volume
asx_asxderivatives_t24_itch_v1_14.last_volume.parse = TvbRange.uint

-- Display: Last Volume
asx_asxderivatives_t24_itch_v1_14.last_volume.display = function(value)
  return "Last Volume: "..value
end

-- Dissect: Last Volume
asx_asxderivatives_t24_itch_v1_14.last_volume.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.last_volume.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.last_volume.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.last_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.last_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Legs: Number of legs.

asx_asxderivatives_t24_itch_v1_14.legs = {}

-- Size: Legs
asx_asxderivatives_t24_itch_v1_14.legs.size = 1

-- Parse: Legs
asx_asxderivatives_t24_itch_v1_14.legs.parse = TvbRange.uint

-- Display: Legs
asx_asxderivatives_t24_itch_v1_14.legs.display = function(value)
  return "Legs: "..value
end

-- Dissect: Legs
asx_asxderivatives_t24_itch_v1_14.legs.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.legs.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.legs.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size Or Face Value: Size of each lot or face value of each lot

asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value = {}

-- Size: Lot Size Or Face Value
asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.size = 4

-- Parse: Lot Size Or Face Value
asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.parse = TvbRange.uint

-- Display: Lot Size Or Face Value
asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.display = function(value)
  return "Lot Size Or Face Value: "..value
end

-- Dissect: Lot Size Or Face Value
asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.lot_size_or_face_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lowest Trade: Lowest Traded Price.

asx_asxderivatives_t24_itch_v1_14.lowest_trade = {}

-- Size: Lowest Trade
asx_asxderivatives_t24_itch_v1_14.lowest_trade.size = 4

-- Parse: Lowest Trade
asx_asxderivatives_t24_itch_v1_14.lowest_trade.parse = TvbRange.int

-- Display: Lowest Trade
asx_asxderivatives_t24_itch_v1_14.lowest_trade.display = function(value)
  return "Lowest Trade: "..value
end

-- Dissect: Lowest Trade
asx_asxderivatives_t24_itch_v1_14.lowest_trade.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.lowest_trade.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.lowest_trade.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.lowest_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.lowest_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Deal Number.

asx_asxderivatives_t24_itch_v1_14.match_number = {}

-- Size: Match Number
asx_asxderivatives_t24_itch_v1_14.match_number.size = 4

-- Parse: Match Number
asx_asxderivatives_t24_itch_v1_14.match_number.parse = TvbRange.uint

-- Display: Match Number
asx_asxderivatives_t24_itch_v1_14.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
asx_asxderivatives_t24_itch_v1_14.match_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.match_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.match_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Value: Number of days or years to maturity for bills or bonds, Financial Type is “X” or
-- “B”

asx_asxderivatives_t24_itch_v1_14.maturity_value = {}

-- Size: Maturity Value
asx_asxderivatives_t24_itch_v1_14.maturity_value.size = 1

-- Parse: Maturity Value
asx_asxderivatives_t24_itch_v1_14.maturity_value.parse = TvbRange.uint

-- Display: Maturity Value
asx_asxderivatives_t24_itch_v1_14.maturity_value.display = function(value)
  return "Maturity Value: "..value
end

-- Dissect: Maturity Value
asx_asxderivatives_t24_itch_v1_14.maturity_value.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.maturity_value.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.maturity_value.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.maturity_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.maturity_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

asx_asxderivatives_t24_itch_v1_14.message_count = {}

-- Size: Message Count
asx_asxderivatives_t24_itch_v1_14.message_count.size = 2

-- Parse: Message Count
asx_asxderivatives_t24_itch_v1_14.message_count.parse = TvbRange.uint

-- Display: Message Count
asx_asxderivatives_t24_itch_v1_14.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
asx_asxderivatives_t24_itch_v1_14.message_count.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.message_count.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.message_count.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

asx_asxderivatives_t24_itch_v1_14.message_length = {}

-- Size: Message Length
asx_asxderivatives_t24_itch_v1_14.message_length.size = 2

-- Parse: Message Length
asx_asxderivatives_t24_itch_v1_14.message_length.parse = TvbRange.uint

-- Display: Message Length
asx_asxderivatives_t24_itch_v1_14.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
asx_asxderivatives_t24_itch_v1_14.message_length.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.message_length.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.message_length.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

asx_asxderivatives_t24_itch_v1_14.message_type = {}

-- Size: Message Type
asx_asxderivatives_t24_itch_v1_14.message_type.size = 1

-- Parse: Message Type
asx_asxderivatives_t24_itch_v1_14.message_type.parse = TvbRange.string

-- Display: Message Type
asx_asxderivatives_t24_itch_v1_14.message_type.labels = {
  ["T"] = "Message Type: Time Message (T)",
  ["S"] = "Message Type: System Event Message (S)",
  ["f"] = "Message Type: Future Symbol Directory Message (f)",
  ["g"] = "Message Type: Spread Symbol Directory Message (g)",
  ["h"] = "Message Type: Option Symbol Directory Message (h)",
  ["O"] = "Message Type: Order Book State Message (O)",
  ["A"] = "Message Type: Order Added Message (A)",
  ["U"] = "Message Type: Order Replaced Message (U)",
  ["X"] = "Message Type: Order Volume Cancelled Message (X)",
  ["D"] = "Message Type: Order Deleted Message (D)",
  ["j"] = "Message Type: Implied Order Added Message (j)",
  ["l"] = "Message Type: Implied Order Replaced Message (l)",
  ["k"] = "Message Type: Implied Order Deleted Message (k)",
  ["m"] = "Message Type: Custom Market Order Added Message (m)",
  ["n"] = "Message Type: Custom Market Order Replaced Message (n)",
  ["r"] = "Message Type: Custom Market Order Deleted Message (r)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["e"] = "Message Type: Spread Executed Message (e)",
  ["P"] = "Message Type: Trade Spread Execution Chain Message (P)",
  ["u"] = "Message Type: Custom Market Executed Message (u)",
  ["p"] = "Message Type: Custom Market Trade Message (p)",
  ["B"] = "Message Type: Trade Cancellation Message (B)",
  ["Z"] = "Message Type: Equilibrium Price Auction Info Message (Z)",
  ["t"] = "Message Type: Open High Low Last Trade Adjustment Message (t)",
  ["Y"] = "Message Type: Market Settlement Message (Y)",
  ["x"] = "Message Type: Ad Hoc Text Message (x)",
  ["q"] = "Message Type: Request For Quote Message (q)",
  ["W"] = "Message Type: Anomalous Order Threshold Publish Message (W)",
  ["V"] = "Message Type: Volume And Open Interest Message (V)",
}

asx_asxderivatives_t24_itch_v1_14.message_type.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
asx_asxderivatives_t24_itch_v1_14.message_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.message_type.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.message_type.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of the timestamp.

asx_asxderivatives_t24_itch_v1_14.nanoseconds = {}

-- Size: Nanoseconds
asx_asxderivatives_t24_itch_v1_14.nanoseconds.size = 4

-- Parse: Nanoseconds
asx_asxderivatives_t24_itch_v1_14.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
asx_asxderivatives_t24_itch_v1_14.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
asx_asxderivatives_t24_itch_v1_14.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.nanoseconds.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.nanoseconds.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest: Number of open contracts at end of day for the specified VOI trade date.

asx_asxderivatives_t24_itch_v1_14.open_interest = {}

-- Size: Open Interest
asx_asxderivatives_t24_itch_v1_14.open_interest.size = 4

-- Parse: Open Interest
asx_asxderivatives_t24_itch_v1_14.open_interest.parse = TvbRange.uint

-- Display: Open Interest
asx_asxderivatives_t24_itch_v1_14.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Dissect: Open Interest
asx_asxderivatives_t24_itch_v1_14.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.open_interest.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.open_interest.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Trade: Opening Traded Price.

asx_asxderivatives_t24_itch_v1_14.opening_trade = {}

-- Size: Opening Trade
asx_asxderivatives_t24_itch_v1_14.opening_trade.size = 4

-- Parse: Opening Trade
asx_asxderivatives_t24_itch_v1_14.opening_trade.parse = TvbRange.int

-- Display: Opening Trade
asx_asxderivatives_t24_itch_v1_14.opening_trade.display = function(value)
  return "Opening Trade: "..value
end

-- Dissect: Opening Trade
asx_asxderivatives_t24_itch_v1_14.opening_trade.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.opening_trade.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.opening_trade.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.opening_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.opening_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: Indicates the type of option “P” – Put Option or “C” – Call Option.

asx_asxderivatives_t24_itch_v1_14.option_type = {}

-- Size: Option Type
asx_asxderivatives_t24_itch_v1_14.option_type.size = 1

-- Parse: Option Type
asx_asxderivatives_t24_itch_v1_14.option_type.parse = TvbRange.string

-- Display: Option Type
asx_asxderivatives_t24_itch_v1_14.option_type.labels = {
  ["P"] = "Option Type: Put (P)",
  ["C"] = "Option Type: Call (C)",
}

asx_asxderivatives_t24_itch_v1_14.option_type.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
asx_asxderivatives_t24_itch_v1_14.option_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.option_type.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.option_type.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Priority: Time priority within the order book.

asx_asxderivatives_t24_itch_v1_14.order_book_priority = {}

-- Size: Order Book Priority
asx_asxderivatives_t24_itch_v1_14.order_book_priority.size = 4

-- Parse: Order Book Priority
asx_asxderivatives_t24_itch_v1_14.order_book_priority.parse = TvbRange.uint

-- Display: Order Book Priority
asx_asxderivatives_t24_itch_v1_14.order_book_priority.display = function(value)
  return "Order Book Priority: "..value
end

-- Dissect: Order Book Priority
asx_asxderivatives_t24_itch_v1_14.order_book_priority.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.order_book_priority.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.order_book_priority.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.order_book_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_book_priority, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: Order number assigned by Matching Engine.

asx_asxderivatives_t24_itch_v1_14.order_number = {}

-- Size: Order Number
asx_asxderivatives_t24_itch_v1_14.order_number.size = 8

-- Parse: Order Number
asx_asxderivatives_t24_itch_v1_14.order_number.parse = TvbRange.uint64

-- Display: Order Number
asx_asxderivatives_t24_itch_v1_14.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
asx_asxderivatives_t24_itch_v1_14.order_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.order_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.order_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payments Per Year: Number payments per year for bonds, Financial Type is “X” only

asx_asxderivatives_t24_itch_v1_14.payments_per_year = {}

-- Size: Payments Per Year
asx_asxderivatives_t24_itch_v1_14.payments_per_year.size = 1

-- Parse: Payments Per Year
asx_asxderivatives_t24_itch_v1_14.payments_per_year.parse = TvbRange.uint

-- Display: Payments Per Year
asx_asxderivatives_t24_itch_v1_14.payments_per_year.display = function(value)
  return "Payments Per Year: "..value
end

-- Dissect: Payments Per Year
asx_asxderivatives_t24_itch_v1_14.payments_per_year.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.payments_per_year.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.payments_per_year.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.payments_per_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.payments_per_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order.

asx_asxderivatives_t24_itch_v1_14.price = {}

-- Size: Price
asx_asxderivatives_t24_itch_v1_14.price.size = 4

-- Parse: Price
asx_asxderivatives_t24_itch_v1_14.price.parse = TvbRange.int

-- Display: Price
asx_asxderivatives_t24_itch_v1_14.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
asx_asxderivatives_t24_itch_v1_14.price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Decimal Position: Position of the decimal point in the price

asx_asxderivatives_t24_itch_v1_14.price_decimal_position = {}

-- Size: Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.price_decimal_position.size = 1

-- Parse: Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.price_decimal_position.parse = TvbRange.uint

-- Display: Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.price_decimal_position.labels = {
  [0] = "Price Decimal Position: Zero Decimals (0)",
  [1] = "Price Decimal Position: One Decimals (1)",
  [2] = "Price Decimal Position: Two Decimals (2)",
  [3] = "Price Decimal Position: Three Decimals (3)",
  [4] = "Price Decimal Position: Four Decimals (4)",
  [5] = "Price Decimal Position: Five Decimals (5)",
  [6] = "Price Decimal Position: Six Decimals (6)",
  [7] = "Price Decimal Position: Seven Decimals (7)",
}

asx_asxderivatives_t24_itch_v1_14.price_decimal_position.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.price_decimal_position.labels[value] or "Price Decimal Position: Unknown("..value..")"
end

-- Dissect: Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.price_decimal_position.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.price_decimal_position.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.price_decimal_position.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.price_decimal_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.price_decimal_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Fractional Denominator: Denominator of the fractional part

asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator = {}

-- Size: Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.size = 4

-- Parse: Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.parse = TvbRange.uint

-- Display: Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.display = function(value)
  return "Price Fractional Denominator: "..value
end

-- Dissect: Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.price_fractional_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Minimum Tick: Minimum tick size

asx_asxderivatives_t24_itch_v1_14.price_minimum_tick = {}

-- Size: Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.size = 2

-- Parse: Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.parse = TvbRange.uint

-- Display: Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.display = function(value)
  return "Price Minimum Tick: "..value
end

-- Dissect: Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.price_minimum_tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Ratio: Ratio of the first contract leg.

asx_asxderivatives_t24_itch_v1_14.primary_ratio = {}

-- Size: Primary Ratio
asx_asxderivatives_t24_itch_v1_14.primary_ratio.size = 1

-- Parse: Primary Ratio
asx_asxderivatives_t24_itch_v1_14.primary_ratio.parse = TvbRange.uint

-- Display: Primary Ratio
asx_asxderivatives_t24_itch_v1_14.primary_ratio.display = function(value)
  return "Primary Ratio: "..value
end

-- Dissect: Primary Ratio
asx_asxderivatives_t24_itch_v1_14.primary_ratio.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.primary_ratio.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.primary_ratio.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.primary_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.primary_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Indicates if the execution should be reflected on time and sale displays: “N” =
-- non-printable or “Y” = printable.

asx_asxderivatives_t24_itch_v1_14.printable = {}

-- Size: Printable
asx_asxderivatives_t24_itch_v1_14.printable.size = 1

-- Parse: Printable
asx_asxderivatives_t24_itch_v1_14.printable.parse = TvbRange.string

-- Display: Printable
asx_asxderivatives_t24_itch_v1_14.printable.labels = {
  ["Y"] = "Printable: Yes (Y)",
  ["N"] = "Printable: No (N)",
}

asx_asxderivatives_t24_itch_v1_14.printable.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
asx_asxderivatives_t24_itch_v1_14.printable.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.printable.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.printable.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Day Settlement: Prior Day Settlement price

asx_asxderivatives_t24_itch_v1_14.prior_day_settlement = {}

-- Size: Prior Day Settlement
asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.size = 4

-- Parse: Prior Day Settlement
asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.parse = TvbRange.int

-- Display: Prior Day Settlement
asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.display = function(value)
  return "Prior Day Settlement: "..value
end

-- Dissect: Prior Day Settlement
asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.prior_day_settlement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Version: T24 identifies the ASX Trade24 Trading System

asx_asxderivatives_t24_itch_v1_14.protocol_version = {}

-- Size: Protocol Version
asx_asxderivatives_t24_itch_v1_14.protocol_version.size = 3

-- Parse: Protocol Version
asx_asxderivatives_t24_itch_v1_14.protocol_version.parse = TvbRange.string

-- Display: Protocol Version
asx_asxderivatives_t24_itch_v1_14.protocol_version.display = function(value)
  return "Protocol Version: "..value
end

-- Dissect: Protocol Version
asx_asxderivatives_t24_itch_v1_14.protocol_version.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.protocol_version.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.protocol_version.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.protocol_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.protocol_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of lots added to the book (all volume is visible).

asx_asxderivatives_t24_itch_v1_14.quantity = {}

-- Size: Quantity
asx_asxderivatives_t24_itch_v1_14.quantity.size = 4

-- Parse: Quantity
asx_asxderivatives_t24_itch_v1_14.quantity.parse = TvbRange.uint

-- Display: Quantity
asx_asxderivatives_t24_itch_v1_14.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
asx_asxderivatives_t24_itch_v1_14.quantity.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.quantity.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.quantity.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Remaining: Volume remaining on Order after matching, if 0, order has traded out and
-- should be deleted.

asx_asxderivatives_t24_itch_v1_14.quantity_remaining = {}

-- Size: Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.quantity_remaining.size = 4

-- Parse: Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.quantity_remaining.parse = TvbRange.uint

-- Display: Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.quantity_remaining.display = function(value)
  return "Quantity Remaining: "..value
end

-- Dissect: Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.quantity_remaining.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.quantity_remaining.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.quantity_remaining.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.quantity_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.quantity_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ratio: Volume Ratio of this leg.

asx_asxderivatives_t24_itch_v1_14.ratio = {}

-- Size: Ratio
asx_asxderivatives_t24_itch_v1_14.ratio.size = 2

-- Parse: Ratio
asx_asxderivatives_t24_itch_v1_14.ratio.parse = TvbRange.uint

-- Display: Ratio
asx_asxderivatives_t24_itch_v1_14.ratio.display = function(value)
  return "Ratio: "..value
end

-- Dissect: Ratio
asx_asxderivatives_t24_itch_v1_14.ratio.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.ratio.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.ratio.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Second message will be disseminated for every second change where there is at least one
-- payload message

asx_asxderivatives_t24_itch_v1_14.second = {}

-- Size: Second
asx_asxderivatives_t24_itch_v1_14.second.size = 4

-- Parse: Second
asx_asxderivatives_t24_itch_v1_14.second.parse = TvbRange.uint

-- Store: Second
asx_asxderivatives_t24_itch_v1_14.second.current = nil

-- Generated: Second
asx_asxderivatives_t24_itch_v1_14.second.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_asx_asxderivatives_t24_itch_v1_14.fields.second
  if asx_asxderivatives_t24_itch_v1_14.timestamp_format == 3 then field = omi_asx_asxderivatives_t24_itch_v1_14.fields.second_utc end
  local second = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(second)
end

-- Dissect: Second
asx_asxderivatives_t24_itch_v1_14.second.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.second.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.second.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_asx_asxderivatives_t24_itch_v1_14.fields.second
  if asx_asxderivatives_t24_itch_v1_14.timestamp_format == 3 then field = omi_asx_asxderivatives_t24_itch_v1_14.fields.second_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Second Leg Contract Number: Underlying Contract Number Field Element Identifier of the second
-- contract leg.

asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number = {}

-- Size: Second Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.size = 4

-- Parse: Second Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.parse = TvbRange.uint

-- Display: Second Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.display = function(value)
  return "Second Leg Contract Number: "..value
end

-- Dissect: Second Leg Contract Number
asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.second_leg_contract_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Ratio: Ratio of the second contract leg.

asx_asxderivatives_t24_itch_v1_14.secondary_ratio = {}

-- Size: Secondary Ratio
asx_asxderivatives_t24_itch_v1_14.secondary_ratio.size = 1

-- Parse: Secondary Ratio
asx_asxderivatives_t24_itch_v1_14.secondary_ratio.parse = TvbRange.uint

-- Display: Secondary Ratio
asx_asxderivatives_t24_itch_v1_14.secondary_ratio.display = function(value)
  return "Secondary Ratio: "..value
end

-- Dissect: Secondary Ratio
asx_asxderivatives_t24_itch_v1_14.secondary_ratio.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.secondary_ratio.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.secondary_ratio.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.secondary_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.secondary_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seller Contract Number: Seller’s Contract Number Field Element Identifier.

asx_asxderivatives_t24_itch_v1_14.seller_contract_number = {}

-- Size: Seller Contract Number
asx_asxderivatives_t24_itch_v1_14.seller_contract_number.size = 4

-- Parse: Seller Contract Number
asx_asxderivatives_t24_itch_v1_14.seller_contract_number.parse = TvbRange.uint

-- Display: Seller Contract Number
asx_asxderivatives_t24_itch_v1_14.seller_contract_number.display = function(value)
  return "Seller Contract Number: "..value
end

-- Dissect: Seller Contract Number
asx_asxderivatives_t24_itch_v1_14.seller_contract_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.seller_contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.seller_contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.seller_contract_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.seller_contract_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seller Quantity Remaining: Volume remaining on Order after matching, if 0 order has traded out
-- and should be deleted.

asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining = {}

-- Size: Seller Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.size = 4

-- Parse: Seller Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.parse = TvbRange.uint

-- Display: Seller Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.display = function(value)
  return "Seller Quantity Remaining: "..value
end

-- Dissect: Seller Quantity Remaining
asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.seller_quantity_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Selling Order Number: Seller's Reference number of order.

asx_asxderivatives_t24_itch_v1_14.selling_order_number = {}

-- Size: Selling Order Number
asx_asxderivatives_t24_itch_v1_14.selling_order_number.size = 8

-- Parse: Selling Order Number
asx_asxderivatives_t24_itch_v1_14.selling_order_number.parse = TvbRange.uint64

-- Display: Selling Order Number
asx_asxderivatives_t24_itch_v1_14.selling_order_number.display = function(value)
  return "Selling Order Number: "..value
end

-- Dissect: Selling Order Number
asx_asxderivatives_t24_itch_v1_14.selling_order_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.selling_order_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.selling_order_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.selling_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.selling_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

asx_asxderivatives_t24_itch_v1_14.sequence_number = {}

-- Size: Sequence Number
asx_asxderivatives_t24_itch_v1_14.sequence_number.size = 8

-- Parse: Sequence Number
asx_asxderivatives_t24_itch_v1_14.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
asx_asxderivatives_t24_itch_v1_14.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
asx_asxderivatives_t24_itch_v1_14.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.sequence_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.sequence_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Week: WW is the week of the year (week of 1st of January is week 1)

asx_asxderivatives_t24_itch_v1_14.session_week = {}

-- Size: Session Week
asx_asxderivatives_t24_itch_v1_14.session_week.size = 2

-- Parse: Session Week
asx_asxderivatives_t24_itch_v1_14.session_week.parse = TvbRange.string

-- Display: Session Week
asx_asxderivatives_t24_itch_v1_14.session_week.display = function(value)
  return "Session Week: "..value
end

-- Dissect: Session Week
asx_asxderivatives_t24_itch_v1_14.session_week.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.session_week.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.session_week.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.session_week.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.session_week, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Year: Year in format YY

asx_asxderivatives_t24_itch_v1_14.session_year = {}

-- Size: Session Year
asx_asxderivatives_t24_itch_v1_14.session_year.size = 2

-- Parse: Session Year
asx_asxderivatives_t24_itch_v1_14.session_year.parse = TvbRange.string

-- Display: Session Year
asx_asxderivatives_t24_itch_v1_14.session_year.display = function(value)
  return "Session Year: "..value
end

-- Dissect: Session Year
asx_asxderivatives_t24_itch_v1_14.session_year.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.session_year.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.session_year.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.session_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.session_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price: Settlement Price as indicated by Settlement Type.

asx_asxderivatives_t24_itch_v1_14.settlement_price = {}

-- Size: Settlement Price
asx_asxderivatives_t24_itch_v1_14.settlement_price.size = 4

-- Parse: Settlement Price
asx_asxderivatives_t24_itch_v1_14.settlement_price.parse = TvbRange.int

-- Display: Settlement Price
asx_asxderivatives_t24_itch_v1_14.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Dissect: Settlement Price
asx_asxderivatives_t24_itch_v1_14.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.settlement_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.settlement_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Settlement Type.

asx_asxderivatives_t24_itch_v1_14.settlement_type = {}

-- Size: Settlement Type
asx_asxderivatives_t24_itch_v1_14.settlement_type.size = 1

-- Parse: Settlement Type
asx_asxderivatives_t24_itch_v1_14.settlement_type.parse = TvbRange.string

-- Display: Settlement Type
asx_asxderivatives_t24_itch_v1_14.settlement_type.display = function(value)
  return "Settlement Type: "..value
end

-- Dissect: Settlement Type
asx_asxderivatives_t24_itch_v1_14.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.settlement_type.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.settlement_type.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Type of order: “B” – Buy Order, “S” – Sell Order.

asx_asxderivatives_t24_itch_v1_14.side = {}

-- Size: Side
asx_asxderivatives_t24_itch_v1_14.side.size = 1

-- Display: Side
asx_asxderivatives_t24_itch_v1_14.side.labels = {
  ["S"] = "Side: Sell (S)",
  ["B"] = "Side: Buy (B)",
}

asx_asxderivatives_t24_itch_v1_14.side.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
asx_asxderivatives_t24_itch_v1_14.side.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_ISO_8859_1)
  end

  local display = asx_asxderivatives_t24_itch_v1_14.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Of Buyer: Side of order: “B” – Buy Order, “S” – Sell Order.

asx_asxderivatives_t24_itch_v1_14.side_of_buyer = {}

-- Size: Side Of Buyer
asx_asxderivatives_t24_itch_v1_14.side_of_buyer.size = 1

-- Parse: Side Of Buyer
asx_asxderivatives_t24_itch_v1_14.side_of_buyer.parse = TvbRange.string

-- Display: Side Of Buyer
asx_asxderivatives_t24_itch_v1_14.side_of_buyer.display = function(value)
  return "Side Of Buyer: "..value
end

-- Dissect: Side Of Buyer
asx_asxderivatives_t24_itch_v1_14.side_of_buyer.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.side_of_buyer.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.side_of_buyer.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.side_of_buyer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.side_of_buyer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Of Seller: Side of order: “B” – Buy Order, “S” – Sell Order.

asx_asxderivatives_t24_itch_v1_14.side_of_seller = {}

-- Size: Side Of Seller
asx_asxderivatives_t24_itch_v1_14.side_of_seller.size = 1

-- Parse: Side Of Seller
asx_asxderivatives_t24_itch_v1_14.side_of_seller.parse = TvbRange.string

-- Display: Side Of Seller
asx_asxderivatives_t24_itch_v1_14.side_of_seller.display = function(value)
  return "Side Of Seller: "..value
end

-- Dissect: Side Of Seller
asx_asxderivatives_t24_itch_v1_14.side_of_seller.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.side_of_seller.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.side_of_seller.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.side_of_seller.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.side_of_seller, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Id: Indicates source of message.

asx_asxderivatives_t24_itch_v1_14.source_id = {}

-- Size: Source Id
asx_asxderivatives_t24_itch_v1_14.source_id.size = 6

-- Display: Source Id
asx_asxderivatives_t24_itch_v1_14.source_id.display = function(value)
  return "Source Id: "..value
end

-- Dissect: Source Id
asx_asxderivatives_t24_itch_v1_14.source_id.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.source_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxderivatives_t24_itch_v1_14.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.source_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread Trade Price: If a spread-to-spread trade, this will be set to the spread price.

asx_asxderivatives_t24_itch_v1_14.spread_trade_price = {}

-- Size: Spread Trade Price
asx_asxderivatives_t24_itch_v1_14.spread_trade_price.size = 4

-- Parse: Spread Trade Price
asx_asxderivatives_t24_itch_v1_14.spread_trade_price.parse = TvbRange.int

-- Display: Spread Trade Price
asx_asxderivatives_t24_itch_v1_14.spread_trade_price.display = function(value)
  return "Spread Trade Price: "..value
end

-- Dissect: Spread Trade Price
asx_asxderivatives_t24_itch_v1_14.spread_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.spread_trade_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.spread_trade_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.spread_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.spread_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike: Strike price of contract.

asx_asxderivatives_t24_itch_v1_14.strike = {}

-- Size: Strike
asx_asxderivatives_t24_itch_v1_14.strike.size = 4

-- Parse: Strike
asx_asxderivatives_t24_itch_v1_14.strike.parse = TvbRange.uint

-- Display: Strike
asx_asxderivatives_t24_itch_v1_14.strike.display = function(value)
  return "Strike: "..value
end

-- Dissect: Strike
asx_asxderivatives_t24_itch_v1_14.strike.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.strike.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.strike.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.strike.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.strike, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Decimal Position: Position of the decimal point in the price.

asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position = {}

-- Size: Strike Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.size = 1

-- Parse: Strike Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.parse = TvbRange.uint

-- Display: Strike Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.labels = {
  [0] = "Strike Price Decimal Position: Zero Decimals (0)",
  [1] = "Strike Price Decimal Position: One Decimals (1)",
  [2] = "Strike Price Decimal Position: Two Decimals (2)",
  [3] = "Strike Price Decimal Position: Three Decimals (3)",
  [4] = "Strike Price Decimal Position: Four Decimals (4)",
  [5] = "Strike Price Decimal Position: Five Decimals (5)",
  [6] = "Strike Price Decimal Position: Six Decimals (6)",
  [7] = "Strike Price Decimal Position: Seven Decimals (7)",
}

asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.labels[value] or "Strike Price Decimal Position: Unknown("..value..")"
end

-- Dissect: Strike Price Decimal Position
asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.strike_price_decimal_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Fractional Denominator: Denominator of the fractional part.

asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator = {}

-- Size: Strike Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.size = 4

-- Parse: Strike Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.parse = TvbRange.uint

-- Display: Strike Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.display = function(value)
  return "Strike Price Fractional Denominator: "..value
end

-- Dissect: Strike Price Fractional Denominator
asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.strike_price_fractional_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Minimum Tick: Minimum tick size for the Strike Price.

asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick = {}

-- Size: Strike Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.size = 2

-- Parse: Strike Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.parse = TvbRange.uint

-- Display: Strike Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.display = function(value)
  return "Strike Price Minimum Tick: "..value
end

-- Dissect: Strike Price Minimum Tick
asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.strike_price_minimum_tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text Message: Text message.

asx_asxderivatives_t24_itch_v1_14.text_message = {}

-- Size: Text Message
asx_asxderivatives_t24_itch_v1_14.text_message.size = 100

-- Display: Text Message
asx_asxderivatives_t24_itch_v1_14.text_message.display = function(value)
  return "Text Message: "..value
end

-- Dissect: Text Message
asx_asxderivatives_t24_itch_v1_14.text_message.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.text_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = asx_asxderivatives_t24_itch_v1_14.text_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.text_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Traded Volume: Total Traded Volume.

asx_asxderivatives_t24_itch_v1_14.total_traded_volume = {}

-- Size: Total Traded Volume
asx_asxderivatives_t24_itch_v1_14.total_traded_volume.size = 4

-- Parse: Total Traded Volume
asx_asxderivatives_t24_itch_v1_14.total_traded_volume.parse = TvbRange.uint

-- Display: Total Traded Volume
asx_asxderivatives_t24_itch_v1_14.total_traded_volume.display = function(value)
  return "Total Traded Volume: "..value
end

-- Dissect: Total Traded Volume
asx_asxderivatives_t24_itch_v1_14.total_traded_volume.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.total_traded_volume.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.total_traded_volume.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.total_traded_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.total_traded_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Trades: Total Number of Trades.

asx_asxderivatives_t24_itch_v1_14.total_trades = {}

-- Size: Total Trades
asx_asxderivatives_t24_itch_v1_14.total_trades.size = 4

-- Parse: Total Trades
asx_asxderivatives_t24_itch_v1_14.total_trades.parse = TvbRange.uint

-- Display: Total Trades
asx_asxderivatives_t24_itch_v1_14.total_trades.display = function(value)
  return "Total Trades: "..value
end

-- Dissect: Total Trades
asx_asxderivatives_t24_itch_v1_14.total_trades.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.total_trades.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.total_trades.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.total_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.total_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Trade Date of event as applicable, if Event Code is “P” or “R”, applies to all active
-- trade dates.

asx_asxderivatives_t24_itch_v1_14.trade_date = {}

-- Size: Trade Date
asx_asxderivatives_t24_itch_v1_14.trade_date.size = 2

-- Parse: Trade Date
asx_asxderivatives_t24_itch_v1_14.trade_date.parse = TvbRange.uint

-- Display: Trade Date
asx_asxderivatives_t24_itch_v1_14.trade_date.display = function(value)
  return string.format("Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trade Date
asx_asxderivatives_t24_itch_v1_14.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trade_date.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.trade_date.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Price of Trade.

asx_asxderivatives_t24_itch_v1_14.trade_price = {}

-- Size: Trade Price
asx_asxderivatives_t24_itch_v1_14.trade_price.size = 4

-- Parse: Trade Price
asx_asxderivatives_t24_itch_v1_14.trade_price.parse = TvbRange.int

-- Display: Trade Price
asx_asxderivatives_t24_itch_v1_14.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Dissect: Trade Price
asx_asxderivatives_t24_itch_v1_14.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trade_price.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.trade_price.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Side Of Leg: ‘B’ – Order Leg is Buyer, ‘S’ – Order Leg is Seller.

asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg = {}

-- Size: Trade Side Of Leg
asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.size = 1

-- Parse: Trade Side Of Leg
asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.parse = TvbRange.string

-- Display: Trade Side Of Leg
asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.display = function(value)
  return "Trade Side Of Leg: "..value
end

-- Dissect: Trade Side Of Leg
asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_side_of_leg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Side Of Non Custom Order: Side of non-custom order: “B” – is the Buyer, “S” – is the
-- Seller.

asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order = {}

-- Size: Trade Side Of Non Custom Order
asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.size = 1

-- Parse: Trade Side Of Non Custom Order
asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.parse = TvbRange.string

-- Display: Trade Side Of Non Custom Order
asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.display = function(value)
  return "Trade Side Of Non Custom Order: "..value
end

-- Dissect: Trade Side Of Non Custom Order
asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_side_of_non_custom_order, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Trade Type Explanation.

asx_asxderivatives_t24_itch_v1_14.trade_type = {}

-- Size: Trade Type
asx_asxderivatives_t24_itch_v1_14.trade_type.size = 1

-- Parse: Trade Type
asx_asxderivatives_t24_itch_v1_14.trade_type.parse = TvbRange.string

-- Display: Trade Type
asx_asxderivatives_t24_itch_v1_14.trade_type.labels = {
  ["T"] = "Trade Type: Normal (T)",
  ["t"] = "Trade Type: Crossing Normal (t)",
  ["W"] = "Trade Type: Sweeping (W)",
  ["w"] = "Trade Type: Crossing Sweeping (w)",
  ["L"] = "Trade Type: Levelling (L)",
  ["l"] = "Trade Type: Crossing Levelling (l)",
  ["S"] = "Trade Type: Spread To Underlying (S)",
  ["s"] = "Trade Type: Crossing Spread To Underlying (s)",
  ["R"] = "Trade Type: Intra Spread (R)",
  ["r"] = "Trade Type: Crossing Intra Spread (r)",
  ["Q"] = "Trade Type: Inter Spread (Q)",
  ["q"] = "Trade Type: Crossing Inter Spread (q)",
  ["U"] = "Trade Type: Custom (U)",
  ["u"] = "Trade Type: Crossing Custom (u)",
}

asx_asxderivatives_t24_itch_v1_14.trade_type.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
asx_asxderivatives_t24_itch_v1_14.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trade_type.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.trade_type.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Traded Contract Number: Contract Number Field Element Identifier of the underlying Order Book
-- Traded.

asx_asxderivatives_t24_itch_v1_14.traded_contract_number = {}

-- Size: Traded Contract Number
asx_asxderivatives_t24_itch_v1_14.traded_contract_number.size = 4

-- Parse: Traded Contract Number
asx_asxderivatives_t24_itch_v1_14.traded_contract_number.parse = TvbRange.uint

-- Display: Traded Contract Number
asx_asxderivatives_t24_itch_v1_14.traded_contract_number.display = function(value)
  return "Traded Contract Number: "..value
end

-- Dissect: Traded Contract Number
asx_asxderivatives_t24_itch_v1_14.traded_contract_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.traded_contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.traded_contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.traded_contract_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.traded_contract_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Service: A Trading Service session number from 001-999

asx_asxderivatives_t24_itch_v1_14.trading_service = {}

-- Size: Trading Service
asx_asxderivatives_t24_itch_v1_14.trading_service.size = 3

-- Parse: Trading Service
asx_asxderivatives_t24_itch_v1_14.trading_service.parse = TvbRange.string

-- Display: Trading Service
asx_asxderivatives_t24_itch_v1_14.trading_service.display = function(value)
  return "Trading Service: "..value
end

-- Dissect: Trading Service
asx_asxderivatives_t24_itch_v1_14.trading_service.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trading_service.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.trading_service.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.trading_service.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trading_service, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Indicates the current session state for the contract.

asx_asxderivatives_t24_itch_v1_14.trading_status = {}

-- Size: Trading Status
asx_asxderivatives_t24_itch_v1_14.trading_status.size = 1

-- Parse: Trading Status
asx_asxderivatives_t24_itch_v1_14.trading_status.parse = TvbRange.string

-- Display: Trading Status
asx_asxderivatives_t24_itch_v1_14.trading_status.labels = {
  ["p"] = "Trading Status: Pending (p)",
  ["H"] = "Trading Status: Halted (H)",
  ["P"] = "Trading Status: Pre Open (P)",
  ["C"] = "Trading Status: Closed (C)",
  ["l"] = "Trading Status: Levelling (l)",
  ["L"] = "Trading Status: Locked (L)",
  ["O"] = "Trading Status: Opened (O)",
  ["U"] = "Trading Status: Unavailable (U)",
  ["d"] = "Trading Status: Pre Price Discovery (d)",
  ["I"] = "Trading Status: Inactive (I)",
  ["D"] = "Trading Status: Price Discovery (D)",
  ["A"] = "Trading Status: Activated (A)",
  ["R"] = "Trading Status: Regulatory Halt (R)",
}

asx_asxderivatives_t24_itch_v1_14.trading_status.display = function(value)
  return asx_asxderivatives_t24_itch_v1_14.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
asx_asxderivatives_t24_itch_v1_14.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trading_status.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.trading_status.parse(range, ENC_ISO_8859_1)
  local display = asx_asxderivatives_t24_itch_v1_14.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Contract Number: Underlying Future Contract Number (zero if Contract Type “E”).

asx_asxderivatives_t24_itch_v1_14.underlying_contract_number = {}

-- Size: Underlying Contract Number
asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.size = 4

-- Parse: Underlying Contract Number
asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.parse = TvbRange.uint

-- Display: Underlying Contract Number
asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.display = function(value)
  return "Underlying Contract Number: "..value
end

-- Dissect: Underlying Contract Number
asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.underlying_contract_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Voi Trade Date: Trade date to which the VOI information applies.

asx_asxderivatives_t24_itch_v1_14.voi_trade_date = {}

-- Size: Voi Trade Date
asx_asxderivatives_t24_itch_v1_14.voi_trade_date.size = 2

-- Parse: Voi Trade Date
asx_asxderivatives_t24_itch_v1_14.voi_trade_date.parse = TvbRange.uint

-- Display: Voi Trade Date
asx_asxderivatives_t24_itch_v1_14.voi_trade_date.display = function(value)
  return string.format("Voi Trade Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Voi Trade Date
asx_asxderivatives_t24_itch_v1_14.voi_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.voi_trade_date.size
  local range = buffer(offset, length)
  local value = asx_asxderivatives_t24_itch_v1_14.voi_trade_date.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.voi_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.voi_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volatility: Implied 3 decimal volatility for an option, i.e. 12345 is 12.345%.

asx_asxderivatives_t24_itch_v1_14.volatility = {}

-- Size: Volatility
asx_asxderivatives_t24_itch_v1_14.volatility.size = 4

-- Parse: Volatility
asx_asxderivatives_t24_itch_v1_14.volatility.parse = TvbRange.uint

-- Display: Volatility
asx_asxderivatives_t24_itch_v1_14.volatility.display = function(value)
  return "Volatility: "..value
end

-- Translate: Volatility
asx_asxderivatives_t24_itch_v1_14.volatility.translate = function(raw)
  return raw/1000
end

-- Dissect: Volatility
asx_asxderivatives_t24_itch_v1_14.volatility.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.volatility.size
  local range = buffer(offset, length)
  local raw = asx_asxderivatives_t24_itch_v1_14.volatility.parse(range)
  local value = asx_asxderivatives_t24_itch_v1_14.volatility.translate(raw)
  local display = asx_asxderivatives_t24_itch_v1_14.volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.volatility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Aot Lower Price

asx_asxderivatives_t24_itch_v1_14.scaled_aot_lower_price = {}

-- Display: Scaled Aot Lower Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_lower_price.display = function(value)
  return "Scaled Aot Lower Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Aot Lower Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_lower_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.aot_lower_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_aot_lower_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_aot_lower_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.aot_lower_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_lower_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Aot Lower Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_lower_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_aot_lower_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.aot_lower_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Aot Price

asx_asxderivatives_t24_itch_v1_14.scaled_aot_price = {}

-- Display: Scaled Aot Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_price.display = function(value)
  return "Scaled Aot Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Aot Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.aot_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_aot_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_aot_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.aot_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Aot Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_aot_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.aot_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Aot Upper Price

asx_asxderivatives_t24_itch_v1_14.scaled_aot_upper_price = {}

-- Display: Scaled Aot Upper Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_upper_price.display = function(value)
  return "Scaled Aot Upper Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Aot Upper Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_upper_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.aot_upper_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_aot_upper_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_aot_upper_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.aot_upper_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.aot_upper_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Aot Upper Price
asx_asxderivatives_t24_itch_v1_14.scaled_aot_upper_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_aot_upper_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.aot_upper_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Best Ask Price

asx_asxderivatives_t24_itch_v1_14.scaled_best_ask_price = {}

-- Display: Scaled Best Ask Price
asx_asxderivatives_t24_itch_v1_14.scaled_best_ask_price.display = function(value)
  return "Scaled Best Ask Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Best Ask Price
asx_asxderivatives_t24_itch_v1_14.scaled_best_ask_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.best_ask_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_best_ask_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_best_ask_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.best_ask_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.best_ask_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Best Ask Price
asx_asxderivatives_t24_itch_v1_14.scaled_best_ask_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_best_ask_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.best_ask_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Best Bid Price

asx_asxderivatives_t24_itch_v1_14.scaled_best_bid_price = {}

-- Display: Scaled Best Bid Price
asx_asxderivatives_t24_itch_v1_14.scaled_best_bid_price.display = function(value)
  return "Scaled Best Bid Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Best Bid Price
asx_asxderivatives_t24_itch_v1_14.scaled_best_bid_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.best_bid_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_best_bid_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_best_bid_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.best_bid_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.best_bid_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Best Bid Price
asx_asxderivatives_t24_itch_v1_14.scaled_best_bid_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_best_bid_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.best_bid_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Equilibrium Price

asx_asxderivatives_t24_itch_v1_14.scaled_equilibrium_price = {}

-- Display: Scaled Equilibrium Price
asx_asxderivatives_t24_itch_v1_14.scaled_equilibrium_price.display = function(value)
  return "Scaled Equilibrium Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Equilibrium Price
asx_asxderivatives_t24_itch_v1_14.scaled_equilibrium_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.equilibrium_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_equilibrium_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_equilibrium_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.equilibrium_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.equilibrium_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Equilibrium Price
asx_asxderivatives_t24_itch_v1_14.scaled_equilibrium_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_equilibrium_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.equilibrium_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Etr Lower Price

asx_asxderivatives_t24_itch_v1_14.scaled_etr_lower_price = {}

-- Display: Scaled Etr Lower Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_lower_price.display = function(value)
  return "Scaled Etr Lower Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Etr Lower Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_lower_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.etr_lower_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_etr_lower_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_etr_lower_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.etr_lower_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_lower_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Etr Lower Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_lower_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_etr_lower_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.etr_lower_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Etr Price

asx_asxderivatives_t24_itch_v1_14.scaled_etr_price = {}

-- Display: Scaled Etr Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_price.display = function(value)
  return "Scaled Etr Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Etr Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.etr_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_etr_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_etr_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.etr_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Etr Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_etr_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.etr_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Etr Upper Price

asx_asxderivatives_t24_itch_v1_14.scaled_etr_upper_price = {}

-- Display: Scaled Etr Upper Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_upper_price.display = function(value)
  return "Scaled Etr Upper Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Etr Upper Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_upper_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.etr_upper_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_etr_upper_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_etr_upper_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.etr_upper_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.etr_upper_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Etr Upper Price
asx_asxderivatives_t24_itch_v1_14.scaled_etr_upper_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_etr_upper_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.etr_upper_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Highest Trade

asx_asxderivatives_t24_itch_v1_14.scaled_highest_trade = {}

-- Display: Scaled Highest Trade
asx_asxderivatives_t24_itch_v1_14.scaled_highest_trade.display = function(value)
  return "Scaled Highest Trade: " .. string.format("%.15g", value)
end

-- Composite: Scaled Highest Trade
asx_asxderivatives_t24_itch_v1_14.scaled_highest_trade.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.highest_trade.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_highest_trade.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_highest_trade, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.highest_trade.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.highest_trade, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Highest Trade
asx_asxderivatives_t24_itch_v1_14.scaled_highest_trade.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_highest_trade.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.highest_trade.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Last Trade

asx_asxderivatives_t24_itch_v1_14.scaled_last_trade = {}

-- Display: Scaled Last Trade
asx_asxderivatives_t24_itch_v1_14.scaled_last_trade.display = function(value)
  return "Scaled Last Trade: " .. string.format("%.15g", value)
end

-- Composite: Scaled Last Trade
asx_asxderivatives_t24_itch_v1_14.scaled_last_trade.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.last_trade.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_last_trade.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_last_trade, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.last_trade.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.last_trade, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Last Trade
asx_asxderivatives_t24_itch_v1_14.scaled_last_trade.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_last_trade.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.last_trade.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Lowest Trade

asx_asxderivatives_t24_itch_v1_14.scaled_lowest_trade = {}

-- Display: Scaled Lowest Trade
asx_asxderivatives_t24_itch_v1_14.scaled_lowest_trade.display = function(value)
  return "Scaled Lowest Trade: " .. string.format("%.15g", value)
end

-- Composite: Scaled Lowest Trade
asx_asxderivatives_t24_itch_v1_14.scaled_lowest_trade.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.lowest_trade.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_lowest_trade.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_lowest_trade, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.lowest_trade.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.lowest_trade, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Lowest Trade
asx_asxderivatives_t24_itch_v1_14.scaled_lowest_trade.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_lowest_trade.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.lowest_trade.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

asx_asxderivatives_t24_itch_v1_14.timestamp = {}

-- Translate: Timestamp
asx_asxderivatives_t24_itch_v1_14.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
asx_asxderivatives_t24_itch_v1_14.timestamp.display = function(nanoseconds, stored_second)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = asx_asxderivatives_t24_itch_v1_14.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
asx_asxderivatives_t24_itch_v1_14.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = asx_asxderivatives_t24_itch_v1_14.timestamp.translate(nanoseconds, stored_second)
  local display = asx_asxderivatives_t24_itch_v1_14.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.timestamp, range, value, display)

  asx_asxderivatives_t24_itch_v1_14.second.generated(stored_second, range, packet, parent)

  display = asx_asxderivatives_t24_itch_v1_14.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
asx_asxderivatives_t24_itch_v1_14.timestamp.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.timestamp_format ~= 0 then
    local stored_second = asx_asxderivatives_t24_itch_v1_14.second.current

    if stored_second ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.nanoseconds.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Opening Trade

asx_asxderivatives_t24_itch_v1_14.scaled_opening_trade = {}

-- Display: Scaled Opening Trade
asx_asxderivatives_t24_itch_v1_14.scaled_opening_trade.display = function(value)
  return "Scaled Opening Trade: " .. string.format("%.15g", value)
end

-- Composite: Scaled Opening Trade
asx_asxderivatives_t24_itch_v1_14.scaled_opening_trade.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.opening_trade.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_opening_trade.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_opening_trade, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.opening_trade.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.opening_trade, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Opening Trade
asx_asxderivatives_t24_itch_v1_14.scaled_opening_trade.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_opening_trade.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.opening_trade.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Price

asx_asxderivatives_t24_itch_v1_14.scaled_price = {}

-- Display: Scaled Price
asx_asxderivatives_t24_itch_v1_14.scaled_price.display = function(value)
  return "Scaled Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price
asx_asxderivatives_t24_itch_v1_14.scaled_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Price
asx_asxderivatives_t24_itch_v1_14.scaled_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Prior Day Settlement

asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement = {}

-- Display: Scaled Prior Day Settlement
asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display = function(value)
  return "Scaled Prior Day Settlement: " .. string.format("%.15g", value)
end

-- Display: Scaled Prior Day Settlement with an unrecognised code
asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display_uncoded = function(value)
  return "Scaled Prior Day Settlement: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Prior Day Settlement
asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if price_decimal_position == 0 then
    value = mantissa
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  elseif price_decimal_position == 1 then
    value = mantissa / (10 ^ 1)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  elseif price_decimal_position == 2 then
    value = mantissa / (10 ^ 2)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  elseif price_decimal_position == 3 then
    value = mantissa / (10 ^ 3)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  elseif price_decimal_position == 4 then
    value = mantissa / (10 ^ 4)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  elseif price_decimal_position == 5 then
    value = mantissa / (10 ^ 5)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  elseif price_decimal_position == 6 then
    value = mantissa / (10 ^ 6)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  elseif price_decimal_position == 7 then
    value = mantissa / (10 ^ 7)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display(value)
  else
    value = mantissa
    display = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_prior_day_settlement, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.prior_day_settlement, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Settlement Price

asx_asxderivatives_t24_itch_v1_14.scaled_settlement_price = {}

-- Display: Scaled Settlement Price
asx_asxderivatives_t24_itch_v1_14.scaled_settlement_price.display = function(value)
  return "Scaled Settlement Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Settlement Price
asx_asxderivatives_t24_itch_v1_14.scaled_settlement_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.settlement_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_settlement_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_settlement_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.settlement_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.settlement_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Settlement Price
asx_asxderivatives_t24_itch_v1_14.scaled_settlement_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_settlement_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.settlement_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Spread Trade Price

asx_asxderivatives_t24_itch_v1_14.scaled_spread_trade_price = {}

-- Display: Scaled Spread Trade Price
asx_asxderivatives_t24_itch_v1_14.scaled_spread_trade_price.display = function(value)
  return "Scaled Spread Trade Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Spread Trade Price
asx_asxderivatives_t24_itch_v1_14.scaled_spread_trade_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.spread_trade_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_spread_trade_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_spread_trade_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.spread_trade_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.spread_trade_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Spread Trade Price
asx_asxderivatives_t24_itch_v1_14.scaled_spread_trade_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_spread_trade_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.spread_trade_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Strike

asx_asxderivatives_t24_itch_v1_14.scaled_strike = {}

-- Display: Scaled Strike
asx_asxderivatives_t24_itch_v1_14.scaled_strike.display = function(value)
  return "Scaled Strike: " .. string.format("%.15g", value)
end

-- Display: Scaled Strike with an unrecognised code
asx_asxderivatives_t24_itch_v1_14.scaled_strike.display_uncoded = function(value)
  return "Scaled Strike: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Strike
asx_asxderivatives_t24_itch_v1_14.scaled_strike.dissect = function(buffer, offset, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.strike.size
  local range = buffer(offset, length)
  local mantissa = range:uint()
  local strike_price_decimal_position = buffer(offset + length + asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.size + asx_asxderivatives_t24_itch_v1_14.price_decimal_position.size + asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.size + asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.size, asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.size):uint()

  local value
  local display
  if strike_price_decimal_position == 0 then
    value = mantissa
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  elseif strike_price_decimal_position == 1 then
    value = mantissa / (10 ^ 1)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  elseif strike_price_decimal_position == 2 then
    value = mantissa / (10 ^ 2)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  elseif strike_price_decimal_position == 3 then
    value = mantissa / (10 ^ 3)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  elseif strike_price_decimal_position == 4 then
    value = mantissa / (10 ^ 4)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  elseif strike_price_decimal_position == 5 then
    value = mantissa / (10 ^ 5)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  elseif strike_price_decimal_position == 6 then
    value = mantissa / (10 ^ 6)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  elseif strike_price_decimal_position == 7 then
    value = mantissa / (10 ^ 7)
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display(value)
  else
    value = mantissa
    display = asx_asxderivatives_t24_itch_v1_14.scaled_strike.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_strike, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.strike.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.strike, range, mantissa, mantissa_display)

  local strike_price_decimal_position_entry = tree.add(field_tree, "Strike Price Decimal Position: " .. tostring(strike_price_decimal_position))
  tree.set_generated(strike_price_decimal_position_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Trade Price

asx_asxderivatives_t24_itch_v1_14.scaled_trade_price = {}

-- Display: Scaled Trade Price
asx_asxderivatives_t24_itch_v1_14.scaled_trade_price.display = function(value)
  return "Scaled Trade Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Trade Price
asx_asxderivatives_t24_itch_v1_14.scaled_trade_price.composite = function(buffer, offset, record, packet, parent)
  local length = asx_asxderivatives_t24_itch_v1_14.trade_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local value = mantissa / (10 ^ record.price_decimal_position)
  local display = asx_asxderivatives_t24_itch_v1_14.scaled_trade_price.display(value)
  local field_tree = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.scaled_trade_price, range, value, display)
  local mantissa_display = asx_asxderivatives_t24_itch_v1_14.trade_price.display(mantissa)

  tree.add(field_tree, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_price, range, mantissa, mantissa_display)

  local price_decimal_position_entry = tree.add(field_tree, "Price Decimal Position: " .. tostring(record.price_decimal_position))
  tree.set_generated(price_decimal_position_entry)

  return offset + length, value
end

-- Dissect: Scaled Trade Price
asx_asxderivatives_t24_itch_v1_14.scaled_trade_price.dissect = function(buffer, offset, packet, parent)
  if asx_asxderivatives_t24_itch_v1_14.format_decimals then
    local record = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.current
    if record ~= nil and record.price_decimal_position ~= nil then
      return asx_asxderivatives_t24_itch_v1_14.scaled_trade_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return asx_asxderivatives_t24_itch_v1_14.trade_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Asx AsxDerivatives T24 Itch 1.14
-----------------------------------------------------------------------

-- ***********************************************************************
-- Volume And Open Interest Message: ASX Trade24 disseminates volume and open interest information
-- for each trade date. The VOI Trade Date indicates the trade date to which the information
-- applies.

asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message = {}

-- Size: Volume And Open Interest Message
asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.cumulative_volume.size + 
  asx_asxderivatives_t24_itch_v1_14.open_interest.size + 
  asx_asxderivatives_t24_itch_v1_14.voi_trade_date.size

-- Display: Volume And Open Interest Message
asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Volume And Open Interest Message
asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Cumulative Volume: Numeric
  index, cumulative_volume = asx_asxderivatives_t24_itch_v1_14.cumulative_volume.dissect(buffer, index, packet, parent)

  -- Open Interest: Numeric
  index, open_interest = asx_asxderivatives_t24_itch_v1_14.open_interest.dissect(buffer, index, packet, parent)

  -- Voi Trade Date: Numeric
  index, voi_trade_date = asx_asxderivatives_t24_itch_v1_14.voi_trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Volume And Open Interest Message
asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.volume_and_open_interest_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Anomalous Order Threshold Publish Message: ASX Trade24 reports this message to inform the market
-- of setting, zeroing or adjusting the Extreme Trade Range price (ETR), the Anomalous Order
-- Threshold price (AOT) and the associated ranges for a contract that requires Market Integrity
-- Rules enforcement.

asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message = {}

-- Size: Anomalous Order Threshold Publish Message
asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.aot_price.size + 
  asx_asxderivatives_t24_itch_v1_14.aot_upper_price.size + 
  asx_asxderivatives_t24_itch_v1_14.aot_lower_price.size + 
  asx_asxderivatives_t24_itch_v1_14.etr_price.size + 
  asx_asxderivatives_t24_itch_v1_14.etr_upper_price.size + 
  asx_asxderivatives_t24_itch_v1_14.etr_lower_price.size

-- Display: Anomalous Order Threshold Publish Message
asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Anomalous Order Threshold Publish Message
asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Aot Price: Price
  index, aot_price = asx_asxderivatives_t24_itch_v1_14.scaled_aot_price.dissect(buffer, index, packet, parent)

  -- Aot Upper Price: Price
  index, aot_upper_price = asx_asxderivatives_t24_itch_v1_14.scaled_aot_upper_price.dissect(buffer, index, packet, parent)

  -- Aot Lower Price: Price
  index, aot_lower_price = asx_asxderivatives_t24_itch_v1_14.scaled_aot_lower_price.dissect(buffer, index, packet, parent)

  -- Etr Price: Price
  index, etr_price = asx_asxderivatives_t24_itch_v1_14.scaled_etr_price.dissect(buffer, index, packet, parent)

  -- Etr Upper Price: Price
  index, etr_upper_price = asx_asxderivatives_t24_itch_v1_14.scaled_etr_upper_price.dissect(buffer, index, packet, parent)

  -- Etr Lower Price: Price
  index, etr_lower_price = asx_asxderivatives_t24_itch_v1_14.scaled_etr_lower_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Anomalous Order Threshold Publish Message
asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.anomalous_order_threshold_publish_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request For Quote Message: ASX Trade24 disseminates anonymous non-custom RFQs from the market.

asx_asxderivatives_t24_itch_v1_14.request_for_quote_message = {}

-- Size: Request For Quote Message
asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.price.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size

-- Display: Request For Quote Message
asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request For Quote Message
asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxderivatives_t24_itch_v1_14.scaled_price.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request For Quote Message
asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.request_for_quote_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ad Hoc Text Message: ASX Trade24 disseminates text messages to inform the market of ad hoc
-- events.

asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message = {}

-- Size: Ad Hoc Text Message
asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.source_id.size + 
  asx_asxderivatives_t24_itch_v1_14.text_message.size

-- Display: Ad Hoc Text Message
asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ad Hoc Text Message
asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Source Id: Alpha
  index, source_id = asx_asxderivatives_t24_itch_v1_14.source_id.dissect(buffer, index, packet, parent)

  -- Text Message: Alpha
  index, text_message = asx_asxderivatives_t24_itch_v1_14.text_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ad Hoc Text Message
asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.ad_hoc_text_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Settlement Message: ASX Trade24 disseminates settlement prices for all future and option
-- contracts in two instalments, an interim and then a final. When the contract moves to the next
-- trade date, the Future Symbol Directory or Option Symbol Directory message will reflect the final
-- settlement price reported from the previous trade date in the prior day settlement field.

asx_asxderivatives_t24_itch_v1_14.market_settlement_message = {}

-- Size: Market Settlement Message
asx_asxderivatives_t24_itch_v1_14.market_settlement_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.settlement_price.size + 
  asx_asxderivatives_t24_itch_v1_14.volatility.size + 
  asx_asxderivatives_t24_itch_v1_14.settlement_type.size

-- Display: Market Settlement Message
asx_asxderivatives_t24_itch_v1_14.market_settlement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Settlement Message
asx_asxderivatives_t24_itch_v1_14.market_settlement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = asx_asxderivatives_t24_itch_v1_14.scaled_settlement_price.dissect(buffer, index, packet, parent)

  -- Volatility: Numeric
  index, volatility = asx_asxderivatives_t24_itch_v1_14.volatility.dissect(buffer, index, packet, parent)

  -- Settlement Type: Alpha
  index, settlement_type = asx_asxderivatives_t24_itch_v1_14.settlement_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Settlement Message
asx_asxderivatives_t24_itch_v1_14.market_settlement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.market_settlement_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.market_settlement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.market_settlement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.market_settlement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Updates: Bitwise flags indicating which fields have been adjusted

asx_asxderivatives_t24_itch_v1_14.market_updates = {}

-- Size: Market Updates
asx_asxderivatives_t24_itch_v1_14.market_updates.size = 1

-- Parse: Market Updates
asx_asxderivatives_t24_itch_v1_14.market_updates.parse = TvbRange.le_uint

-- Display: Market Updates
asx_asxderivatives_t24_itch_v1_14.market_updates.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Opening Trade Price flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Opening Trade Price"
  end
  -- Is Highest Traded Price flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Highest Traded Price"
  end
  -- Is Lowest Traded Price flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Lowest Traded Price"
  end
  -- Is Total Traded Volume and Total Trades flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Total Traded Volume and Total Trades"
  end
  -- Is Last Traded Price flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Last Traded Price"
  end
  -- Is Last Traded Volume flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Last Traded Volume"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Updates
asx_asxderivatives_t24_itch_v1_14.market_updates.bits = function(range, value, packet, parent)

  -- Opening Trade Price: 1 Bit
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.opening_trade_price, range, value)

  -- Highest Traded Price: 1 Bit
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.highest_traded_price, range, value)

  -- Lowest Traded Price: 1 Bit
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.lowest_traded_price, range, value)

  -- Total Traded Volume and Total Trades: 1 Bit
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.total_traded_volume_and_total_trades, range, value)

  -- Last Traded Price: 1 Bit
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.last_traded_price, range, value)

  -- Last Traded Volume: 1 Bit
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.last_traded_volume, range, value)

  -- All Fields: 2 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.all_fields, range, value)
end

-- Dissect: Market Updates
asx_asxderivatives_t24_itch_v1_14.market_updates.dissect = function(buffer, offset, packet, parent)
  local size = asx_asxderivatives_t24_itch_v1_14.market_updates.size
  local range = buffer(offset, size)
  local value = asx_asxderivatives_t24_itch_v1_14.market_updates.parse(range)
  local display = asx_asxderivatives_t24_itch_v1_14.market_updates.display(range, value, packet, parent)
  local element = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.market_updates, range, display)

  if show.structs then
    asx_asxderivatives_t24_itch_v1_14.market_updates.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Open High Low Last Trade Adjustment Message: ASX Trade24 disseminates market trade price
-- adjustments where the exchange operator modifies the open, high, low, last, last volume, total
-- traded volume or total number of trades (usually due to a trade cancellation) or the product
-- resets the open, high, low, last, last volume when it moves to the next session within the trade
-- date. Each price is re-distributed with the Market Updates bitwise flags indicating which fields
-- have been adjusted. This message is also issued during a snapshot download to enable the
-- requestor to generate an up-to-date market image without having to regenerate from previous
-- trades and market trade adjustment messages.

asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message = {}

-- Size: Open High Low Last Trade Adjustment Message
asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.opening_trade.size + 
  asx_asxderivatives_t24_itch_v1_14.highest_trade.size + 
  asx_asxderivatives_t24_itch_v1_14.lowest_trade.size + 
  asx_asxderivatives_t24_itch_v1_14.last_trade.size + 
  asx_asxderivatives_t24_itch_v1_14.last_volume.size + 
  asx_asxderivatives_t24_itch_v1_14.total_traded_volume.size + 
  asx_asxderivatives_t24_itch_v1_14.total_trades.size + 
  asx_asxderivatives_t24_itch_v1_14.market_updates.size

-- Display: Open High Low Last Trade Adjustment Message
asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open High Low Last Trade Adjustment Message
asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Opening Trade: Price
  index, opening_trade = asx_asxderivatives_t24_itch_v1_14.scaled_opening_trade.dissect(buffer, index, packet, parent)

  -- Highest Trade: Price
  index, highest_trade = asx_asxderivatives_t24_itch_v1_14.scaled_highest_trade.dissect(buffer, index, packet, parent)

  -- Lowest Trade: Price
  index, lowest_trade = asx_asxderivatives_t24_itch_v1_14.scaled_lowest_trade.dissect(buffer, index, packet, parent)

  -- Last Trade: Price
  index, last_trade = asx_asxderivatives_t24_itch_v1_14.scaled_last_trade.dissect(buffer, index, packet, parent)

  -- Last Volume: Numeric
  index, last_volume = asx_asxderivatives_t24_itch_v1_14.last_volume.dissect(buffer, index, packet, parent)

  -- Total Traded Volume: Numeric
  index, total_traded_volume = asx_asxderivatives_t24_itch_v1_14.total_traded_volume.dissect(buffer, index, packet, parent)

  -- Total Trades: Numeric
  index, total_trades = asx_asxderivatives_t24_itch_v1_14.total_trades.dissect(buffer, index, packet, parent)

  -- Market Updates: Struct of 7 fields
  index, market_updates = asx_asxderivatives_t24_itch_v1_14.market_updates.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open High Low Last Trade Adjustment Message
asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.open_high_low_last_trade_adjustment_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equilibrium Price Auction Info Message: ASX Trade24 disseminates equilibrium prices during a
-- price discovery period. As orders are added, modified, cancelled or deleted a message will be
-- reported informing the market the potential opening price.

asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message = {}

-- Size: Equilibrium Price Auction Info Message
asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.equilibrium_price.size + 
  asx_asxderivatives_t24_itch_v1_14.best_bid_price.size + 
  asx_asxderivatives_t24_itch_v1_14.best_ask_price.size + 
  asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.size

-- Display: Equilibrium Price Auction Info Message
asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equilibrium Price Auction Info Message
asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Equilibrium Price: Price
  index, equilibrium_price = asx_asxderivatives_t24_itch_v1_14.scaled_equilibrium_price.dissect(buffer, index, packet, parent)

  -- Best Bid Price: Price
  index, best_bid_price = asx_asxderivatives_t24_itch_v1_14.scaled_best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Ask Price: Price
  index, best_ask_price = asx_asxderivatives_t24_itch_v1_14.scaled_best_ask_price.dissect(buffer, index, packet, parent)

  -- Best Bid Quantity: Numeric
  index, best_bid_quantity = asx_asxderivatives_t24_itch_v1_14.best_bid_quantity.dissect(buffer, index, packet, parent)

  -- Best Ask Quantity: Numeric
  index, best_ask_quantity = asx_asxderivatives_t24_itch_v1_14.best_ask_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equilibrium Price Auction Info Message
asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.equilibrium_price_auction_info_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancellation Message: This message is sent whenever a trade is cancelled by exchange
-- operations. This message does not affect any resting orders and is more for Information purposes.
-- Adjustments to the Open, High, Low, Last will be performed as separate action using the Open,
-- High, Low, Last Trade Adjustment message.

asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message = {}

-- Size: Trade Cancellation Message
asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.match_number.size

-- Display: Trade Cancellation Message
asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancellation Message
asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = asx_asxderivatives_t24_itch_v1_14.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancellation Message
asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_cancellation_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Custom Market Trade Message: This message is sent whenever a resting custom market order is
-- matched with a resting non-custom market order executed in whole or in part at a price that could
-- be different from the initial display price(s) such as spreading orders. Since the execution
-- price could be different than the display price of the original Order Added, a trade price field
-- is included within the execution message.

asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message = {}

-- Size: Custom Market Trade Message
asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_type.size + 
  asx_asxderivatives_t24_itch_v1_14.match_number.size + 
  asx_asxderivatives_t24_itch_v1_14.executed_quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_price.size + 
  asx_asxderivatives_t24_itch_v1_14.traded_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.size + 
  asx_asxderivatives_t24_itch_v1_14.printable.size

-- Display: Custom Market Trade Message
asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Custom Market Trade Message
asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Quantity Remaining: Numeric
  index, quantity_remaining = asx_asxderivatives_t24_itch_v1_14.quantity_remaining.dissect(buffer, index, packet, parent)

  -- Custom Market Order Number: Numeric
  index, custom_market_order_number = asx_asxderivatives_t24_itch_v1_14.custom_market_order_number.dissect(buffer, index, packet, parent)

  -- Custom Market Quantity Remaining: Numeric
  index, custom_market_quantity_remaining = asx_asxderivatives_t24_itch_v1_14.custom_market_quantity_remaining.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = asx_asxderivatives_t24_itch_v1_14.trade_type.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = asx_asxderivatives_t24_itch_v1_14.match_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxderivatives_t24_itch_v1_14.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxderivatives_t24_itch_v1_14.trade_price.dissect(buffer, index, packet, parent)

  -- Traded Contract Number: Numeric
  index, traded_contract_number = asx_asxderivatives_t24_itch_v1_14.traded_contract_number.dissect(buffer, index, packet, parent)

  -- Trade Side Of Non Custom Order: Alpha
  index, trade_side_of_non_custom_order = asx_asxderivatives_t24_itch_v1_14.trade_side_of_non_custom_order.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = asx_asxderivatives_t24_itch_v1_14.printable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Custom Market Trade Message
asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_trade_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Custom Market Executed Message: This message is sent whenever the open leg of a resting custom
-- market order is traded in whole or in part.

asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message = {}

-- Size: Custom Market Executed Message
asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_type.size + 
  asx_asxderivatives_t24_itch_v1_14.match_number.size + 
  asx_asxderivatives_t24_itch_v1_14.executed_quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_price.size + 
  asx_asxderivatives_t24_itch_v1_14.traded_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.size + 
  asx_asxderivatives_t24_itch_v1_14.printable.size

-- Display: Custom Market Executed Message
asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Custom Market Executed Message
asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Quantity Remaining: Numeric
  index, quantity_remaining = asx_asxderivatives_t24_itch_v1_14.quantity_remaining.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = asx_asxderivatives_t24_itch_v1_14.trade_type.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = asx_asxderivatives_t24_itch_v1_14.match_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxderivatives_t24_itch_v1_14.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxderivatives_t24_itch_v1_14.trade_price.dissect(buffer, index, packet, parent)

  -- Traded Contract Number: Numeric
  index, traded_contract_number = asx_asxderivatives_t24_itch_v1_14.traded_contract_number.dissect(buffer, index, packet, parent)

  -- Trade Side Of Leg: Alpha
  index, trade_side_of_leg = asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = asx_asxderivatives_t24_itch_v1_14.printable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Custom Market Executed Message
asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_executed_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Spread Execution Chain Message: This message is sent whenever two resting orders of
-- different contracts are executed in whole or in part at a price different from the initial
-- display price(s) such as sweeping or spreading orders. Since the execution price is different
-- than the display price of the original Add Order, a trade price field is included within the
-- execution message.

asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message = {}

-- Size: Trade Spread Execution Chain Message
asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side_of_buyer.size + 
  asx_asxderivatives_t24_itch_v1_14.buyer_order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.seller_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side_of_seller.size + 
  asx_asxderivatives_t24_itch_v1_14.selling_order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_type.size + 
  asx_asxderivatives_t24_itch_v1_14.match_number.size + 
  asx_asxderivatives_t24_itch_v1_14.executed_quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_price.size + 
  asx_asxderivatives_t24_itch_v1_14.traded_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.spread_trade_price.size + 
  asx_asxderivatives_t24_itch_v1_14.printable.size

-- Display: Trade Spread Execution Chain Message
asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Spread Execution Chain Message
asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Buyer Contract Number: Numeric
  index, buyer_contract_number = asx_asxderivatives_t24_itch_v1_14.buyer_contract_number.dissect(buffer, index, packet, parent)

  -- Side Of Buyer: Alpha
  index, side_of_buyer = asx_asxderivatives_t24_itch_v1_14.side_of_buyer.dissect(buffer, index, packet, parent)

  -- Buyer Order Number: Numeric
  index, buyer_order_number = asx_asxderivatives_t24_itch_v1_14.buyer_order_number.dissect(buffer, index, packet, parent)

  -- Buyer Quantity Remaining: Numeric
  index, buyer_quantity_remaining = asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.dissect(buffer, index, packet, parent)

  -- Seller Contract Number: Numeric
  index, seller_contract_number = asx_asxderivatives_t24_itch_v1_14.seller_contract_number.dissect(buffer, index, packet, parent)

  -- Side Of Seller: Alpha
  index, side_of_seller = asx_asxderivatives_t24_itch_v1_14.side_of_seller.dissect(buffer, index, packet, parent)

  -- Selling Order Number: Numeric
  index, selling_order_number = asx_asxderivatives_t24_itch_v1_14.selling_order_number.dissect(buffer, index, packet, parent)

  -- Seller Quantity Remaining: Numeric
  index, seller_quantity_remaining = asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = asx_asxderivatives_t24_itch_v1_14.trade_type.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = asx_asxderivatives_t24_itch_v1_14.match_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxderivatives_t24_itch_v1_14.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxderivatives_t24_itch_v1_14.trade_price.dissect(buffer, index, packet, parent)

  -- Traded Contract Number: Numeric
  index, traded_contract_number = asx_asxderivatives_t24_itch_v1_14.traded_contract_number.dissect(buffer, index, packet, parent)

  -- Spread Trade Price: Price
  index, spread_trade_price = asx_asxderivatives_t24_itch_v1_14.spread_trade_price.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = asx_asxderivatives_t24_itch_v1_14.printable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Spread Execution Chain Message
asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.trade_spread_execution_chain_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spread Executed Message: This message is sent whenever the open leg of a resting spread order is
-- traded in whole or in part where the price and the contract number will be different than the
-- traded contract number. It is possible to receive several Spread Executed messages for the same
-- order number if that order is executed in several parts.

asx_asxderivatives_t24_itch_v1_14.spread_executed_message = {}

-- Size: Spread Executed Message
asx_asxderivatives_t24_itch_v1_14.spread_executed_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_type.size + 
  asx_asxderivatives_t24_itch_v1_14.match_number.size + 
  asx_asxderivatives_t24_itch_v1_14.executed_quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_price.size + 
  asx_asxderivatives_t24_itch_v1_14.traded_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.spread_trade_price.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.size + 
  asx_asxderivatives_t24_itch_v1_14.printable.size

-- Display: Spread Executed Message
asx_asxderivatives_t24_itch_v1_14.spread_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Executed Message
asx_asxderivatives_t24_itch_v1_14.spread_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Quantity Remaining: Numeric
  index, quantity_remaining = asx_asxderivatives_t24_itch_v1_14.quantity_remaining.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = asx_asxderivatives_t24_itch_v1_14.trade_type.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = asx_asxderivatives_t24_itch_v1_14.match_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxderivatives_t24_itch_v1_14.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxderivatives_t24_itch_v1_14.trade_price.dissect(buffer, index, packet, parent)

  -- Traded Contract Number: Numeric
  index, traded_contract_number = asx_asxderivatives_t24_itch_v1_14.traded_contract_number.dissect(buffer, index, packet, parent)

  -- Spread Trade Price: Price
  index, spread_trade_price = asx_asxderivatives_t24_itch_v1_14.scaled_spread_trade_price.dissect(buffer, index, packet, parent)

  -- Trade Side Of Leg: Alpha
  index, trade_side_of_leg = asx_asxderivatives_t24_itch_v1_14.trade_side_of_leg.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = asx_asxderivatives_t24_itch_v1_14.printable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Executed Message
asx_asxderivatives_t24_itch_v1_14.spread_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.spread_executed_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.spread_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.spread_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.spread_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: This message is sent whenever two resting orders of the same
-- contract are executed. This can occur in two circumstances: During levelling in whole or in part
-- at a price that could be different from one or both resting order prices.

asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.buying_order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.selling_order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_type.size + 
  asx_asxderivatives_t24_itch_v1_14.match_number.size + 
  asx_asxderivatives_t24_itch_v1_14.executed_quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_price.size

-- Display: Order Executed With Price Message
asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Buying Order Number: Numeric
  index, buying_order_number = asx_asxderivatives_t24_itch_v1_14.buying_order_number.dissect(buffer, index, packet, parent)

  -- Buyer Quantity Remaining: Numeric
  index, buyer_quantity_remaining = asx_asxderivatives_t24_itch_v1_14.buyer_quantity_remaining.dissect(buffer, index, packet, parent)

  -- Selling Order Number: Numeric
  index, selling_order_number = asx_asxderivatives_t24_itch_v1_14.selling_order_number.dissect(buffer, index, packet, parent)

  -- Seller Quantity Remaining: Numeric
  index, seller_quantity_remaining = asx_asxderivatives_t24_itch_v1_14.seller_quantity_remaining.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = asx_asxderivatives_t24_itch_v1_14.trade_type.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = asx_asxderivatives_t24_itch_v1_14.match_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxderivatives_t24_itch_v1_14.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxderivatives_t24_itch_v1_14.scaled_trade_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: This message is sent whenever a resting order of the book is executed in
-- whole or in part where the price and contract number of the order and trade are the same. It is
-- possible to receive several Order Executed messages for the same order reference number if that
-- order is executed in several parts.

asx_asxderivatives_t24_itch_v1_14.order_executed_message = {}

-- Size: Order Executed Message
asx_asxderivatives_t24_itch_v1_14.order_executed_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity_remaining.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_type.size + 
  asx_asxderivatives_t24_itch_v1_14.match_number.size + 
  asx_asxderivatives_t24_itch_v1_14.executed_quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_price.size

-- Display: Order Executed Message
asx_asxderivatives_t24_itch_v1_14.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
asx_asxderivatives_t24_itch_v1_14.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Quantity Remaining: Numeric
  index, quantity_remaining = asx_asxderivatives_t24_itch_v1_14.quantity_remaining.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = asx_asxderivatives_t24_itch_v1_14.trade_type.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = asx_asxderivatives_t24_itch_v1_14.match_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = asx_asxderivatives_t24_itch_v1_14.executed_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = asx_asxderivatives_t24_itch_v1_14.scaled_trade_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
asx_asxderivatives_t24_itch_v1_14.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_executed_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Custom Market Order Deleted Message: This message is sent whenever an order in the custom market
-- book is cancelled by the owner, expired, cancelled by the exchange or purged. All remaining
-- volume is no longer accessible so the order must be removed from the book. A Custom Market Order
-- Deleted message is not sent when an order has traded out.

asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message = {}

-- Size: Custom Market Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size

-- Display: Custom Market Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Custom Market Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Custom Market Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_deleted_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Custom Market Order Replaced Message: This message is sent whenever an order in the custom market
-- book has been modified for volume. Custom market order modification messages always include the
-- Order Number of the Custom Market Order Added to which the update applies. To determine the
-- current display volume for an order, subscribers must replace the original volume stated in the
-- Custom Market Order Added message with the quantity stated in the Custom Market Order Replaced
-- message of the same order number.

asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message = {}

-- Size: Custom Market Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.order_book_priority.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size

-- Display: Custom Market Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Custom Market Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Order Book Priority: Numeric
  index, order_book_priority = asx_asxderivatives_t24_itch_v1_14.order_book_priority.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Custom Market Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_replaced_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Contract Legs

asx_asxderivatives_t24_itch_v1_14.contract_legs = {}

-- Size: Contract Legs
asx_asxderivatives_t24_itch_v1_14.contract_legs.size =
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.ratio.size + 
  asx_asxderivatives_t24_itch_v1_14.price.size

-- Display: Contract Legs
asx_asxderivatives_t24_itch_v1_14.contract_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Legs
asx_asxderivatives_t24_itch_v1_14.contract_legs.fields = function(buffer, offset, packet, parent, contract_legs_index)
  local index = offset

  -- Implicit Contract Legs Index
  if contract_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_legs_index, contract_legs_index)
    tree.set_generated(iteration)
  end

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Ratio: Numeric
  index, ratio = asx_asxderivatives_t24_itch_v1_14.ratio.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxderivatives_t24_itch_v1_14.scaled_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Legs
asx_asxderivatives_t24_itch_v1_14.contract_legs.dissect = function(buffer, offset, packet, parent, contract_legs_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.contract_legs, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.contract_legs.fields(buffer, offset, packet, parent, contract_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.contract_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.contract_legs.fields(buffer, offset, packet, parent, contract_legs_index)
  end
end

-- ***********************************************************************
-- Custom Market Order Added Message: Any resting Custom Market Order that trades will be reported
-- using the Custom Market Executed or Custom Market Trade message.

asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message = {}

-- Size: Custom Market Order Added Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.order_book_priority.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.legs.size + 
  6 * asx_asxderivatives_t24_itch_v1_14.contract_legs.size

-- Display: Custom Market Order Added Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Custom Market Order Added Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Order Book Priority: Numeric
  index, order_book_priority = asx_asxderivatives_t24_itch_v1_14.order_book_priority.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  -- Legs: Numeric
  index, legs = asx_asxderivatives_t24_itch_v1_14.legs.dissect(buffer, index, packet, parent)

  -- Array Of: Contract Legs
  for contract_legs_index = 1, 6 do
    index, contract_legs = asx_asxderivatives_t24_itch_v1_14.contract_legs.dissect(buffer, index, packet, parent, contract_legs_index)
  end

  return index
end

-- Dissect: Custom Market Order Added Message
asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.custom_market_order_added_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Implied Order Deleted Message: This message is the same format as the Order Deleted message,
-- except this deletion refers to an implied order. When received, any implied volume is no longer
-- accessible so the “implied” order of the indicated side must be removed from the book.

asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message = {}

-- Size: Implied Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size

-- Display: Implied Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Implied Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Implied Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.implied_order_deleted_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Implied Order Replaced Message: This message is the same format as the Order Replaced message,
-- except this replacement refers to an implied order and is sent whenever the implied pricing or
-- volume has changed due to a price or volume movement of “real” orders for a side of a single
-- contract number.

asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message = {}

-- Size: Implied Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.order_book_priority.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.price.size

-- Display: Implied Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Implied Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Order Book Priority: Numeric
  index, order_book_priority = asx_asxderivatives_t24_itch_v1_14.order_book_priority.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxderivatives_t24_itch_v1_14.scaled_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Implied Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.implied_order_replaced_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Implied Order Added Message: This message is the same format as the Order Added message, except
-- the nature of this order is it has an implied price, implied volume and a priority that is
-- derived from two or more spreadable “real” orders.

asx_asxderivatives_t24_itch_v1_14.implied_order_added_message = {}

-- Size: Implied Order Added Message
asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.order_book_priority.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.price.size

-- Display: Implied Order Added Message
asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Implied Order Added Message
asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Order Book Priority: Numeric
  index, order_book_priority = asx_asxderivatives_t24_itch_v1_14.order_book_priority.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxderivatives_t24_itch_v1_14.scaled_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Implied Order Added Message
asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.implied_order_added_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Message: This message is sent whenever an order in the book is cancelled by the
-- owner, expired, cancelled by the exchange, purged or volume cancelled. All remaining volume is no
-- longer accessible so the order must be removed from the book.

asx_asxderivatives_t24_itch_v1_14.order_deleted_message = {}

-- Size: Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.order_deleted_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size

-- Display: Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
asx_asxderivatives_t24_itch_v1_14.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_deleted_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Volume Cancelled Message: This message is sent whenever an order in the book is modified as
-- a result of a partial cancellation of volume. The difference between this message and the Order
-- Replaced is an Order Replaced will always show a change of order book priority in regards to the
-- order’s position in the queue. An Order Volume Cancelled message is not sent when an order has
-- partially traded.

asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message = {}

-- Size: Order Volume Cancelled Message
asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size

-- Display: Order Volume Cancelled Message
asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Volume Cancelled Message
asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Volume Cancelled Message
asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_volume_cancelled_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced Message: This message is sent whenever an order in the book has been modified for
-- price or volume where the priority changes. Even though the side and contract number cannot be
-- changed, these fields are included in the message to provide fast look-up.

asx_asxderivatives_t24_itch_v1_14.order_replaced_message = {}

-- Size: Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.order_replaced_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.order_book_priority.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.price.size

-- Display: Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Order Book Priority: Numeric
  index, order_book_priority = asx_asxderivatives_t24_itch_v1_14.order_book_priority.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxderivatives_t24_itch_v1_14.scaled_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
asx_asxderivatives_t24_itch_v1_14.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_replaced_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added Message: An Order Added message indicates a new order has been accepted by the ASX
-- Trade24 system and was added to the order book. All orders in ASX Trade24 are anonymous and one
-- “Add” type is supported for “real” orders that are not custom market orders. The message is
-- referenced by an Order Number assigned by ASX Trade24 and is unique for the life of the order.

asx_asxderivatives_t24_itch_v1_14.order_added_message = {}

-- Size: Order Added Message
asx_asxderivatives_t24_itch_v1_14.order_added_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.side.size + 
  asx_asxderivatives_t24_itch_v1_14.order_number.size + 
  asx_asxderivatives_t24_itch_v1_14.order_book_priority.size + 
  asx_asxderivatives_t24_itch_v1_14.quantity.size + 
  asx_asxderivatives_t24_itch_v1_14.price.size

-- Display: Order Added Message
asx_asxderivatives_t24_itch_v1_14.order_added_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added Message
asx_asxderivatives_t24_itch_v1_14.order_added_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = asx_asxderivatives_t24_itch_v1_14.side.dissect(buffer, index, packet, parent)

  -- Order Number: Numeric
  index, order_number = asx_asxderivatives_t24_itch_v1_14.order_number.dissect(buffer, index, packet, parent)

  -- Order Book Priority: Numeric
  index, order_book_priority = asx_asxderivatives_t24_itch_v1_14.order_book_priority.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = asx_asxderivatives_t24_itch_v1_14.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = asx_asxderivatives_t24_itch_v1_14.scaled_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added Message
asx_asxderivatives_t24_itch_v1_14.order_added_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_added_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.order_added_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.order_added_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.order_added_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message: ASX Trade24 uses this message to indicate the current session state of
-- a contract to the market.

asx_asxderivatives_t24_itch_v1_14.order_book_state_message = {}

-- Size: Order Book State Message
asx_asxderivatives_t24_itch_v1_14.order_book_state_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.trading_status.size

-- Display: Order Book State Message
asx_asxderivatives_t24_itch_v1_14.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
asx_asxderivatives_t24_itch_v1_14.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric (record lookup)
  index, contract_number, contract_number_record = asx_asxderivatives_t24_itch_v1_14.contract_number.lookup(buffer, index, packet, parent)

  -- Trading Status: Alpha
  index, trading_status = asx_asxderivatives_t24_itch_v1_14.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
asx_asxderivatives_t24_itch_v1_14.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.order_book_state_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Symbol Directory Message: As each product moves to the new Trade Date, ASX Trade24 will
-- disseminate the option symbol messages defining all the available options contracts. For Single
-- Session Options only, the exchange can activate or de-activate option symbols during the course
-- of trading by issuing Order Book State messages for affected option contracts. If an option
-- symbol is not active (Activated field is ‘N’) or is de-activated (Trading Status is “I”),
-- reference to that option contract should be removed from the list of actively traded contracts.
-- If an option symbol is active (Activated field is ‘Y’) or is activated (Trading Status is “A”),
-- reference to that option contract should be added to the list of actively traded contracts.

asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message = {}

-- Size: Option Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.exchange.size + 
  asx_asxderivatives_t24_itch_v1_14.instrument.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_type.size + 
  asx_asxderivatives_t24_itch_v1_14.expiry_year.size + 
  asx_asxderivatives_t24_itch_v1_14.expiry_month.size + 
  asx_asxderivatives_t24_itch_v1_14.option_type.size + 
  asx_asxderivatives_t24_itch_v1_14.strike.size + 
  asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.price_decimal_position.size + 
  asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.size + 
  asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.size + 
  asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.size + 
  asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.size + 
  asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.size + 
  asx_asxderivatives_t24_itch_v1_14.last_trading_date.size + 
  asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.size + 
  asx_asxderivatives_t24_itch_v1_14.volatility.size + 
  asx_asxderivatives_t24_itch_v1_14.financial_type.size + 
  asx_asxderivatives_t24_itch_v1_14.currency.size + 
  asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.size + 
  asx_asxderivatives_t24_itch_v1_14.maturity_value.size + 
  asx_asxderivatives_t24_itch_v1_14.coupon_rate.size + 
  asx_asxderivatives_t24_itch_v1_14.payments_per_year.size + 
  asx_asxderivatives_t24_itch_v1_14.activated.size

-- Display: Option Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric
  index, contract_number = asx_asxderivatives_t24_itch_v1_14.contract_number.dissect(buffer, index, packet, parent)

  -- Exchange: Alpha
  index, exchange = asx_asxderivatives_t24_itch_v1_14.exchange.dissect(buffer, index, packet, parent)

  -- Instrument: Alpha
  index, instrument = asx_asxderivatives_t24_itch_v1_14.instrument.dissect(buffer, index, packet, parent)

  -- Contract Type: Alpha
  index, contract_type = asx_asxderivatives_t24_itch_v1_14.contract_type.dissect(buffer, index, packet, parent)

  -- Expiry Year: Numeric
  index, expiry_year = asx_asxderivatives_t24_itch_v1_14.expiry_year.dissect(buffer, index, packet, parent)

  -- Expiry Month: Numeric
  index, expiry_month = asx_asxderivatives_t24_itch_v1_14.expiry_month.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = asx_asxderivatives_t24_itch_v1_14.option_type.dissect(buffer, index, packet, parent)

  -- Strike: Numeric
  index, strike = asx_asxderivatives_t24_itch_v1_14.scaled_strike.dissect(buffer, index, packet, parent)

  -- Underlying Contract Number: Numeric
  index, underlying_contract_number = asx_asxderivatives_t24_itch_v1_14.underlying_contract_number.dissect(buffer, index, packet, parent)

  -- Price Decimal Position: Numeric
  index, price_decimal_position = asx_asxderivatives_t24_itch_v1_14.price_decimal_position.dissect(buffer, index, packet, parent)

  -- Price Fractional Denominator: Numeric
  index, price_fractional_denominator = asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.dissect(buffer, index, packet, parent)

  -- Price Minimum Tick: Numeric
  index, price_minimum_tick = asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.dissect(buffer, index, packet, parent)

  -- Strike Price Decimal Position: Numeric
  index, strike_price_decimal_position = asx_asxderivatives_t24_itch_v1_14.strike_price_decimal_position.dissect(buffer, index, packet, parent)

  -- Strike Price Fractional Denominator: Numeric
  index, strike_price_fractional_denominator = asx_asxderivatives_t24_itch_v1_14.strike_price_fractional_denominator.dissect(buffer, index, packet, parent)

  -- Strike Price Minimum Tick: Numeric
  index, strike_price_minimum_tick = asx_asxderivatives_t24_itch_v1_14.strike_price_minimum_tick.dissect(buffer, index, packet, parent)

  -- Last Trading Date: Numeric
  index, last_trading_date = asx_asxderivatives_t24_itch_v1_14.last_trading_date.dissect(buffer, index, packet, parent)

  -- Prior Day Settlement: Price
  index, prior_day_settlement = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.dissect(buffer, index, packet, parent)

  -- Volatility: Numeric
  index, volatility = asx_asxderivatives_t24_itch_v1_14.volatility.dissect(buffer, index, packet, parent)

  -- Financial Type: Alpha
  index, financial_type = asx_asxderivatives_t24_itch_v1_14.financial_type.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = asx_asxderivatives_t24_itch_v1_14.currency.dissect(buffer, index, packet, parent)

  -- Lot Size Or Face Value: Numeric
  index, lot_size_or_face_value = asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.dissect(buffer, index, packet, parent)

  -- Maturity Value: Numeric
  index, maturity_value = asx_asxderivatives_t24_itch_v1_14.maturity_value.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Numeric
  index, coupon_rate = asx_asxderivatives_t24_itch_v1_14.coupon_rate.dissect(buffer, index, packet, parent)

  -- Payments Per Year: Numeric
  index, payments_per_year = asx_asxderivatives_t24_itch_v1_14.payments_per_year.dissect(buffer, index, packet, parent)

  -- Activated: Alpha
  index, activated = asx_asxderivatives_t24_itch_v1_14.activated.dissect(buffer, index, packet, parent)

  -- Cache Option Symbol Directory Message record by contract_number
  if show.records and not packet.visited then
    asx_asxderivatives_t24_itch_v1_14.conversation.current.future_symbol_directory_message[contract_number] = {
      record_frame = packet.number,
      record_previous = asx_asxderivatives_t24_itch_v1_14.conversation.current.future_symbol_directory_message[contract_number],
      contract_number = contract_number,
      price_decimal_position = price_decimal_position,
    }
  end

  return index
end

-- Dissect: Option Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.option_symbol_directory_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spread Symbol Directory Message: As each product moves to the new Trade Date, ASX Trade24 will
-- disseminate the spread symbol messages defining the available calendar spread and inter-spread
-- contracts. For contracts that are inter-spreads, the underlying legs are in the same Trade Date.

asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message = {}

-- Size: Spread Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.exchange.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_type.size + 
  asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.primary_ratio.size + 
  asx_asxderivatives_t24_itch_v1_14.secondary_ratio.size + 
  asx_asxderivatives_t24_itch_v1_14.price_decimal_position.size + 
  asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.size + 
  asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.size

-- Display: Spread Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric
  index, contract_number = asx_asxderivatives_t24_itch_v1_14.contract_number.dissect(buffer, index, packet, parent)

  -- Exchange: Alpha
  index, exchange = asx_asxderivatives_t24_itch_v1_14.exchange.dissect(buffer, index, packet, parent)

  -- Contract Type: Alpha
  index, contract_type = asx_asxderivatives_t24_itch_v1_14.contract_type.dissect(buffer, index, packet, parent)

  -- First Leg Contract Number: Numeric
  index, first_leg_contract_number = asx_asxderivatives_t24_itch_v1_14.first_leg_contract_number.dissect(buffer, index, packet, parent)

  -- Second Leg Contract Number: Numeric
  index, second_leg_contract_number = asx_asxderivatives_t24_itch_v1_14.second_leg_contract_number.dissect(buffer, index, packet, parent)

  -- Primary Ratio: Numeric
  index, primary_ratio = asx_asxderivatives_t24_itch_v1_14.primary_ratio.dissect(buffer, index, packet, parent)

  -- Secondary Ratio: Numeric
  index, secondary_ratio = asx_asxderivatives_t24_itch_v1_14.secondary_ratio.dissect(buffer, index, packet, parent)

  -- Price Decimal Position: Numeric
  index, price_decimal_position = asx_asxderivatives_t24_itch_v1_14.price_decimal_position.dissect(buffer, index, packet, parent)

  -- Price Fractional Denominator: Numeric
  index, price_fractional_denominator = asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.dissect(buffer, index, packet, parent)

  -- Price Minimum Tick: Numeric
  index, price_minimum_tick = asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.dissect(buffer, index, packet, parent)

  -- Cache Spread Symbol Directory Message record by contract_number
  if show.records and not packet.visited then
    asx_asxderivatives_t24_itch_v1_14.conversation.current.future_symbol_directory_message[contract_number] = {
      record_frame = packet.number,
      record_previous = asx_asxderivatives_t24_itch_v1_14.conversation.current.future_symbol_directory_message[contract_number],
      contract_number = contract_number,
      price_decimal_position = price_decimal_position,
    }
  end

  return index
end

-- Dissect: Spread Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.spread_symbol_directory_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Future Symbol Directory Message: As each product moves to the new Trade Date, ASX Trade24 will
-- disseminate the future symbol messages defining the available futures, CFDs and Share Future
-- contracts for each instrument. The action of disseminating this message will automatically imply
-- the contract is in a “Pending” session state.

asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message = {}

-- Size: Future Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_number.size + 
  asx_asxderivatives_t24_itch_v1_14.exchange.size + 
  asx_asxderivatives_t24_itch_v1_14.instrument.size + 
  asx_asxderivatives_t24_itch_v1_14.contract_type.size + 
  asx_asxderivatives_t24_itch_v1_14.expiry_year.size + 
  asx_asxderivatives_t24_itch_v1_14.expiry_month.size + 
  asx_asxderivatives_t24_itch_v1_14.price_decimal_position.size + 
  asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.size + 
  asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.size + 
  asx_asxderivatives_t24_itch_v1_14.last_trading_date.size + 
  asx_asxderivatives_t24_itch_v1_14.prior_day_settlement.size + 
  asx_asxderivatives_t24_itch_v1_14.financial_type.size + 
  asx_asxderivatives_t24_itch_v1_14.currency.size + 
  asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.size + 
  asx_asxderivatives_t24_itch_v1_14.maturity_value.size + 
  asx_asxderivatives_t24_itch_v1_14.coupon_rate.size + 
  asx_asxderivatives_t24_itch_v1_14.payments_per_year.size

-- Display: Future Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Future Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Contract Number: Numeric
  index, contract_number = asx_asxderivatives_t24_itch_v1_14.contract_number.dissect(buffer, index, packet, parent)

  -- Exchange: Alpha
  index, exchange = asx_asxderivatives_t24_itch_v1_14.exchange.dissect(buffer, index, packet, parent)

  -- Instrument: Alpha
  index, instrument = asx_asxderivatives_t24_itch_v1_14.instrument.dissect(buffer, index, packet, parent)

  -- Contract Type: Alpha
  index, contract_type = asx_asxderivatives_t24_itch_v1_14.contract_type.dissect(buffer, index, packet, parent)

  -- Expiry Year: Numeric
  index, expiry_year = asx_asxderivatives_t24_itch_v1_14.expiry_year.dissect(buffer, index, packet, parent)

  -- Expiry Month: Numeric
  index, expiry_month = asx_asxderivatives_t24_itch_v1_14.expiry_month.dissect(buffer, index, packet, parent)

  -- Price Decimal Position: Numeric
  index, price_decimal_position = asx_asxderivatives_t24_itch_v1_14.price_decimal_position.dissect(buffer, index, packet, parent)

  -- Price Fractional Denominator: Numeric
  index, price_fractional_denominator = asx_asxderivatives_t24_itch_v1_14.price_fractional_denominator.dissect(buffer, index, packet, parent)

  -- Price Minimum Tick: Numeric
  index, price_minimum_tick = asx_asxderivatives_t24_itch_v1_14.price_minimum_tick.dissect(buffer, index, packet, parent)

  -- Last Trading Date: Numeric
  index, last_trading_date = asx_asxderivatives_t24_itch_v1_14.last_trading_date.dissect(buffer, index, packet, parent)

  -- Prior Day Settlement: Price
  index, prior_day_settlement = asx_asxderivatives_t24_itch_v1_14.scaled_prior_day_settlement.dissect(buffer, index, packet, parent)

  -- Financial Type: Alpha
  index, financial_type = asx_asxderivatives_t24_itch_v1_14.financial_type.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = asx_asxderivatives_t24_itch_v1_14.currency.dissect(buffer, index, packet, parent)

  -- Lot Size Or Face Value: Numeric
  index, lot_size_or_face_value = asx_asxderivatives_t24_itch_v1_14.lot_size_or_face_value.dissect(buffer, index, packet, parent)

  -- Maturity Value: Numeric
  index, maturity_value = asx_asxderivatives_t24_itch_v1_14.maturity_value.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Numeric
  index, coupon_rate = asx_asxderivatives_t24_itch_v1_14.coupon_rate.dissect(buffer, index, packet, parent)

  -- Payments Per Year: Numeric
  index, payments_per_year = asx_asxderivatives_t24_itch_v1_14.payments_per_year.dissect(buffer, index, packet, parent)

  -- Cache Future Symbol Directory Message record by contract_number
  if show.records and not packet.visited then
    asx_asxderivatives_t24_itch_v1_14.conversation.current.future_symbol_directory_message[contract_number] = {
      record_frame = packet.number,
      record_previous = asx_asxderivatives_t24_itch_v1_14.conversation.current.future_symbol_directory_message[contract_number],
      contract_number = contract_number,
      price_decimal_position = price_decimal_position,
    }
  end

  return index
end

-- Dissect: Future Symbol Directory Message
asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.future_symbol_directory_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message is used to signal a market or trading period
-- event.

asx_asxderivatives_t24_itch_v1_14.system_event_message = {}

-- Size: System Event Message
asx_asxderivatives_t24_itch_v1_14.system_event_message.size =
  asx_asxderivatives_t24_itch_v1_14.nanoseconds.size + 
  asx_asxderivatives_t24_itch_v1_14.trade_date.size + 
  asx_asxderivatives_t24_itch_v1_14.event_code.size

-- Display: System Event Message
asx_asxderivatives_t24_itch_v1_14.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
asx_asxderivatives_t24_itch_v1_14.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = asx_asxderivatives_t24_itch_v1_14.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Numeric
  index, trade_date = asx_asxderivatives_t24_itch_v1_14.trade_date.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = asx_asxderivatives_t24_itch_v1_14.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
asx_asxderivatives_t24_itch_v1_14.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.system_event_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: The server will, on each packet multicast, transmit this message for every second
-- for which at least one application message is generated

asx_asxderivatives_t24_itch_v1_14.time_message = {}

-- Size: Time Message
asx_asxderivatives_t24_itch_v1_14.time_message.size =
  asx_asxderivatives_t24_itch_v1_14.second.size

-- Display: Time Message
asx_asxderivatives_t24_itch_v1_14.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
asx_asxderivatives_t24_itch_v1_14.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Numeric
  index, second = asx_asxderivatives_t24_itch_v1_14.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  asx_asxderivatives_t24_itch_v1_14.second.current = second

  if not packet.visited then
    asx_asxderivatives_t24_itch_v1_14.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Time Message
asx_asxderivatives_t24_itch_v1_14.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.time_message, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

asx_asxderivatives_t24_itch_v1_14.payload = {}

-- Dispatch: Payload
asx_asxderivatives_t24_itch_v1_14.payload.dispatch = {
  ["T"] = asx_asxderivatives_t24_itch_v1_14.time_message.dissect,
  ["S"] = asx_asxderivatives_t24_itch_v1_14.system_event_message.dissect,
  ["f"] = asx_asxderivatives_t24_itch_v1_14.future_symbol_directory_message.dissect,
  ["g"] = asx_asxderivatives_t24_itch_v1_14.spread_symbol_directory_message.dissect,
  ["h"] = asx_asxderivatives_t24_itch_v1_14.option_symbol_directory_message.dissect,
  ["O"] = asx_asxderivatives_t24_itch_v1_14.order_book_state_message.dissect,
  ["A"] = asx_asxderivatives_t24_itch_v1_14.order_added_message.dissect,
  ["U"] = asx_asxderivatives_t24_itch_v1_14.order_replaced_message.dissect,
  ["X"] = asx_asxderivatives_t24_itch_v1_14.order_volume_cancelled_message.dissect,
  ["D"] = asx_asxderivatives_t24_itch_v1_14.order_deleted_message.dissect,
  ["j"] = asx_asxderivatives_t24_itch_v1_14.implied_order_added_message.dissect,
  ["l"] = asx_asxderivatives_t24_itch_v1_14.implied_order_replaced_message.dissect,
  ["k"] = asx_asxderivatives_t24_itch_v1_14.implied_order_deleted_message.dissect,
  ["m"] = asx_asxderivatives_t24_itch_v1_14.custom_market_order_added_message.dissect,
  ["n"] = asx_asxderivatives_t24_itch_v1_14.custom_market_order_replaced_message.dissect,
  ["r"] = asx_asxderivatives_t24_itch_v1_14.custom_market_order_deleted_message.dissect,
  ["E"] = asx_asxderivatives_t24_itch_v1_14.order_executed_message.dissect,
  ["C"] = asx_asxderivatives_t24_itch_v1_14.order_executed_with_price_message.dissect,
  ["e"] = asx_asxderivatives_t24_itch_v1_14.spread_executed_message.dissect,
  ["P"] = asx_asxderivatives_t24_itch_v1_14.trade_spread_execution_chain_message.dissect,
  ["u"] = asx_asxderivatives_t24_itch_v1_14.custom_market_executed_message.dissect,
  ["p"] = asx_asxderivatives_t24_itch_v1_14.custom_market_trade_message.dissect,
  ["B"] = asx_asxderivatives_t24_itch_v1_14.trade_cancellation_message.dissect,
  ["Z"] = asx_asxderivatives_t24_itch_v1_14.equilibrium_price_auction_info_message.dissect,
  ["t"] = asx_asxderivatives_t24_itch_v1_14.open_high_low_last_trade_adjustment_message.dissect,
  ["Y"] = asx_asxderivatives_t24_itch_v1_14.market_settlement_message.dissect,
  ["x"] = asx_asxderivatives_t24_itch_v1_14.ad_hoc_text_message.dissect,
  ["q"] = asx_asxderivatives_t24_itch_v1_14.request_for_quote_message.dissect,
  ["W"] = asx_asxderivatives_t24_itch_v1_14.anomalous_order_threshold_publish_message.dissect,
  ["V"] = asx_asxderivatives_t24_itch_v1_14.volume_and_open_interest_message.dissect,
}

-- Dissect: Payload
asx_asxderivatives_t24_itch_v1_14.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = asx_asxderivatives_t24_itch_v1_14.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

asx_asxderivatives_t24_itch_v1_14.message_header = {}

-- Size: Message Header
asx_asxderivatives_t24_itch_v1_14.message_header.size =
  asx_asxderivatives_t24_itch_v1_14.message_length.size + 
  asx_asxderivatives_t24_itch_v1_14.message_type.size

-- Display: Message Header
asx_asxderivatives_t24_itch_v1_14.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
asx_asxderivatives_t24_itch_v1_14.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = asx_asxderivatives_t24_itch_v1_14.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 30 values
  index, message_type = asx_asxderivatives_t24_itch_v1_14.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
asx_asxderivatives_t24_itch_v1_14.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.message_header, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

asx_asxderivatives_t24_itch_v1_14.message = {}

-- Read runtime size of: Message
asx_asxderivatives_t24_itch_v1_14.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
asx_asxderivatives_t24_itch_v1_14.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
asx_asxderivatives_t24_itch_v1_14.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and asx_asxderivatives_t24_itch_v1_14.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.message_sequence_number, UInt64.new(asx_asxderivatives_t24_itch_v1_14.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = asx_asxderivatives_t24_itch_v1_14.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 30 branches
  index = asx_asxderivatives_t24_itch_v1_14.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
asx_asxderivatives_t24_itch_v1_14.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = asx_asxderivatives_t24_itch_v1_14.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.message, buffer(offset, 0))
    local current = asx_asxderivatives_t24_itch_v1_14.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = asx_asxderivatives_t24_itch_v1_14.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    asx_asxderivatives_t24_itch_v1_14.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

asx_asxderivatives_t24_itch_v1_14.end_of_session = {}

-- Display: End Of Session
asx_asxderivatives_t24_itch_v1_14.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
asx_asxderivatives_t24_itch_v1_14.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxderivatives_t24_itch_v1_14.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

asx_asxderivatives_t24_itch_v1_14.heartbeat = {}

-- Display: Heartbeat
asx_asxderivatives_t24_itch_v1_14.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
asx_asxderivatives_t24_itch_v1_14.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = asx_asxderivatives_t24_itch_v1_14.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

asx_asxderivatives_t24_itch_v1_14.messages = {}

-- Dispatch: Messages
asx_asxderivatives_t24_itch_v1_14.messages.dispatch = {
  [0] = asx_asxderivatives_t24_itch_v1_14.heartbeat.dissect,
  [65535] = asx_asxderivatives_t24_itch_v1_14.end_of_session.dissect,
}

-- Dissect: Messages
asx_asxderivatives_t24_itch_v1_14.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = asx_asxderivatives_t24_itch_v1_14.messages.dispatch[message_count]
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
    offset = asx_asxderivatives_t24_itch_v1_14.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Session

asx_asxderivatives_t24_itch_v1_14.session = {}

-- Size: Session
asx_asxderivatives_t24_itch_v1_14.session.size =
  asx_asxderivatives_t24_itch_v1_14.protocol_version.size + 
  asx_asxderivatives_t24_itch_v1_14.session_year.size + 
  asx_asxderivatives_t24_itch_v1_14.session_week.size + 
  asx_asxderivatives_t24_itch_v1_14.trading_service.size

-- Display: Session
asx_asxderivatives_t24_itch_v1_14.session.display = function(packet, parent, value, length)
  -- Check if struct has text
  if value == nil or value == '' then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Session
asx_asxderivatives_t24_itch_v1_14.session.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Protocol Version: 3 Byte Ascii String Static
  index, protocol_version = asx_asxderivatives_t24_itch_v1_14.protocol_version.dissect(buffer, index, packet, parent)

  -- Session Year: 2 Byte Ascii String
  index, session_year = asx_asxderivatives_t24_itch_v1_14.session_year.dissect(buffer, index, packet, parent)

  -- Session Week: 2 Byte Ascii String
  index, session_week = asx_asxderivatives_t24_itch_v1_14.session_week.dissect(buffer, index, packet, parent)

  -- Trading Service: 3 Byte Ascii String
  index, trading_service = asx_asxderivatives_t24_itch_v1_14.trading_service.dissect(buffer, index, packet, parent)

  -- Struct text: the bytes the fields covered, trimmed at the first null
  local session = ''
  if index > offset then
    local text = buffer(offset, index - offset)
    local tail = buffer(index - 1, 1):uint()
    if tail == 0 then
      session = text:stringz()
    else
      session = text:string()
    end
  end

  return index, session
end

-- Dissect: Session
asx_asxderivatives_t24_itch_v1_14.session.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.session, buffer(offset, 0))
    local index, value = asx_asxderivatives_t24_itch_v1_14.session.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.session.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.session.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

asx_asxderivatives_t24_itch_v1_14.packet_header = {}

-- Size: Packet Header
asx_asxderivatives_t24_itch_v1_14.packet_header.size =
  asx_asxderivatives_t24_itch_v1_14.session.size + 
  asx_asxderivatives_t24_itch_v1_14.sequence_number.size + 
  asx_asxderivatives_t24_itch_v1_14.message_count.size

-- Display: Packet Header
asx_asxderivatives_t24_itch_v1_14.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
asx_asxderivatives_t24_itch_v1_14.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: Struct of 4 fields
  index, session = asx_asxderivatives_t24_itch_v1_14.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = asx_asxderivatives_t24_itch_v1_14.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = asx_asxderivatives_t24_itch_v1_14.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  asx_asxderivatives_t24_itch_v1_14.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
asx_asxderivatives_t24_itch_v1_14.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14.fields.packet_header, buffer(offset, 0))
    local index = asx_asxderivatives_t24_itch_v1_14.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asx_asxderivatives_t24_itch_v1_14.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asx_asxderivatives_t24_itch_v1_14.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

asx_asxderivatives_t24_itch_v1_14.packet = {}

-- Verify required size of Udp packet
asx_asxderivatives_t24_itch_v1_14.packet.requiredsize = function(buffer)
  return buffer:len() >= asx_asxderivatives_t24_itch_v1_14.packet_header.size
end

-- Dissect Packet
asx_asxderivatives_t24_itch_v1_14.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = asx_asxderivatives_t24_itch_v1_14.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  asx_asxderivatives_t24_itch_v1_14.second.current = data.second.frames[packet.number]
  asx_asxderivatives_t24_itch_v1_14.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = asx_asxderivatives_t24_itch_v1_14.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = asx_asxderivatives_t24_itch_v1_14.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_asx_asxderivatives_t24_itch_v1_14.init()
  asx_asxderivatives_t24_itch_v1_14.second.current = nil
  asx_asxderivatives_t24_itch_v1_14.conversation.current = nil
  asx_asxderivatives_t24_itch_v1_14.conversation.flows = {}
end

-- Dissector for Asx AsxDerivatives T24 Itch 1.14
function omi_asx_asxderivatives_t24_itch_v1_14.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_asx_asxderivatives_t24_itch_v1_14.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_asx_asxderivatives_t24_itch_v1_14, buffer(), omi_asx_asxderivatives_t24_itch_v1_14.description, "("..buffer:len().." Bytes)")
  return asx_asxderivatives_t24_itch_v1_14.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Protocol Version Field
asx_asxderivatives_t24_itch_v1_14.protocol_version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 3 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 3):string()

  if value == "T24" then
    return true
  end

  return false
end

-- Dissector Heuristic for Asx AsxDerivatives T24 Itch 1.14 (Udp)
local function omi_asx_asxderivatives_t24_itch_v1_14_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not asx_asxderivatives_t24_itch_v1_14.packet.requiredsize(buffer) then return false end

  -- Verify Protocol Version
  if not asx_asxderivatives_t24_itch_v1_14.protocol_version.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_asx_asxderivatives_t24_itch_v1_14
  omi_asx_asxderivatives_t24_itch_v1_14.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Asx AsxDerivatives T24 Itch 1.14
omi_asx_asxderivatives_t24_itch_v1_14:register_heuristic("udp", omi_asx_asxderivatives_t24_itch_v1_14_udp_heuristic)

-- Register Asx AsxDerivatives T24 Itch 1.14 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_asx_asxderivatives_t24_itch_v1_14)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Australian Securities Exchange
--   Version: 1.14
--   Date: Friday, October 14, 2016
--   Specification: t24itch-external-message-specification-v1.14.pdf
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
